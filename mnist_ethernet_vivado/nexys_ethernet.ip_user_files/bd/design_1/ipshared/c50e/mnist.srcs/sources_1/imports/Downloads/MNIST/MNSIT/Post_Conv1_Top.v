`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/03/11 22:20:09
// Design Name: 
// Module Name: Post_Conv1_Top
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


module Post_Conv1_Top#(
    parameter DW = 16,
    parameter ODW = 8,
    parameter Out_ch = 16,
    parameter SHIFT = 7
    )(
    input clk,
    input nRst,
    
    input [DW*16-1:0] data_in,
    input enable,
    
    output [ODW*16-1:0] Layer1_Clip_out,
    output wire [Out_ch-1:0] Clip_valid
    );
    
    wire [Out_ch-1:0] Act_valid;
    wire [Out_ch-1:0] Pool_valid;
    wire [Out_ch-1:0] Shift_valid;
    wire [DW-1:0] Act_out[0:Out_ch-1];
    wire [DW-1:0] Pool_out[0:Out_ch-1];
    wire [DW-1:0] Shift_out[0:Out_ch-1];
    wire [ODW-1:0] Clip_out[0:Out_ch-1];
    
    wire [DW-1:0] data [0:Out_ch-1];
    genvar i, j;
    
    generate
    for(i=0;i<Out_ch;i=i+1) begin : gen_data
        assign data[i] = data_in[DW*(16-i)-1:DW*(15-i)];
    end
    endgenerate
    
    generate
    for(i=0;i<Out_ch;i=i+1) begin : gen_act
        Activation Active_Function(.clk(clk), .nRst(nRst), .act_en(enable), .Act_in(data_in[DW*(16-i)-1:DW*(15-i)]), .Act_out(Act_out[i]), .Act_valid(Act_valid[i]));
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

    assign Layer1_Clip_out = {Clip_out[0], Clip_out[1], Clip_out[2], Clip_out[3], 
                             Clip_out[4], Clip_out[5], Clip_out[6], Clip_out[7], 
                             Clip_out[8], Clip_out[9], Clip_out[10], Clip_out[11], 
                             Clip_out[12], Clip_out[13], Clip_out[14], Clip_out[15]};
    
endmodule
