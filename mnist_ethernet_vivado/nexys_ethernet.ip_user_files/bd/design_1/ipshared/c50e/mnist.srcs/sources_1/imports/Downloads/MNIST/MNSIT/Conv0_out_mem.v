`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/03/11 13:09:56
// Design Name: 
// Module Name: Conv0_out_mem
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


module Conv0_out_mem#(
    parameter DW = 16,
    parameter AW = 10

    )(
    input clk,
    
    input [DW-1:0] da_in,
    input [AW-1:0] raddr,
    input [AW-1:0] waddr,
    input rd_en,
    input wr_en,
    
    output reg [DW-1:0] da_out
    );
    
    localparam DEPTH = 784;
    
    (* ram_style="block" *)
    reg [DW-1:0] mem [0:DEPTH-1];
    
    always @(posedge clk)
    begin
        if(wr_en)
        begin
            mem[waddr] <= da_in;
        end
        if(rd_en)
        begin
            da_out <= mem[raddr];
        end
        else
        begin
            da_out <= 0;
        end
    end
    
endmodule
