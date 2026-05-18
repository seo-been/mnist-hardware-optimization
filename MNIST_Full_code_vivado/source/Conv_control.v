`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/03/05 21:10:37
// Design Name: 
// Module Name: Conv_control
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


module Conv_control(
    input clk,
    input rst_n,
    input Conv_start,
    input Active_flag,
    output reg active_done,
    output reg Fmap_rd_en,
    output reg [1:0] fifo_wr_en,
    output reg [1:0] fifo_rd_en,
    output reg Weight_valid,
    output reg Weight_rd_en,
    output reg Cram_rd_en,
    output reg Conv_out_valid,
    output reg Conv_done
    );
    
    localparam  IDLE    =0,
                K_READ  =1,
                FMAP_READ=2,
                CONV    =3,
                CONV_DONE=4,
                Active=5,
                slice_size=28;
                
    reg [2:0] state;            
    reg [9:0] cnt; 
    reg [9:0] conv_cnt;
    reg [5:0] read_cnt;
    reg [4:0] current_row;       
    reg [4:0] slice_size_reg;   
    reg [10:0] whole_read_cycle;
    reg padding;
    always @(posedge clk or negedge rst_n)
    begin
        if(!rst_n) begin
            slice_size_reg<=0;
            whole_read_cycle<=0;
        end
        else begin
            slice_size_reg<=slice_size; //padding
            whole_read_cycle<=(slice_size+2)*(slice_size+2);
        end
    end
    
    always @ (posedge clk or negedge rst_n)
    begin
        if(!rst_n) begin
            Conv_done<=0;
            cnt<=0;
            state<=IDLE;
            active_done <= 0;
        end
        else begin
            case(state)
                IDLE : begin
                    Conv_done<=0;
                    cnt<=0;
                    if(Conv_start) begin
                        state <= K_READ;
                    end
                    else if(Active_flag) begin
                        state <= Active;
                    end
                    else
                        state<=state;                    
                end
                K_READ: begin
                    if(cnt==8) begin
                        cnt<=0;
                        state<=CONV;
                    end
                    else begin
                        cnt<=cnt+1;
                    end
                end 
                CONV: begin
                    if(cnt==whole_read_cycle+4) begin
                        cnt<=0;
                        state<=CONV_DONE;
                    end
                    else begin
                        cnt<=cnt+1;
                    end               
                end
                CONV_DONE: begin
                    Conv_done<=1;
                    cnt<=0;
                    state<=Active;
                end
                Active: begin
                    Conv_done<=0;
                    if(cnt==783+3) begin
                        active_done <= 1;
                        cnt<=0;
                        state<=IDLE;
                    end
                    else begin
                        cnt<=cnt+1;
                    end
                end  
                default: begin
                    Conv_done<=0;
                    cnt<=0;
                    state<=0;
                end
            endcase
        end
    end            
    
    always @ (posedge clk or negedge rst_n)
    begin
        if(!rst_n) begin
            Weight_rd_en<=0;
            Weight_valid<=0;
        end
        else begin
            Weight_valid<=Weight_rd_en;
            if(state==K_READ) begin
                Weight_rd_en<=1;
            end
            else
                Weight_rd_en<=0;
        end
    end
   
    
    always @ (posedge clk or negedge rst_n)
    begin
        if(!rst_n) begin
            current_row<=0;
            read_cnt<=0;
        end
        else begin
            if(Fmap_rd_en||padding) begin
                if(read_cnt==slice_size_reg+1) begin
                    read_cnt<=0;
                    if(current_row==slice_size_reg+1) begin
                        current_row<=0;
                    end
                    else begin
                        current_row<=current_row+1;
                    end
                end
                else
                    read_cnt<=read_cnt+1;
            end
        end
    end
    
    always @ (*)
    begin
        if(state==CONV && cnt>=0 && cnt<whole_read_cycle)begin
            if(current_row==0||current_row==slice_size_reg+1||read_cnt==0||read_cnt==slice_size_reg+1) begin //padding
                padding=1;
                Fmap_rd_en=0;
            end
            else begin
                padding=0;
                Fmap_rd_en=1;
            end
            if(cnt>=0 && cnt<whole_read_cycle) begin
                if(current_row==0) begin
                    fifo_rd_en=0;
                end
                else if(current_row==1) begin
                    fifo_rd_en=1;
                end
                else begin
                    fifo_rd_en=3;
                end
            end
            else
                fifo_rd_en=0;
        end
        else begin
            padding=0;
            Fmap_rd_en=0;
            fifo_rd_en=0;
        end
    end
    
    always @ (posedge clk or negedge rst_n)
    begin
        if(!rst_n) begin
            fifo_wr_en<=0;
        end
        else begin
            if(state==CONV) begin
                if(cnt>=0 && cnt<whole_read_cycle) begin
                    if(current_row==0) begin
                        fifo_wr_en[0]<=Fmap_rd_en||padding;
                        fifo_wr_en[1]<=0;
                    end
                    else if(current_row==1) begin
                        fifo_wr_en[0]<=Fmap_rd_en||padding;
                        fifo_wr_en[1]<=fifo_rd_en[0];
                    end
                    else if(current_row==slice_size_reg+1) begin
                        fifo_wr_en[0]<=0;
                        fifo_wr_en[1]<=0;
                    end
                    else begin
                        fifo_wr_en[0]<=1;
                        fifo_wr_en[1]<=1;
                    end
                end
                else begin
                    fifo_wr_en<=0;
                end
            end
            else begin
                fifo_wr_en<=0;
            end
        end
    end
    
    always @ (posedge clk or negedge rst_n)
    begin
        if(!rst_n) begin
            Conv_out_valid<=0;
            conv_cnt<=0;
        end
        else begin
            if(state==CONV)begin
                if(cnt>=(slice_size+2)*2+5) begin
                    if(conv_cnt==slice_size_reg+1)
                        conv_cnt<=0;
                    else
                        conv_cnt<=conv_cnt+1;
                    if(conv_cnt>=0 && conv_cnt<slice_size_reg)
                        Conv_out_valid<=1;
                    else
                        Conv_out_valid<=0;
                end
                else
                    Conv_out_valid<=0;  
            end
            else begin
                conv_cnt<=0;
                Conv_out_valid<=0;
            end
        end
    end
    
    always @ (posedge clk or negedge rst_n)begin
        if(!rst_n)
            Cram_rd_en<=0;
        else begin
            if(state==Active)
                Cram_rd_en<=1;
            else
                Cram_rd_en<=0;            
        end        
    end
    
endmodule