`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/03/11 10:58:12
// Design Name: 
// Module Name: Conv_mem
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module Conv_mem #(
    parameter CMDW = 16,
    parameter CMAW = 11,
    parameter DEPTH = 256
    )(
input [CMDW-1:0] d_in,
input [CMAW-1:0] raddr,
input [CMAW-1:0] waddr,
input r_en,
input w_en,
input clk,
output reg [CMDW-1:0] d_out
    );
  
    reg [CMDW-1:0] mem [0:DEPTH-1];
    (* RAM_STYLE = " BLOCK " *)
    
    always @ (posedge clk)
    begin

        if(w_en)
            mem[waddr] <= d_in;
        if(r_en)
            d_out <= mem[raddr];
        else
            d_out <= 0;
    end
    
endmodule
