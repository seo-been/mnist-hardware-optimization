`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/03/05 14:38:45
// Design Name: 
// Module Name: Activation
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


module Activation#(
    parameter DW = 16
    )(

    input clk,
    input nRst,
    
    input act_en,
    input [DW-1:0] Act_in,
    
    output reg [DW-1:0] Act_out,
    output reg Act_valid
    
    );
            
    always @ (posedge clk or negedge nRst)
    begin
        if(!nRst)
        begin
            Act_out <= 0;
            Act_valid <= 0;
        end
        else 
        begin
            if(Act_in[DW-1]==0)
                Act_out <= Act_in;
            else
                Act_out <= 16'b0;
            Act_valid <= act_en;
        end
    end

endmodule
