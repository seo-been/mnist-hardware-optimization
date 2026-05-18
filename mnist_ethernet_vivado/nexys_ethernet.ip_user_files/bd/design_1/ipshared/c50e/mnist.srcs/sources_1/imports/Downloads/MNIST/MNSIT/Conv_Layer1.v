`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/03/11 10:44:08
// Design Name: 
// Module Name: Conv_Layer1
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
module Conv_Layer1#(
    parameter DW=8,
    parameter ODW=16,
    parameter WBAW=4,
    parameter FBAW= 10,
    parameter CMAW = 8,
    parameter In_ch=16,
    parameter Out_ch=32
)(
    input clk,
    input rst_n,
    input [DW-1:0] Fmap_data_in,
    input Active_flag,
    input [DW*16-1:0] Weight_da_in,
    input Conv_start,
    output [ODW*16-1:0] Conv_da_out,
    output Conv_done,
    output reg Conv_da_valid,
    output [4:0] current_in_iter,
    output Fmap_rd_en,
    output Weight_rd_en,
    output active_done
    );
    
    localparam RD_Fmap=1;
    localparam RD_Weight=2;
    
    localparam Conv1_slice = 14;
    
    genvar i;
    

    
        
    wire [1:0] fifo_rd_en;
    wire [1:0] fifo_wr_en;
    
    wire  Cram_rd_en ;
    
    wire  Cram_wr_en ;
    reg [CMAW-1:0] Cram_waddr;
    reg [CMAW-1:0] Cram_raddr;
    wire Weight_valid;
    
    wire [ODW*16-1:0] Fmap_da_out;
    reg [ODW-1:0] Cram_da_in [0:15];
    wire [ODW-1:0] Cram_da_out [0:15];
    wire [ODW-1:0] adder_result[0:15];

    assign Conv_da_out = (Conv_da_valid) ? { Cram_da_out[0],Cram_da_out[1],Cram_da_out[2],Cram_da_out[3],Cram_da_out[4],Cram_da_out[5],Cram_da_out[6],Cram_da_out[7],
                           Cram_da_out[8],Cram_da_out[9],Cram_da_out[10],Cram_da_out[11],Cram_da_out[12],Cram_da_out[13],Cram_da_out[14],Cram_da_out[15]} : 0;
                        
    
    Channel_array Channel_array(.clk(clk), .rst_n(rst_n), .fifo_wr_en(fifo_wr_en), .fifo_rd_en(fifo_rd_en), .Pix_da(Fmap_data_in), .weight_valid(Weight_valid), .Fmap_da_out(Fmap_da_out), .Weight_da(Weight_da_in));
    Conv_control1 Conv_control(.clk(clk), .rst_n(rst_n), .Conv_start(Conv_start), .Fmap_rd_en(Fmap_rd_en), .fifo_wr_en(fifo_wr_en), .fifo_rd_en(fifo_rd_en), .Weight_valid(Weight_valid), .Weight_rd_en(Weight_rd_en),
                                .Cram_wr_en(Cram_wr_en), .Cram_rd_en(Cram_rd_en), .Conv_done(Conv_done), .current_in_iter(current_in_iter), .active_done(active_done));
    

    generate 
    for(i=0;i<16;i=i+1) begin :adder
        assign adder_result[i] = Fmap_da_out[ODW*(16-i)-1:ODW*(15-i)]+Cram_da_out[i];        
    end
    endgenerate 
    
    generate 
    for(i=0;i<16;i=i+1) begin 
    always @ (posedge clk or negedge rst_n)
        begin
            if(!rst_n) begin
                Cram_da_in[i]<=0;
            end
            else begin
                Cram_da_in[i]<=adder_result[i];
            end
        end
    end
    endgenerate 


    generate 
    for(i=0;i<16;i=i+1) begin : Conv_mem
        Conv_mem# (.CMDW(ODW), .CMAW(CMAW), .DEPTH(256)) Conv_mem(.clk(clk), .d_in(Cram_da_in[i]), .raddr(Cram_raddr), .waddr(Cram_waddr), .r_en(Cram_rd_en||Active_flag), .w_en(Cram_wr_en), .d_out(Cram_da_out[i]));
    end
    endgenerate 
    
    reg [1:0] Cram_rd_cnt;
    reg [2:0] Cram_row_cnt;
    
    always @ (posedge clk or negedge rst_n)
    begin
        if(!rst_n) begin
            Cram_waddr<=0;
            Cram_raddr<=0;
            Cram_rd_cnt <= 0;
            Cram_row_cnt <= 0;
        end
        else 
        begin
            if(Cram_wr_en) begin
                if( Cram_waddr==195)
                    Cram_waddr<=0;
                else
                    Cram_waddr<=Cram_waddr+1;                
            end
            else
                Cram_waddr<=Cram_waddr;
            if(Cram_rd_en) begin
                if(Cram_raddr==195)
                    Cram_raddr<=0;
                else
                    Cram_raddr<=Cram_raddr+1;
            end
            else if(Active_flag) 
            begin
                if(Cram_raddr == Conv1_slice**2-1)
                begin
                    Cram_raddr <= 0;
                end
                else
                begin
                    if(Cram_rd_cnt == 3)
                    begin
                        if(Cram_row_cnt == 6)
                        begin
                            Cram_row_cnt <= 0;
                            Cram_raddr <= Cram_raddr + 1;
                        end
                        else
                        begin
                            Cram_raddr <= Cram_raddr - Conv1_slice + 1;
                            Cram_row_cnt <= Cram_row_cnt + 1;
                        end
                        
                    end
                    else if(Cram_rd_cnt == 1)
                    begin
                        Cram_raddr <= Cram_raddr + Conv1_slice - 1;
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
                Cram_raddr<=Cram_raddr;
                Cram_rd_cnt <= 0;
                Cram_row_cnt <= 0;
            end    
        end
    end
    
    always @ (posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            Conv_da_valid<=0;
        end
        else begin
            Conv_da_valid<=Active_flag;
        end
    end
endmodule
