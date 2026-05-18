`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/03/11 13:53:44
// Design Name: 
// Module Name: Conv0_InBuff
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


module Conv0_InBuff#(
    parameter DW = 8,
    parameter WBAW = 4,
    parameter FBAW = 10,
    parameter Out_ch = 16
    )(
    input clk,
    input nRst,
    
    input Conv_done,
    input [DW-1:0] data_in,
    input SOC_wr_en,
    
    input [5:0] state,
    input Weight_rd_en,
    input Fmap_rd_en,
    
    output [DW-1:0] Pix_da_in,
    output [DW*16-1:0] Weight_da
    );
    
    localparam CONV1_LD_WEI=4;
    localparam CONV1_LD_IMG=6;
    
    genvar i;
    
    reg [FBAW-1:0] Fmap_waddr,Fmap_raddr;
    wire [FBAW-1:0] Fmap_addr;
    wire Fmap_wr_en;
    
    reg [WBAW-1:0] Weight_waddr[0:Out_ch-1];
    reg [WBAW-1:0] Weight_raddr;
    wire [WBAW-1:0] Weight_addr[0:Out_ch-1];

    wire Weight_wr_en[0:Out_ch-1];
    
    wire [DW-1:0] Weight_Out[0:Out_ch-1];

    reg [7:0] Weight_wr_cnt;
    
    assign Fmap_wr_en = (state == CONV1_LD_IMG) ? SOC_wr_en : 0;
    assign Fmap_addr = Fmap_rd_en ? Fmap_raddr : Fmap_wr_en ? Fmap_waddr : 0;
    assign Weight_da = {Weight_Out[0],Weight_Out[1],Weight_Out[2],Weight_Out[3],Weight_Out[4],Weight_Out[5],Weight_Out[6],Weight_Out[7],
                        Weight_Out[8],Weight_Out[9],Weight_Out[10],Weight_Out[11],Weight_Out[12],Weight_Out[13],Weight_Out[14],Weight_Out[15]};
     
    Buffer# (.DW(DW), .DEPTH(784)) Fmap_Buffer ( .clk(clk), .d_in(data_in), .addr(Fmap_addr), .w_en(Fmap_wr_en), .r_en(Fmap_rd_en), .d_out(Pix_da_in));
    
    generate 
    for(i=0;i<Out_ch;i=i+1) begin : Weight
        Buffer#(.DW(DW), .DEPTH(9)) Weight_Buffer(.clk(clk), .d_in(data_in), .addr(Weight_addr[i]), .w_en(Weight_wr_en[i]), .r_en(Weight_rd_en), .d_out(Weight_Out[i]));
        assign Weight_addr[i] = Weight_rd_en ? Weight_raddr : Weight_wr_en[i] ? Weight_waddr[i]:0;
        assign Weight_wr_en[i] = (state == CONV1_LD_WEI) && (Weight_wr_cnt>=9*i && Weight_wr_cnt<9*(i+1)) ? SOC_wr_en : 0;
    end
    endgenerate 
    
    always @ (posedge clk or negedge nRst)
    begin
        if(!nRst) begin
            Fmap_waddr<=0;
            Fmap_raddr<=0;
        end
        else begin
            if(Fmap_wr_en) begin
                if(Fmap_waddr==783)
                    Fmap_waddr<=0;
                else
                    Fmap_waddr<=Fmap_waddr+1;
            end
            else
                Fmap_waddr<=Fmap_waddr;
            if(Fmap_rd_en) begin
                if(Fmap_raddr==783)
                    Fmap_raddr<=0;
                else
                Fmap_raddr<=Fmap_raddr+1;
            end
            else
                Fmap_raddr<=Fmap_raddr;    
        end
    end
    
    generate 
    for(i=0;i<Out_ch;i=i+1) begin
        always @ (posedge clk or negedge nRst)
        begin
            if(!nRst) begin
                Weight_waddr[i]<=0;
                Weight_raddr<=0;
            end
            else begin
                if(Weight_wr_en[i]) begin
                    if( Weight_waddr[i]==8) begin
                        Weight_waddr[i]<=0;
                    end
                    else begin
                         Weight_waddr[i]<=Weight_waddr[i]+1;
                     end                    
                end
                else begin
                    Weight_waddr[i]<=Weight_waddr[i];
                end
                if(Weight_rd_en) begin
                    if(Weight_raddr==8)
                        Weight_raddr<=0;
                    else
                        Weight_raddr<=Weight_raddr+1;
                end
                else
                    Weight_raddr<=Weight_raddr;
            end
        end
    end
    endgenerate 
    
    always @ (posedge clk or negedge nRst)
    begin
        if(!nRst)
            Weight_wr_cnt<=0;
        else begin
            if(state==CONV1_LD_WEI) begin
                if(SOC_wr_en) begin
                    if(Weight_wr_cnt==143)
                        Weight_wr_cnt<=0;
                    else
                        Weight_wr_cnt<=Weight_wr_cnt+1;
                end
                else
                    Weight_wr_cnt<=Weight_wr_cnt;                
            end
        end    
    end
    
endmodule
