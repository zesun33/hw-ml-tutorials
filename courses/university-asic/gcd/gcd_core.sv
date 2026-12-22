// Your first implementation goes here. Remove the pending marker when ready.
module gcd_core (
    input  logic clk, reset,
    input  logic req_valid,
    output logic req_ready,
    input  logic [11:0] a, b,
    output logic resp_valid,
    input  logic resp_ready,
    output logic [11:0] gcd
);
    initial $fatal(1, "STUDENT_RTL_PENDING");
endmodule
