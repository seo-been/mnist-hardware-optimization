`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/03/13 16:26:04
// Design Name: 
// Module Name: FC_Controller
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


module FC_Controller(
    input clk,
    input rst_n,
    input FC_flag,
    output reg INbuff_r_en,
    output reg FC_flag_reg,
    output reg FC_done,
    output reg d_en,
    output reg Qu_en,
    output reg Qu_en_
    );
    
    localparam IDLE = 0,
               COMPUTE = 1,
               QUANT = 2,
               COMPARE = 3;
    
    reg [3:0] state;
    reg [10:0] cnt;

    always @ (posedge clk, negedge rst_n) begin
        if(!rst_n) begin
            state <= 0;
            FC_flag_reg <= 0;
            INbuff_r_en <= 0;
            FC_done <= 0; 
            cnt <= 0;
            d_en <= 0;
            Qu_en <= 0;
            Qu_en_ <= 0;
        end
        else begin
            case (state)
                IDLE : begin
                    if(FC_flag) begin
                        INbuff_r_en <= 1;
                        cnt <= 0;
                        state <= COMPUTE;
                    end
                    else begin
                        FC_flag_reg <= 0;
                        INbuff_r_en <= 0;
                        FC_done <= 0;
                        cnt <= 0;
                        state <= state;
                    end
                end
                COMPUTE : begin
                    if(cnt == 7*7*32-1) begin
                        INbuff_r_en <= 0;
                        cnt <= cnt + 1;
                    end
                    if(cnt == 7*7*32) begin
                        FC_flag_reg <= 0;
                        FC_done <= 1;
                        cnt <= 0;
                        state <= QUANT;
                    end
                    else begin
                        FC_flag_reg <= 1;
                        cnt <= cnt + 1;
                        state <= state;
                    end
                end
                QUANT: begin
                    FC_done <= 0;
                    if(Qu_en) begin
                        Qu_en <= 0;
                        Qu_en_ <= 1;
                        state <= COMPARE;
                    end
                    else begin
                        Qu_en <= 1;
                        state <= state;
                    end
                end
                COMPARE : begin
                    Qu_en_ <= 0;
                    if(d_en) begin
                        d_en <= 0;
                        state <= IDLE;
                    end
                    else begin
                        d_en <= 1;
                        state <= state;
                    end
                end
            endcase
        end
    end
endmodule
