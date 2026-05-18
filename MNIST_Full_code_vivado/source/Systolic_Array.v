`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/03/05 14:47:37
// Design Name: 
// Module Name: Systolic_Array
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
module Systolic_Array#(
    parameter DW=8,
              ODW=16
)(
    input clk,
    input rst_n,
    input signed [DW-1:0] Pix_da0,
    input signed [DW-1:0] Pix_da1,
    input signed [DW-1:0] Pix_da2,
    input signed [DW-1:0] Wei_da,
    input weight_valid,
    output reg signed [ODW-1:0] Fmap_da
    );
    
    reg [3:0] cnt;
    
    wire signed [ODW-1:0] pe_result [0:8];
    wire signed [ODW-1:0] adder_result[0:1];
    reg signed [ODW-1:0] adder0_out; 
    reg signed [ODW-1:0] adder1_da_in; 
    
    wire Weight_wr_en[0:8];
    
    genvar i ;
    
    generate
    for(i=0;i<9;i=i+1) begin
        assign Weight_wr_en[i] = (cnt==i) ? weight_valid : 0 ;
    end
    endgenerate 
    
    always @ (posedge clk or negedge rst_n)
    begin
        if(!rst_n) begin
            adder0_out<=0;
            adder1_da_in<=0;
            Fmap_da<=0;
            cnt<=0;
        end
        else begin
            adder0_out<=adder_result[0];
            adder1_da_in<=pe_result[8];
            Fmap_da<=adder_result[1];
            if(weight_valid) begin
                if(cnt==8)
                    cnt<=0;
                else
                    cnt<=cnt+1;                
            end
        end
    end
    
    assign adder_result[0] = pe_result[2] + pe_result[5];
    assign adder_result[1] = adder0_out + adder1_da_in;
    
   
    pe pe0(.clk(clk), .rst_n(rst_n), .pixel_data(Pix_da0), .weight_data(Wei_da), .weight_valid(Weight_wr_en[0]), .back_accum(16'b0), .acc_result(pe_result[0]));
    pe pe1(.clk(clk), .rst_n(rst_n), .pixel_data(Pix_da0), .weight_data(Wei_da), .weight_valid(Weight_wr_en[1]), .back_accum(pe_result[0]), .acc_result(pe_result[1]));
    pe pe2(.clk(clk), .rst_n(rst_n), .pixel_data(Pix_da0), .weight_data(Wei_da), .weight_valid(Weight_wr_en[2]), .back_accum(pe_result[1]), .acc_result(pe_result[2]));
    pe pe3(.clk(clk), .rst_n(rst_n), .pixel_data(Pix_da1), .weight_data(Wei_da), .weight_valid(Weight_wr_en[3]), .back_accum(16'b0), .acc_result(pe_result[3]));
    pe pe4(.clk(clk), .rst_n(rst_n), .pixel_data(Pix_da1), .weight_data(Wei_da), .weight_valid(Weight_wr_en[4]), .back_accum(pe_result[3]), .acc_result(pe_result[4]));
    pe pe5(.clk(clk), .rst_n(rst_n), .pixel_data(Pix_da1), .weight_data(Wei_da), .weight_valid(Weight_wr_en[5]), .back_accum(pe_result[4]), .acc_result(pe_result[5]));
    pe pe6(.clk(clk), .rst_n(rst_n), .pixel_data(Pix_da2), .weight_data(Wei_da), .weight_valid(Weight_wr_en[6]), .back_accum(16'b0), .acc_result(pe_result[6]));
    pe pe7(.clk(clk), .rst_n(rst_n), .pixel_data(Pix_da2), .weight_data(Wei_da), .weight_valid(Weight_wr_en[7]), .back_accum(pe_result[6]), .acc_result(pe_result[7]));
    pe pe8(.clk(clk), .rst_n(rst_n), .pixel_data(Pix_da2), .weight_data(Wei_da), .weight_valid(Weight_wr_en[8]), .back_accum(pe_result[7]), .acc_result(pe_result[8]));
    
    
    
endmodule
