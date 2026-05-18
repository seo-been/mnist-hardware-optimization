`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/03/05 20:19:52
// Design Name: 
// Module Name: Channel_array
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


module Channel_array#(
    parameter DW=8,
              ODW=16
)(
    input clk,rst_n,
    input [DW-1:0] Pix_da,
    input [1:0] fifo_wr_en,
    input [1:0] fifo_rd_en,
    input [DW*16-1:0] Weight_da,
    input weight_valid,
    output  [ODW*16-1:0] Fmap_da_out
    );

    wire [DW-1:0] fifo_out [0:1];
    wire [ODW-1:0] Fmap_da [0:15];
    
    assign Fmap_da_out = {Fmap_da[0],Fmap_da[1],Fmap_da[2],Fmap_da[3],Fmap_da[4],Fmap_da[5],Fmap_da[6],Fmap_da[7],
                          Fmap_da[8],Fmap_da[9],Fmap_da[10],Fmap_da[11],Fmap_da[12],Fmap_da[13],Fmap_da[14],Fmap_da[15]};
    
    FIFO FIFO0 (.clk(clk), .rst_n(rst_n), .d_in(Pix_da), .wr_en(fifo_wr_en[0]), .rd_en(fifo_rd_en[0]), .d_out(fifo_out[0]));
    FIFO FIFO1 (.clk(clk), .rst_n(rst_n), .d_in(fifo_out[0]), .wr_en(fifo_wr_en[1]), .rd_en(fifo_rd_en[1]), .d_out(fifo_out[1]));
    
    genvar i;
    
    generate 
    for(i=0;i<16;i=i+1) begin : Systolic
        Systolic_Array Systolic_Array(.clk(clk), .rst_n(rst_n), .Pix_da0(fifo_out[1]), .Pix_da1(fifo_out[0]), .Pix_da2(Pix_da), .Wei_da(Weight_da[DW*(16-i)-1:DW*(15-i)]), .weight_valid(weight_valid), .Fmap_da(Fmap_da[i]));
    end
    endgenerate 
    
    
    
endmodule
