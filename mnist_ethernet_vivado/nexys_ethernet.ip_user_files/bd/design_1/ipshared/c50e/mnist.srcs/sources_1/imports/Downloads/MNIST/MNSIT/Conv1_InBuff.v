`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/03/14 13:32:24
// Design Name: 
// Module Name: Conv1_InBuff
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


module Conv1_InBuff#(
    parameter DW = 8,
    parameter WBAW = 8,
    parameter FBAW = 8,// fix
    parameter In_ch = 16,
    parameter Out_ch = 32
    )(
    input clk,
    input nRst,
    
    input Conv_done,
    input [DW*16-1:0] clip_data_in,
    input [DW-1:0] data_in,
    input SOC_wr_en,
    input Out_iter,
    
    input [5:0] state,    
    input Weight_rd_en,
    input Fmap_rd_en,
    input [4:0] current_in_iter,
    input [15:0] Clip_valid,
    
    output [DW-1:0] Pix_da_in,
    output [DW*16-1:0] Weight_da
     );
     
     genvar i;
     localparam CONV2_LD_WEI = 15;
     
    wire [DW-1:0] Pix_da[0:15];    
    reg [FBAW-1:0] Fmap_waddr [0:15];
    reg [FBAW-1:0] Fmap_raddr [0:15];
    wire [FBAW-1:0] Fmap_addr [0:15];
    wire fbuffer_rd_en[0:15];
    wire Fmap_wr_en [0:15];
    
    wire [DW-1:0] Fmap_data[0:15];
    
    reg [WBAW-1:0] Weight_waddr[0:Out_ch-1];
    reg [WBAW-1:0] Weight_raddr[0:Out_ch-1];
    wire [WBAW-1:0] Weight_addr[0:Out_ch-1];
    wire  Weight_wr_en[0:Out_ch-1];
    wire Wbuffer_rd_en[0:1];
    wire [DW-1:0] Weight_Out [0:Out_ch-1];
    reg [14:0] Weight_wr_cnt;
     
    generate 
    for(i=0;i<16;i=i+1) begin : F_Buffer
        Buffer# (.DW(DW),  .DEPTH(196)) Fmap_Buffer ( .clk(clk), .d_in(Fmap_data[i]), .addr(Fmap_addr[i]), .w_en(Fmap_wr_en[i]), .r_en(fbuffer_rd_en[i]), .d_out(Pix_da[i]));
        assign fbuffer_rd_en[i] = current_in_iter==i+1 ? Fmap_rd_en : 0;
        assign Fmap_data[i] = clip_data_in[DW*(16-i)-1:DW*(15-i)];
        assign Fmap_wr_en[i]= Clip_valid[i];
    end
    endgenerate    
           
    assign Pix_da_in = (current_in_iter ==1) ? Pix_da[0] :
                       (current_in_iter ==2) ? Pix_da[1] :
                       (current_in_iter ==3) ? Pix_da[2] :
                       (current_in_iter ==4) ? Pix_da[3] :
                       (current_in_iter ==5) ? Pix_da[4] :
                       (current_in_iter ==6) ? Pix_da[5] :
                       (current_in_iter ==7) ? Pix_da[6] :
                       (current_in_iter ==8) ? Pix_da[7] :
                       (current_in_iter ==9) ? Pix_da[8] :
                       (current_in_iter ==10) ? Pix_da[9] :
                       (current_in_iter ==11) ? Pix_da[10] :
                       (current_in_iter ==12) ? Pix_da[11] :
                       (current_in_iter ==13) ? Pix_da[12] :
                       (current_in_iter ==14) ? Pix_da[13] :
                       (current_in_iter ==15) ? Pix_da[14] :
                       (current_in_iter ==16) ? Pix_da[15] : 0 ;
                                       
    
    generate 
    for(i=0;i<16;i=i+1) begin
    assign Fmap_addr[i] = fbuffer_rd_en[i] ? Fmap_raddr[i] : Fmap_wr_en[i] ? Fmap_waddr[i] : 0;
    end
    endgenerate 
    
        generate 
    for(i=0;i<16;i=i+1) begin
        always @ (posedge clk or negedge nRst)
        begin
            if(!nRst) begin
                Fmap_waddr[i]<=0;
                Fmap_raddr[i]<=0;
            end
            else begin
                if(Fmap_wr_en[i]) begin
                    if(Fmap_waddr[i]==195) begin
                        Fmap_waddr[i]<=0;
                    end
                    else begin
                        Fmap_waddr[i]<=Fmap_waddr[i]+1;
                    end
                end    
                else begin
                    Fmap_waddr[i]<=Fmap_waddr[i];
                end
                if(fbuffer_rd_en[i]) begin
                    if(Fmap_raddr[i]==195) begin
                        Fmap_raddr[i]<=0;
                    end
                    else begin
                        Fmap_raddr[i]<=Fmap_raddr[i]+1;
                    end
                end
            end
        end
    end
    endgenerate 
     
   assign Wbuffer_rd_en[0]= !Out_iter ? Weight_rd_en : 0;       
   assign Wbuffer_rd_en[1]= Out_iter ? Weight_rd_en : 0;      
   assign Weight_da = Out_iter ? {Weight_Out[16],Weight_Out[17],Weight_Out[18],Weight_Out[19],Weight_Out[20],Weight_Out[21],Weight_Out[22],Weight_Out[23],
                        Weight_Out[24],Weight_Out[25],Weight_Out[26],Weight_Out[27],Weight_Out[28],Weight_Out[29],Weight_Out[30],Weight_Out[31]} :
                        {Weight_Out[0],Weight_Out[1],Weight_Out[2],Weight_Out[3],Weight_Out[4],Weight_Out[5],Weight_Out[6],Weight_Out[7],
                        Weight_Out[8],Weight_Out[9],Weight_Out[10],Weight_Out[11],Weight_Out[12],Weight_Out[13],Weight_Out[14],Weight_Out[15]};
   generate 
    for(i=0;i<32;i=i+1) begin : Weight
        Buffer#(.DW(DW), .DEPTH(144)) Weight_Buffer(.clk(clk), .d_in(data_in), .addr(Weight_addr[i]), .w_en(Weight_wr_en[i]), .r_en(Wbuffer_rd_en[i/16]), .d_out(Weight_Out[i]));
        assign Weight_addr[i] = Wbuffer_rd_en[i/16] ? Weight_raddr[i] : Weight_wr_en[i] ? Weight_waddr[i]:0;
        assign Weight_wr_en[i] = SOC_wr_en && (Weight_wr_cnt>=144*i && Weight_wr_cnt<144*(i+1))&&(state == CONV2_LD_WEI) ? SOC_wr_en : 0;
    end
    endgenerate
    
    always @ (posedge clk or negedge nRst)
    begin
        if(!nRst) begin
            Weight_wr_cnt<=0;
        end
        else begin
            if(SOC_wr_en&&(state == CONV2_LD_WEI)) begin
                if(Weight_wr_cnt==4607)
                    Weight_wr_cnt<=0;   
                else
                    Weight_wr_cnt<=Weight_wr_cnt+1;   
            end
            else
                Weight_wr_cnt<=Weight_wr_cnt; 
        end    
    end
    
    generate 
    for(i=0;i<Out_ch;i=i+1) begin
        always @ (posedge clk or negedge nRst)
        begin
            if(!nRst) begin
                Weight_waddr[i]<=0;
                Weight_raddr[i]<=0;
            end
            else begin
                if(Weight_wr_en[i]) begin
                    if(Weight_waddr[i]==143) begin
                        Weight_waddr[i]<=0;
                    end
                    else begin
                        Weight_waddr[i]<=Weight_waddr[i]+1;
                    end
                end
                if(Wbuffer_rd_en[i/16]) begin
                    if(Weight_raddr[i]==143) begin
                        Weight_raddr[i]<=0;
                    end
                    else begin
                        Weight_raddr[i]<=Weight_raddr[i]+1;
                    end
                end
            end
        end
    end
    endgenerate 
     
endmodule
