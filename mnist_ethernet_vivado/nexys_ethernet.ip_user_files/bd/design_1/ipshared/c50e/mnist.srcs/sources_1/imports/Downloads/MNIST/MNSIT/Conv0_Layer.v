`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/03/07 14:42:38
// Design Name: 
// Module Name: Layer0_Conv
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


module Conv0_Layer#(
    parameter DW=8,
    parameter ODW=16,
    parameter WBAW=4,
    parameter FBAW= 10,
    parameter Out_ch=16
)(
    input clk,
    input rst_n,
    input Active_flag,
    input [5:0] state,
    input Conv_start,
    output active_done,
    input [DW*16-1:0] Weight_da,
    input [DW-1:0] Pix_da_in,
    output Weight_rd_en,
    output Fmap_rd_en,
    output Conv_done,
    output [ODW*16-1:0] Cram_da_out_bundle,
    output reg post_enable
    );
    
    localparam CONV1_LD_WEI=4;
    localparam CONV1_LD_IMG=6;
    localparam Conv0_slice = 28;

    
    genvar i, j;
    
    wire Weight_valid;
    wire [1:0] fifo_rd_en;
    wire [1:0] fifo_wr_en;
    wire [ODW-1:0] Conv_data[0:15];
    
    wire [ODW-1:0] Cram_da_out[0:15];
    wire [ODW*16-1:0] Fmap_da_out;
    
    wire Conv_out_valid;
    wire Cram_rd_en;
 
    reg [9:0] Cram_waddr;
    reg [9:0] Cram_raddr;

    Channel_array Channel_array(.clk(clk), .rst_n(rst_n), .fifo_wr_en(fifo_wr_en), .fifo_rd_en(fifo_rd_en), .Pix_da(Pix_da_in), .weight_valid(Weight_valid), .Fmap_da_out(Fmap_da_out), .Weight_da(Weight_da));
    Conv_control Conv_control(.clk(clk), .rst_n(rst_n), .Conv_start(Conv_start), .Fmap_rd_en(Fmap_rd_en), .fifo_wr_en(fifo_wr_en), .Active_flag(Active_flag), .fifo_rd_en(fifo_rd_en), .Weight_valid(Weight_valid), 
                                .Weight_rd_en(Weight_rd_en), .Cram_rd_en(Cram_rd_en), .Conv_out_valid(Conv_out_valid), .Conv_done(Conv_done), .active_done(active_done));
    
    assign Cram_da_out_bundle = {Cram_da_out[0], Cram_da_out[1], Cram_da_out[2], Cram_da_out[3], 
                                  Cram_da_out[4], Cram_da_out[5], Cram_da_out[6], Cram_da_out[7],
                                  Cram_da_out[8], Cram_da_out[9], Cram_da_out[10], Cram_da_out[11], 
                                  Cram_da_out[12], Cram_da_out[13], Cram_da_out[14], Cram_da_out[15]};
    
    
    generate
    for(i=0;i<Out_ch;i=i+1) begin : OUT_CH
        Conv0_out_mem Conv0_out_mem(.clk(clk), .da_in(Conv_data[i]), .wr_en(Conv_out_valid), .waddr(Cram_waddr), .rd_en(Cram_rd_en), .raddr(Cram_raddr), .da_out(Cram_da_out[i]));
    end
    endgenerate
    
    generate
    for(j=0;j<Out_ch;j=j+1) begin : Conv_out
        assign Conv_data[j] = Fmap_da_out[ODW*(16-j)-1:ODW*(15-j)];
    end
    endgenerate
    
    
    always @(posedge clk or negedge rst_n)
    begin
        if(!rst_n)
        begin
            Cram_waddr <= 0;
        end
        else
        begin
            if(Conv_out_valid)
            begin
                if(Cram_waddr == 783)
                begin
                    Cram_waddr <= 0;
                end
                else
                    Cram_waddr <= Cram_waddr + 1;
            end
            else
            begin
                Cram_waddr <= Cram_waddr;
            end
        end
    end
    
    reg [1:0] Cram_rd_cnt;
    reg [3:0] Cram_row_cnt;
    
    
    always @(posedge clk or negedge rst_n)
    begin
        if(!rst_n)
        begin
            Cram_raddr <= 0;
            Cram_rd_cnt <= 0;
            Cram_row_cnt <= 0;
        end
        else
        begin
            if(Cram_rd_en)
            begin
                if(Cram_raddr == Conv0_slice**2 - 1)
                begin
                    Cram_raddr <= 0;
                end
                else
                begin
                    if(Cram_rd_cnt == 3)
                    begin
                        if(Cram_row_cnt == 13)
                        begin
                            Cram_row_cnt <= 0;
                            Cram_raddr <= Cram_raddr + 1;
                        end
                        else
                        begin
                            Cram_raddr <= Cram_raddr - Conv0_slice + 1;
                            Cram_row_cnt <= Cram_row_cnt + 1;
                        end
                        
                    end
                    else if(Cram_rd_cnt == 1)
                    begin
                        Cram_raddr <= Cram_raddr + Conv0_slice - 1;
                    end
                    else
                    begin
                        Cram_raddr <= Cram_raddr + 1;
                    end
                end
                Cram_rd_cnt <= Cram_rd_cnt + 1;
            end
            else
            begin
                Cram_raddr <= 0;
                Cram_rd_cnt <= 0;
                Cram_row_cnt <= 0;
            end
        end
    end
    
    always @(posedge clk or negedge rst_n)
    begin
        if(!rst_n)
        begin
            post_enable <= 0;
        end
        else
        begin
            post_enable <= Cram_rd_en;
        end
    end
  
    
endmodule
