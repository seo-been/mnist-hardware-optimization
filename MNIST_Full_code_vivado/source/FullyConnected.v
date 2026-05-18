`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/03/06 20:29:51
// Design Name: 
// Module Name: FullyConnected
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


module FULLY_CONNECTED_TOP #(
    parameter DW = 8,               
    parameter ODW = 16,               
    parameter SHIFT = 8,               
    parameter IBAW = 11,               
    parameter OBAW = 4,            
    parameter NCA = 10            
)(
    input clk,
    input rst_n,
    input [15:0] Clip_valid,
    input [DW*16-1:0] clip_data_in,
    input out_iter,
    input [DW-1:0] data_in,
//    input [DW-1:0] INbuff_da,
    input INbuff_w_en,
    input SOC_r_en,
    input FC_flag,
    input [5:0] state,
    output FC_done,
    output reg [3:0] Max_index_reg,
//    output reg Find_max_index_finish
    output reg result_valid
    );
    
    genvar i;

    wire INbuff_r_en;
    wire FC_flag_reg;
    wire [ODW-1:0] d_out [NCA-1:0];
    wire [DW-1:0] Weight_out [NCA-1:0];
    wire [DW-1:0] Fmap_out;
    reg signed [ODW-1:0] FC_da [NCA-1:0];
    reg signed [ODW-1:0] QU_da [NCA-1:0];
    reg signed [DW-1:0] QU_da_ [NCA-1:0];
    wire d_en;
    wire Qu_en;
    wire Qu_en_;
    wire [3:0] Max_index;
    wire Max_index_valid;
   

    FC_Controller FC_Controller(.clk(clk), .rst_n(rst_n), .FC_flag(FC_flag), .INbuff_r_en(INbuff_r_en), .FC_flag_reg(FC_flag_reg), .FC_done(FC_done), .d_en(d_en), .Qu_en(Qu_en), .Qu_en_(Qu_en_));
    FC_In_Buff #(.DW(DW), .AW(IBAW), .NCA(NCA)) FC_In_Buff(.clk(clk), .rst_n(rst_n), .state(state), .clip_data_in(clip_data_in), .weight_in(data_in),.w_en(INbuff_w_en), .r_en(INbuff_r_en), .Fmap_out0(Fmap_out), .Clip_valid(Clip_valid),
                                                .out_iter(out_iter), .Weight_out0(Weight_out[0]), .Weight_out1(Weight_out[1]), .Weight_out2(Weight_out[2]), .Weight_out3(Weight_out[3]), .Weight_out4(Weight_out[4]),
                                                .Weight_out5(Weight_out[5]), .Weight_out6(Weight_out[6]), .Weight_out7(Weight_out[7]), .Weight_out8(Weight_out[8]), .Weight_out9(Weight_out[9]));
    
    generate
    for(i=0;i<NCA;i=i+1) begin: FC_Layer
        FC_Layer #(.DW(DW), .ODW(ODW), .AW(IBAW)) FC_Layer(.clk(clk), .rst_n(rst_n), .start(FC_flag_reg), .d_in0(Weight_out[i]), .d_in1(Fmap_out), .d_out(d_out[i]));
    end
    endgenerate
    
    generate
    for(i=0;i<NCA;i=i+1) begin: Fc_da
        always @ (posedge clk, negedge rst_n) begin
            if(!rst_n) begin
                {FC_da[i]} <= 0;
                {QU_da[i]} <= 0;
                {QU_da_[i]} <= 0;
            end
            else begin
                if(FC_done) begin
                    FC_da[i] <= d_out[i];
                end
                else begin
                    FC_da[i] <= 0;
                end
                if(Qu_en) begin
                    QU_da[i] <= FC_da[i]>>>SHIFT;
                end
                else begin
                    QU_da[i] <= 0;
                end
                if(Qu_en_) begin
                    if(QU_da[i][ODW-1]==0) begin
                        if(QU_da[i][ODW-2:DW-1]=={(ODW-DW){1'b0}})
                            QU_da_[i] <= QU_da[i][DW-1:0];
                        else
                            QU_da_[i] <= 8'h7F;
                    end
                    else begin
                        if(QU_da[i][ODW-2:DW-1]=={(ODW-DW){1'b1}})
                            QU_da_[i] <= QU_da[i][DW-1:0];
                        else
                            QU_da_[i] <= 8'h80;
                    end
                end
                else begin
                    QU_da_[i] <= 0;
                end
            end
        end
    end
    endgenerate

    always @ (posedge clk, negedge rst_n) begin
        if(!rst_n) begin
            Max_index_reg <= 0;
            result_valid <= 0;
        end
        else begin
            if(Max_index_valid) begin
                Max_index_reg <= Max_index;
                result_valid <= Max_index_valid;
            end
            else begin
                result_valid <= 0;
            end
        end
    end
    
    Find_Max_Index #(.DW(DW)) Find_Max_Index(.clk(clk), .rst_n(rst_n), .d_en(d_en), .d_in0(QU_da_[0]), .d_in1(QU_da_[1]), .d_in2(QU_da_[2]), .d_in3(QU_da_[3]), .d_in4(QU_da_[4]), 
                            .d_in5(QU_da_[5]), .d_in6(QU_da_[6]), .d_in7(QU_da_[7]), .d_in8(QU_da_[8]), .d_in9(QU_da_[9]), .d_out(Max_index), .d_valid(Max_index_valid));
    
endmodule
