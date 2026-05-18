`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/03/13 21:33:10
// Design Name: 
// Module Name: maxpool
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


module Find_Max_Index #(
    parameter DW = 8                         
)(
    input clk,
    input rst_n, 
    input d_en,
    input signed [DW-1:0] d_in0, 
    input signed [DW-1:0] d_in1, 
    input signed [DW-1:0] d_in2,
    input signed [DW-1:0] d_in3, 
    input signed [DW-1:0] d_in4, 
    input signed [DW-1:0] d_in5,
    input signed [DW-1:0] d_in6,
    input signed [DW-1:0] d_in7,
    input signed [DW-1:0] d_in8, 
    input signed [DW-1:0] d_in9, 
    output reg [3:0] d_out,
    output reg d_valid
    );
    
    wire signed [DW-1:0] max_1;
    wire signed [DW-1:0] max_2;
    wire signed [DW-1:0] max_3;
    wire signed [DW-1:0] max_4;
    wire signed [DW-1:0] max_5;
    wire signed [DW-1:0] max_6;
    wire signed [DW-1:0] max_7;
    wire signed [DW-1:0] max_8;
    wire signed [DW-1:0] max_9;
    wire [3:0] Max_index;

    always @(posedge clk, negedge rst_n) begin
        if(!rst_n) begin
            d_valid <= 0;
            d_out <= 0;
        end
        else if(d_en) begin
            d_valid <= 1;
            d_out <= Max_index;
        end
        else begin
            d_valid <= 0;
            d_out <= 0;
        end
    end
    
    assign max_1 = (d_in0 > d_in1) ? d_in0 : d_in1;
    assign max_2 = (d_in2 > d_in3) ? d_in2 : d_in3;
    assign max_3 = (d_in4 > d_in5) ? d_in4 : d_in5;
    assign max_4 = (d_in6 > d_in7) ? d_in6 : d_in7;
    assign max_5 = (d_in8 > d_in9) ? d_in8 : d_in9;
    assign max_6 = (max_1 > max_2) ? max_1 : max_2;
    assign max_7 = (max_3 > max_4) ? max_3 : max_4;
    assign max_8 = (max_5 > max_6) ? max_5 : max_6;
    assign max_9 = (max_7 > max_8) ? max_7 : max_8;

                   
    assign Max_index = (max_9 == d_in0) ? 0 :     
                       (max_9 == d_in1) ? 1 : 
                       (max_9 == d_in2) ? 2 :
                       (max_9 == d_in3) ? 3 :
                       (max_9 == d_in4) ? 4 :
                       (max_9 == d_in5) ? 5 :
                       (max_9 == d_in6) ? 6 :
                       (max_9 == d_in7) ? 7 :
                       (max_9 == d_in8) ? 8 :
                       (max_9 == d_in9) ? 9 : 0;
endmodule