`timescale 1ns/1ps
module event_counter_tb;
  reg clk = 0;
  reg rst = 0;
  reg event_valid = 0;
  wire [3:0] count;
  integer expected = 0;
  integer i;
  event_counter dut (.clk(clk), .rst(rst), .event_valid(event_valid), .count(count));
  always #5 clk = ~clk;

  task cycle;
    input valid;
    begin
      @(negedge clk);
      event_valid = valid;
      @(posedge clk);
      #1; // Observe after the nonblocking assignment updates the register.
      if (valid) expected = (expected + 1) % 16;
      if (count !== expected[3:0])
        $fatal(1, "EVENT_COUNT_MISMATCH: expected %0d got %0d", expected, count);
    end
  endtask

  initial begin
    $dumpfile("event_counter.vcd");
    $dumpvars(0, event_counter_tb);
    #1; rst = 1;
    #1;
    if (count !== 4'd0) $fatal(1, "RESET_MISMATCH");
    @(negedge clk); rst = 0;
    cycle(0); // Idle must hold zero.
    cycle(1); cycle(0); cycle(1); // Two events, not three.
    for (i = 0; i < 14; i = i + 1) cycle(1); // 16 events wrap to zero.
    cycle(0);
    @(negedge clk); rst = 1; event_valid = 0; expected = 0;
    #1;
    if (count !== 4'd0) $fatal(1, "RESET_MISMATCH");
    @(negedge clk); rst = 0;
    cycle(1); cycle(0);
    $display("PASS: idle, events, modulo-16 wrap, reset, and restart");
    $finish;
  end
  initial begin
    #1000; $fatal(1, "TIMEOUT");
  end
endmodule
