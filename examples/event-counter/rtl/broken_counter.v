// Teaching fixture: accidentally counts EVERY cycle, including idle cycles.
module event_counter (
  input wire clk,
  input wire rst,
  input wire event_valid,
  output reg [3:0] count
);
  always @(posedge clk or posedge rst) begin
    if (rst) count <= 4'd0;
    else count <= count + 4'd1;
  end
endmodule
