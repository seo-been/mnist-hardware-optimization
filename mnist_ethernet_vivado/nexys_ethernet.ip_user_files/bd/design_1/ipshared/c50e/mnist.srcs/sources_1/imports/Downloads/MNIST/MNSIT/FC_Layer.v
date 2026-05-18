`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/03/06 20:56:14
// Design Name: 
// Module Name: FC_Layer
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


module FC_Layer #(
    parameter DW = 8,               
    parameter ODW = 16,               
    parameter AW = 11              
)(
    input clk,
    input rst_n,
    input start,
    input signed [DW-1:0] d_in0,
    input signed [DW-1:0] d_in1,
    output signed [ODW-1:0] d_out
    );
    
    reg signed [ODW-1:0] d_in2;
    
    assign d_out = d_in0 * d_in1 + d_in2;
    
    always @ (posedge clk, negedge rst_n) begin
        if(!rst_n) begin
            d_in2 <= 0;
        end
        else begin
            if(start)
                d_in2 <= d_out;
            else
                d_in2 <= 0;
        end
    end

endmodule