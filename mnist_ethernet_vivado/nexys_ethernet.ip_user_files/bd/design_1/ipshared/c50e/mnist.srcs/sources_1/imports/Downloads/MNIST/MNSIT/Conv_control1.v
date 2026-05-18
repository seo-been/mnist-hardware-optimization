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


module Conv_control1(
    input clk,
    input rst_n,
    input Conv_start,
    output reg active_done,
    output reg Fmap_rd_en,
    output reg [1:0] fifo_wr_en,
    output reg [1:0] fifo_rd_en,
    output reg [4:0] current_in_iter,
    output reg Weight_valid,
    output reg Weight_rd_en,
    output reg Cram_wr_en,
    output reg Cram_rd_en,
    output reg Conv_done
    );
    
    localparam  IDLE    =0,
                K_READ  =1,
                FMAP_READ=2,
                CONV    =3,
                CONV_DONE=4,
                Check_iter=5,
                total_in_iter=16,
                slice_size=14;
                
    reg [2:0] state;            
    reg [9:0] cnt; 
    reg [9:0] conv_cnt;
    reg [9:0] Cram_cnt;
    reg [5:0] read_cnt;
    reg [4:0] current_row;       
    reg [4:0] slice_size_reg;   
    reg [10:0] whole_read_cycle;
    reg Systolic_da_valid;
    reg padding;
    always @(posedge clk or negedge rst_n)
    begin
        if(!rst_n) begin
            slice_size_reg<=0;
            whole_read_cycle<=0;
            Cram_wr_en<=0;
        end
        else begin
            slice_size_reg<=slice_size; //padding
            whole_read_cycle<=(slice_size+2)*(slice_size+2);
            Cram_wr_en<=Systolic_da_valid;
        end
    end
    
    always @ (posedge clk or negedge rst_n)
    begin
        if(!rst_n) begin
            Conv_done<=0;
            cnt<=0;
            current_in_iter<=0;
            state<=IDLE;
            active_done <= 0;
        end
        else begin
            case(state)
                IDLE : begin
                    Conv_done<=0;
                    cnt<=0;
                    current_in_iter<=0;
                    if(Conv_start) begin
                        state <= Check_iter;
                    end
                    else
                        state<=state;                    
                end
                Check_iter:begin
                    Conv_done<=0;
                    cnt<=0;               
                    if(current_in_iter==16)
                        state<=CONV_DONE;
                    else begin
                        state<=K_READ;
                        current_in_iter<=current_in_iter+1;
                    end                                          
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
                    if(cnt==whole_read_cycle+3) begin
                        cnt<=0;
                        state<=Check_iter;
                    end
                    else begin
                        cnt<=cnt+1;
                    end            
                end    
                CONV_DONE: begin
                    Conv_done<=1;
                    cnt<=0;
                    state<=IDLE;
                end
                default: begin
                    Conv_done<=0;
                    cnt<=0;
                    state<=0;
                    current_in_iter<=0;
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
            Systolic_da_valid<=0;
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
                        Systolic_da_valid<=1;
                    else
                        Systolic_da_valid<=0;
                end
                else
                    Systolic_da_valid<=0;  
            end
            else begin
                conv_cnt<=0;
                Systolic_da_valid<=0;
            end
        end
    end
    
    always @ (posedge clk or negedge rst_n)
    begin
        if(!rst_n) begin
            Cram_cnt<=0;
            Cram_rd_en<=0;
        end 
        else begin
            if(state==CONV) begin
                if(cnt>=(slice_size+2)*2+4 && current_in_iter>1) begin
                    if(Cram_cnt==slice_size_reg+1)
                        Cram_cnt<=0;
                    else
                        Cram_cnt<=Cram_cnt+1;
                    if((Cram_cnt>=0 && Cram_cnt<slice_size_reg))
                        Cram_rd_en<=1;
                    else
                        Cram_rd_en<=0;  
                end                    
            end
            else begin
                Cram_rd_en<=0; 
                Cram_cnt<=0;
            end
        end
    end
    

endmodule
