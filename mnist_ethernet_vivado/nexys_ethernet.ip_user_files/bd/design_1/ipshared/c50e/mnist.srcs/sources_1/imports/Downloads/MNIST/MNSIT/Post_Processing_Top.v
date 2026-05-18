`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/03/05 16:26:55
// Design Name: 
// Module Name: Post_Processing_Top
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


module Post_Conv0_Top#(
    parameter DW = 16,
    parameter ODW = 8,
    parameter WBAW = 4,
    parameter FBAW = 10,
    parameter Out_ch = 16,
    parameter SHIFT = 6
    )(
    input clk,
    input nRst,
    
    input [DW*16-1:0] data_in,
    
    input post_enable,
    output wire [Out_ch-1:0] Clip_valid,
    output [DW*16-1:0] Layer0_Clip_out
    );
    
    genvar i, j;
    
    wire [Out_ch-1:0] Act_valid;
    wire [Out_ch-1:0] Pool_valid;
    wire [Out_ch-1:0] Shift_valid;
    wire [DW-1:0] Act_out[0:Out_ch-1];
    wire [DW-1:0] Pool_out[0:Out_ch-1];
    wire [DW-1:0] Shift_out[0:Out_ch-1];
    wire [ODW-1:0] Clip_out[0:Out_ch-1];
    
    generate
    for(i=0;i<Out_ch;i=i+1) begin : gen_act
        Activation Active_Function(.clk(clk), .nRst(nRst), .act_en(post_enable), .Act_in(data_in[DW*(16-i)-1:DW*(15-i)]), .Act_out(Act_out[i]), .Act_valid(Act_valid[i]));
    end
    endgenerate
    
    generate
    for(j=0;j<Out_ch;j=j+1) begin : gen_pool
        Pooling Max_Pooling(.clk(clk), .nRst(nRst), .Pool_en(Act_valid[j]), .Pool_in(Act_out[j]), .valid(Pool_valid[j]), .Pool_out(Pool_out[j]));
    end
    endgenerate
    
    generate
    for(j=0;j<Out_ch;j=j+1) begin : gen_shift
        Qu_Shifter# (.DW(DW), .SHIFT(SHIFT)) Shifter(.clk(clk), .nRst(nRst), .Shift_en(Pool_valid[j]), .Shift_in(Pool_out[j]), .valid(Shift_valid[j]), .Shift_out(Shift_out[j]));
    end
    endgenerate
    
    generate
    for(j=0;j<Out_ch;j=j+1) begin : gen_clip
        Qu_Clipper# (.DW(DW), .ODW(ODW)) Clipper(.clk(clk), .nRst(nRst), .Clip_en(Shift_valid[j]), .Clip_in(Shift_out[j]), .valid(Clip_valid[j]), .Clip_out(Clip_out[j]));
    end
    endgenerate
    
    assign Layer0_Clip_out = {Clip_out[0], Clip_out[1], Clip_out[2], Clip_out[3], 
                              Clip_out[4], Clip_out[5], Clip_out[6], Clip_out[7], 
                              Clip_out[8], Clip_out[9], Clip_out[10], Clip_out[11], 
                              Clip_out[12], Clip_out[13], Clip_out[14], Clip_out[15]};
    
endmodule
