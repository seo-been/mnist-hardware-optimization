`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/03/05 14:39:03
// Design Name: 
// Module Name: Pooling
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


module Pooling#(
    parameter DW = 16
    )(
    
    input clk,
    input nRst,
    
    input Pool_en,
    
    input signed [DW-1:0] Pool_in,
//    input [DW-1:0] Pool_in,
    
    output reg valid,
    output signed [DW-1:0] Pool_out
//    output [DW-1:0] Pool_out
    );
    
//    wire sign_val;
//    wire [DW-2:0] int_val;
    
//    reg sign_max;
//    reg [DW-2:0] int_max;
    
    reg [1:0] pool_cnt;
    
//    assign {sign_val, int_val} = Pool_in;
//    wire [DW-1:0] pool_val;
    reg signed [DW-1:0] pool_max;  
    

    always @(posedge clk or negedge nRst)
    begin
        if(!nRst)
        begin
            pool_cnt <= 0;
            valid <= 0;
        end
        else
        begin
            if(Pool_en)
            begin
                if(pool_cnt == 3)
                begin
                    valid <= 1;
                end
                else
                begin
                    valid <= 0;
                end
                pool_cnt <= pool_cnt + 1;
            end
            else
            begin
                valid <= 0;
                pool_cnt <= 0;
            end
        end
    end
    
    /*
    always @(posedge clk or negedge nRst)
    begin
        if(!nRst)
        begin
            sign_max <= 0;
            int_max <= 0;
        end
        else
        begin
            if(Pool_en)
            begin
                if(pool_cnt == 0)
                begin
                    sign_max <= sign_val;
                    int_max <= int_val;
                end
                else
                begin
                    if(sign_max==1'b0 && sign_val==1'b1)
                    begin
                        sign_max <= sign_max;
                        int_max <= int_max;
                    end
                    else if(sign_max==1'b1 && sign_val==1'b0)
                    begin
                        sign_max <= sign_val;
                        int_max <= int_val;
                    end
                    else
                    begin    
                        if(sign_max == 1'b0)
                        begin
                            if(int_max > int_val)
                            begin
                                sign_max <= sign_max;
                                int_max <= int_max;
                            end
                            else if(int_max < int_val)
                            begin
                                sign_max <= sign_val;
                                int_max <= int_val;
                            end
                        end
                        else 
                        begin
                            if(int_max < int_val)
                            begin
                                sign_max <= sign_max;
                                int_max <= int_max;
                            end
                            else if(int_max > int_val)
                            begin
                                sign_max <= sign_val;
                                int_max <= int_val;
                            end
                        end
                    end
                end
            end
            else
            begin
                sign_max <= sign_max;
                int_max <= int_max;
            end
        end
    end
    */    
//    assign Pool_out = (valid) ? {sign_max, int_max} : 16'b0;
    always @(posedge clk or negedge nRst)
    begin
        if(!nRst)
        begin
            pool_max <= 0;
        end
        else
        begin 
            if(Pool_en)
            begin
                if(pool_cnt == 0)
                begin
                    pool_max <= Pool_in;
                end
                else
                begin
                    if(pool_max < Pool_in)
                    begin
                        pool_max <= Pool_in;
                    end
                    else if(pool_max > Pool_in)
                    begin
                        pool_max <= pool_max;
                    end
                    else
                    begin
                        pool_max <= pool_max;
                    end
                end
            end
            else
            begin
                pool_max <= pool_max;
            end
        end
    end

    assign Pool_out = (valid) ? pool_max : 16'b0;
                
endmodule
