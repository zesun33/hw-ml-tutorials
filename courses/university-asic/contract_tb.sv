`timescale 1ns/1ps
// Stimulus changes on falling edges. Checks sample settled values before transfer.
module contract_tb;
    logic clk = 0, reset = 1, req_valid = 0, resp_ready = 0;
    logic [64:0] request = 0, stimulus;
    logic [95:0] expected;
    logic [64:0] queued;
    logic [95:0] queued_expected;
    integer queued_low, queued_high;
    wire [95:0] response;
    wire req_ready, resp_valid;
    integer low_age, high_age, trial = 0, max_age = 0, stalls = 0;
    integer fd, status, total;
    always #5 clk = ~clk;

`ifdef REPLAY
    // Test-only protocol source. The answer is read from a file. There is no datapath.
    integer fault = 0, remaining = 0;
    reg pending = 0;
    reg [95:0] payload;
    initial if (!$value$plusargs("fault=%d", fault)) fault = 0;
    assign req_ready = !pending || fault == 4;
    assign resp_valid = pending && remaining == 0 && fault != 3;
    assign response = payload;
    always @(posedge clk) begin
        if (reset) begin
            if (fault != 5) pending <= 0;
        end else if (pending) begin
            if (remaining > 0) remaining <= remaining - 1;
            else if (resp_ready) pending <= (fault == 6);
            else if (fault == 2) payload <= ~payload;
        end else if (req_valid && req_ready) begin
            pending <= 1;
            remaining <= (fault == 7) ? 0 : ($test$plusargs("upper") ? high_age : low_age);
            payload <= (fault == 1) ? ~expected : expected;
        end
    end
`else
`ifdef GCD
    wire [11:0] gcd;
    assign response = {84'd0, gcd};
    gcd_core dut (.a(request[23:12]), .b(request[11:0]), .*);
`elsif ARRAY
    array_2x2 dut (.matrix_a(request[31:0]), .matrix_b(request[63:32]),
                   .matrix_c(response), .*);
`else
    wire signed [10:0] result;
    assign response = {85'd0, result};
`ifdef SERIAL
    dot_serial
`else
    dot_parallel
`endif
        dut (.activations(request[31:0]), .weights(request[63:32]),
             .weight_load(request[64]), .*);
`endif
`endif

    task automatic idle(input integer cycles);
        repeat (cycles) begin
            #1;
            if (resp_valid !== 0) $fatal(1, "GHOST_RESPONSE trial=%0d", trial);
            @(negedge clk);
        end
    endtask

    task automatic cancel;
        begin
            reset = 1;
            req_valid = 0;
            resp_ready = 0;
            @(negedge clk);
            reset = 0;
            resp_ready = 0;
            idle(high_age + 2); // expose a delayed result from the canceled transaction
        end
    endtask

    // Cancel the first request during compute, then cancel it with a stalled result.
    // All remaining trials transfer once. Measure visibility separately from retirement.
    task automatic exercise(input integer abort_kind, input integer hold, input bit offer_next);
        integer wait_count, age;
        begin
            request = stimulus;
            req_valid = 1;
            resp_ready = (hold == 0);
            wait_count = 0;
            #1;
            while (req_ready !== 1) begin
                if (resp_valid !== 0) $fatal(1, "GHOST_RESPONSE trial=%0d", trial);
                if (wait_count == 8) $fatal(1, "NO_ACCEPT trial=%0d", trial);
                wait_count = wait_count + 1;
                @(negedge clk);
                #1;
            end
            if (resp_valid !== 0) $fatal(1, "GHOST_RESPONSE trial=%0d", trial);
            @(negedge clk); // the request has now been accepted
            req_valid = (abort_kind == 2 || offer_next);
            if (offer_next) request = queued; // keep valid and data through the next acceptance
            else if (!req_valid) request = ~stimulus;
            if (abort_kind == 1) begin
                repeat (low_age / 2) begin
                    #1;
                    if (req_ready !== 0) $fatal(1, "OVERLAP trial=%0d", trial);
                    if (resp_valid !== 0) $fatal(1, "EARLY_RESPONSE trial=%0d", trial);
                    @(negedge clk);
                end
                cancel();
            end else begin
                age = 0;
                #1;
                while (resp_valid === 0) begin
                    if (req_ready !== 0) $fatal(1, "OVERLAP trial=%0d", trial);
                    if (age >= high_age) $fatal(1, "LATE_RESPONSE trial=%0d", trial);
                    @(negedge clk);
                    #1;
                    age = age + 1;
                end
                if (req_ready !== 0) $fatal(1, "OVERLAP trial=%0d", trial);
                if (age < low_age) $fatal(1, "EARLY_RESPONSE trial=%0d", trial);
                if (resp_valid !== 1 || response !== expected)
                    $fatal(1, "BAD_RESULT trial=%0d input=%h expected=%h actual=%h",
                           trial, stimulus, expected, response);
                if (age > max_age) max_age = age;
                repeat (hold) begin
                    @(negedge clk);
                    #1;
                    if (req_ready !== 0 || resp_valid !== 1 || response !== expected)
                        $fatal(1, "HOLD_VIOLATION trial=%0d", trial);
                end
                if (abort_kind == 2) begin
                    cancel();
                end else begin
                    resp_ready = 1;
                    #1;
                    if (req_ready !== 0 || resp_valid !== 1 || response !== expected)
                        $fatal(1, "HOLD_VIOLATION trial=%0d", trial);
                    @(negedge clk);
                    resp_ready = 0;
                    stalls = stalls + hold;
                    if (trial < 2)
                        $display("trial=%0d input=%h result=%h visible_age=%0d held=%0d",
                                 trial, stimulus, expected, age, hold);
                end
            end
        end
    endtask

    initial begin
        if ($test$plusargs("trace")) begin
            $dumpfile("wave.vcd");
            $dumpvars(0, contract_tb);
        end
        if (!$value$plusargs("total=%d", total) || total < 1) $fatal(1, "NO_VECTORS");
        fd = $fopen("vectors.txt", "r");
        if (!fd) $fatal(1, "NO_FILE");
        repeat (2) @(negedge clk);
        reset = 0;
        idle(3);
        status = $fscanf(fd, "%h %h %d %d", stimulus, expected, low_age, high_age);
        repeat (total) begin
            if (status != 4 || low_age < 0 || low_age > high_age)
                $fatal(1, "INVALID_VECTOR trial=%0d", trial);
            if (trial == 0) begin
                exercise(1, 1, 0);
                exercise(2, 2, 0);
            end
            if (trial + 1 < total)
                status = $fscanf(fd, "%h %h %d %d", queued, queued_expected, queued_low, queued_high);
            if (trial % 7 == 3) idle(2);
            exercise(0, trial % 4 == 0 ? 0 : 1 + trial % 11,
                     trial + 1 < total && (trial % 7 == 1 || trial % 7 == 4));
            trial = trial + 1;
            stimulus = queued;
            expected = queued_expected;
            low_age = queued_low;
            high_age = queued_high;
        end
        idle(12);
        $fclose(fd);
        $display("PASS contract completed=%0d max_visible_age=%0d stalled_edges=%0d resets=2",
                 trial, max_age, stalls);
        $finish;
    end
endmodule
