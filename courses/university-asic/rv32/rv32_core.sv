// Educational seven-instruction core. Remove the pending marker when ready.
module rv32_core (
    input  logic clk, reset,
    output logic [31:0] pc,
    input  logic [31:0] instruction,
    output logic retire_valid,
    output logic [4:0] rd,
    output logic [31:0] wb_data,
    output logic mem_read, mem_write,
    output logic [31:0] address, store_data,
    input  logic [31:0] load_data
);
    initial $fatal(1, "STUDENT_RTL_PENDING");
endmodule
