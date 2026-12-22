`timescale 1ns/1ps
module retirement_tb;
    logic clk = 0, reset = 1;
    always #5 clk = ~clk;
    reg [31:0] rom [0:13], ram [0:15];
    wire [31:0] pc, wb_data, address, store_data;
    wire [31:0] instruction = pc < 56 ? rom[pc >> 2] : 32'h00000013;
    wire [31:0] load_data = ram[address >> 2];
    wire [4:0] rd;
    wire retire_valid, mem_read, mem_write;
    reg [31:0] ref_pc, next_pc, ref_value, ref_addr, ref_store;
    reg [4:0] ref_rd;
    reg ref_read, ref_write;
    integer fd, i, status, waits, count, total;

`ifdef REPLAY
    // Exercise the monitor with recorded commits, including a bubble at every other PC.
    integer fault = 0;
    initial if (!$value$plusargs("fault=%d", fault)) fault = 0;
    assign retire_valid = !reset && (waits >= count % 2) && fault != 5;
    assign pc = (fault == 1 && count == 3) ? ref_pc + 4 : ref_pc;
    assign rd = (fault == 2) ? ref_rd + 1 : ref_rd;
    assign wb_data = (fault == 3) ? ~ref_value : ref_value;
    assign address = (fault == 4) ? ref_addr + 4 : ref_addr;
    assign store_data = (fault == 6) ? ~ref_store : ref_store;
    assign mem_read = retire_valid && ref_read;
    assign mem_write = (fault == 7 && !retire_valid) || (retire_valid && ref_write);
`else
    rv32_core dut (.*);
`endif

    initial begin
        if ($test$plusargs("trace")) begin
            $dumpfile("wave.vcd");
            $dumpvars(0, retirement_tb);
        end
        if (!$value$plusargs("total=%d", total) || total != 22) $fatal(1, "BAD_COUNT");
        fd = $fopen("vectors.txt", "r");
        if (!fd) $fatal(1, "NO_FILE");
        $readmemh("sum.hex", rom);
        for (i = 0; i < 16; i = i + 1) ram[i] = 0;
        repeat (2) @(negedge clk);
        reset = 0;
        for (count = 0; count < total; count = count + 1) begin
            status = $fscanf(fd, "%h %h %h %h %h %h %h %h",
                             ref_pc, next_pc, ref_rd, ref_value,
                             ref_read, ref_write, ref_addr, ref_store);
            if (status != 8) $fatal(1, "BAD_VECTOR");
            waits = 0;
            #1;
            while (retire_valid === 0) begin
                if (pc !== ref_pc) $fatal(1, "BAD_PC commit=%0d", count);
                if (mem_read !== 0 || mem_write !== 0) $fatal(1, "GHOST_MEMORY");
                if (waits == 16) $fatal(1, "NO_RETIRE pc=%h", pc);
                @(negedge clk);
                waits = waits + 1;
                #1;
            end
            if (retire_valid !== 1 || pc !== ref_pc)
                $fatal(1, "BAD_PC commit=%0d expected=%h actual=%h", count, ref_pc, pc);
            if (rd !== ref_rd) $fatal(1, "BAD_RD pc=%h", pc);
            if (ref_rd != 0 && wb_data !== ref_value) $fatal(1, "BAD_WRITE pc=%h", pc);
            if (mem_read !== ref_read || mem_write !== ref_write)
                $fatal(1, "BAD_MEMORY pc=%h", pc);
            if ((ref_read || ref_write) && address !== ref_addr)
                $fatal(1, "BAD_ADDRESS pc=%h", pc);
            if (ref_write && store_data !== ref_store) $fatal(1, "BAD_STORE pc=%h", pc);
            @(posedge clk);
            if (ref_write) ram[ref_addr >> 2] <= store_data;
            @(negedge clk);
`ifdef REPLAY
            ref_pc = next_pc;
`endif
            #1;
            if (pc !== next_pc) $fatal(1, "BAD_NEXT_PC commit=%0d", count);
        end
        $fclose(fd);
        if (ram[0] !== 10 || ram[1] !== 0) $fatal(1, "BAD_SIGNATURE");
        $display("PASS retirement completed=%0d terminal_pc=%0d", count, pc);
        $finish;
    end
endmodule
