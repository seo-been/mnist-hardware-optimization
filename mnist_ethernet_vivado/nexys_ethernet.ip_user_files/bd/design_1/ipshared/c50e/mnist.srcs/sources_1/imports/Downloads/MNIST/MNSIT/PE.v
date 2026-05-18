`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/03/05 13:30:35
// Design Name: 
// Module Name: PE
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
module pe#(
    parameter DW=8,
              ODW=16
)
(
    input clk,rst_n,
    input signed [DW-1:0] pixel_data,
    input signed [DW-1:0] weight_data,
    input weight_valid,
    input signed [ODW-1:0] back_accum,
    output reg [ODW-1:0] acc_result
    );
    
    wire signed [ODW-1:0] mul_result;
    wire signed [ODW-1:0] add_result;
    reg signed [DW-1:0] weight;
    
    always @ (posedge clk or negedge rst_n)
    begin
        if(!rst_n) begin
            weight<=0;
            acc_result<=0;
        end
        else begin
            acc_result<=add_result;
            if(weight_valid)
                weight<=weight_data;
        end
    end

    assign add_result= back_accum+mul_result;
    assign mul_result=weight*pixel_data;
    
endmodule
