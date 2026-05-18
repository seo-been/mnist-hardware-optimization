`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/03/06 20:32:29
// Design Name: 
// Module Name: FC_In_Buff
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


module FC_In_Buff #(
    parameter DW = 8,               
    parameter AW = 11,             
    parameter NCA = 10,            
    parameter NIC = 32  // number of input channel      
)(
    input clk,
    input rst_n,
    input [DW*16-1:0] clip_data_in,
    input [DW-1:0] weight_in,
    input w_en,
    input r_en,
    input [5:0] state,
    input [15:0] Clip_valid,
    input out_iter,
    output [DW-1:0] Weight_out0,
    output [DW-1:0] Weight_out1,
    output [DW-1:0] Weight_out2,
    output [DW-1:0] Weight_out3,
    output [DW-1:0] Weight_out4,
    output [DW-1:0] Weight_out5,
    output [DW-1:0] Weight_out6,
    output [DW-1:0] Weight_out7,
    output [DW-1:0] Weight_out8,
    output [DW-1:0] Weight_out9,
    output [DW-1:0] Fmap_out0
    );
    genvar i;
    genvar j;
    
    localparam IDLE         = 3'd0,
               LD_WEI        = 3'd1,
               LD_INF         = 3'd2,
               FC         = 3'd3,
               FC_LD_WEI = 26,
               FC_CONV = 29;
               
    wire Weight_w_en[0:NCA-1];
    wire [NIC-1:0] Fmap_w_en;
//    wire [15:0] Fmap_data;
    wire [DW-1:0] Fmap_data_in[0:NIC-1];
    reg r_en_;
    wire [NIC-1:0] Fmap_r_en;
    reg [NIC-1:0] Fmap_r_en_;
    
    reg [13:0] Weight_w_cnt;
    reg [10:0] Fmap_r_cnt;
    wire [DW-1:0] Weight_out [0:NCA-1];
    wire [DW-1:0] Fmap_out [0:NIC-1];
    reg [4:0] index_cnt;
    
    wire [5:0] fmap_addr[0:NIC-1];
    reg [5:0] fmap_waddr[0:NIC-1];
    reg [5:0] fmap_raddr[0:NIC-1];
    
    wire [10:0] Weight_addr[0:NCA-1];
    reg [10:0] Weight_raddr;
    reg [10:0] Weight_waddr[0:NCA-1];
    
    generate
    for(j=0;j<16;j=j+1) begin : fmap_data
        assign Fmap_data_in[j+16] = out_iter ? clip_data_in[DW*(16-j)-1:DW*(15-j)] : 0;
        assign Fmap_data_in[j] = out_iter ? 0 : clip_data_in[DW*(16-j)-1:DW*(15-j)];
        assign Fmap_w_en[j+16] = out_iter ? Clip_valid[j] : 0;
        assign Fmap_w_en[j] = out_iter ? 0 : Clip_valid[j];
    end
    endgenerate

    generate
    for(i=0;i<NIC;i=i+1) begin : fmap_r_enable
        assign Fmap_r_en[i] = ((state == FC_CONV) && (Fmap_r_cnt>=(0+i)*7*7 && Fmap_r_cnt<(i+1)*7*7)) ?  r_en : 0;
    end
    endgenerate
    
    
    always @(posedge clk, negedge rst_n) begin
        if(!rst_n) begin
            Weight_w_cnt<= 0;
        end
        else if(state==FC_LD_WEI) begin
            if(w_en) begin
                if(Weight_w_cnt == 7*7*32*10-1)
                    Weight_w_cnt <= 0;
                else
                    Weight_w_cnt <= Weight_w_cnt + 1;
            end
        end
    end

    always @(posedge clk, negedge rst_n) begin
        if(!rst_n) begin
            Fmap_r_cnt<= 0;
            index_cnt<= 0;
        end
        else if(state==FC_CONV) begin
            if(r_en) begin
                if(Fmap_r_cnt == 7*7*32-1) 
                    Fmap_r_cnt <= 0;
                else begin
                    Fmap_r_cnt <= Fmap_r_cnt + 1;
                    if(((Fmap_r_cnt%(7*7))==0)&&Fmap_r_cnt!=0)
                        index_cnt <= index_cnt + 1;
                end
            end
            else
                index_cnt <= 0;
        end
    end
    always @(posedge clk, negedge rst_n) begin
        if(!rst_n) begin
            r_en_<= 0;
        end
        else
            r_en_ <= r_en;
    end
    
    always @(posedge clk, negedge rst_n) begin
        if(!rst_n) begin
            Fmap_r_en_<= 0;
        end
        else
            Fmap_r_en_ <= Fmap_r_en;
    end
    
    generate
    for(i=0;i<NCA;i=i+1) begin : Weight_In_Buff
        Buffer #(.DW(DW), .DEPTH(1568)) Weight_In_Buff(.clk(clk), .d_in(weight_in), .w_en(Weight_w_en[i]), .r_en(r_en), .addr(Weight_addr[i]), .d_out(Weight_out[i]));
        assign Weight_w_en[i] = ((state == FC_LD_WEI) && (Weight_w_cnt>=(0+i)*7*7*32 && Weight_w_cnt<(i+1)*7*7*32)) ?  w_en : 0;
        assign Weight_addr[i] = Weight_w_en[i] ? Weight_waddr[i] : r_en ? Weight_raddr : 0;
    end
    endgenerate
    
    generate
    for(i=0;i<NIC;i=i+1) begin : Fmap_In_Buff
        Buffer #(.DW(DW), .DEPTH(49)) Fmap_In_Buff(.clk(clk), .d_in(Fmap_data_in[i]), .w_en(Fmap_w_en[i]), .r_en(Fmap_r_en[i]), .addr(fmap_addr[i]), .d_out(Fmap_out[i]));
        assign fmap_addr[i] = Fmap_r_en[i] ? fmap_raddr[i] : Fmap_w_en[i] ? fmap_waddr[i] : 0; 
    end
    endgenerate

    generate 
    for(i=0;i<NCA;i=i+1) begin : Weight_addr_
        always @ (posedge clk or negedge rst_n)
        begin
            if(!rst_n) begin
                Weight_waddr[i]<=0;
                Weight_raddr<=0;
            end
            else begin
                if(Weight_w_en[i]) begin
                    if(Weight_waddr[i] == 1567) begin
                        Weight_waddr[i] <= 0;
                    end
                    else begin
                        Weight_waddr[i]<=Weight_waddr[i]+1;
                    end
                end
                else begin
                    Weight_waddr[i]<=Weight_waddr[i];
                end
                if(r_en) begin
                    if(Weight_raddr==1567)
                        Weight_raddr<=0;
                    else
                        Weight_raddr<=Weight_raddr+1;
                end
                else begin
                    Weight_raddr<=Weight_raddr;
                end
            end
        end
    end
    endgenerate 
    
    generate 
    for(i=0;i<NIC;i=i+1) begin
        always @ (posedge clk or negedge rst_n)
        begin
            if(!rst_n) begin
                fmap_waddr[i]<=0;
                fmap_raddr[i]<=0;
            end
            else begin
                if(Fmap_w_en[i]) begin
                    if(fmap_waddr[i]==48) begin
                        fmap_waddr[i]<=0;
                    end
                    else begin
                        fmap_waddr[i]<=fmap_waddr[i]+1;
                    end
                end    
                else begin
                    fmap_waddr[i]<=fmap_waddr[i];
                end
                if(Fmap_r_en[i]) begin
                    if(fmap_raddr[i]==48) begin
                        fmap_raddr[i]<=0;
                    end
                    else begin
                        fmap_raddr[i]<=fmap_raddr[i]+1;
                    end
                end
            end
        end
    end
    endgenerate 

    assign Weight_out0 = Weight_out[0];
    assign Weight_out1 = Weight_out[1];
    assign Weight_out2 = Weight_out[2];
    assign Weight_out3 = Weight_out[3];
    assign Weight_out4 = Weight_out[4];
    assign Weight_out5 = Weight_out[5];
    assign Weight_out6 = Weight_out[6];
    assign Weight_out7 = Weight_out[7];
    assign Weight_out8 = Weight_out[8];
    assign Weight_out9 = Weight_out[9];
    
    assign Fmap_out0 = Fmap_r_en_ ? Fmap_out[index_cnt] : 0;
endmodule
