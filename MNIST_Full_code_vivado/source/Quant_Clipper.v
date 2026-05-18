`timescale 1ns / 1ps
// 25.03.11 Designed by WooyoungPark
// Master Degree in MSIS Lab

module Qu_Clipper#(
    parameter DW = 1,
              ODW = 1
)(
    input wire clk,
    input wire nRst,
    input wire Clip_en,
    input wire signed [DW-1:0] Clip_in,
    output reg valid,
    output reg signed [ODW-1:0] Clip_out
    );
    
    wire signed [ODW-1:0] result;
    assign result = Clip_in[DW-1]==0 ? (Clip_in[DW-2:ODW-1]=={(DW-ODW){1'b0}} ? Clip_in[ODW-1:0] : 8'h7F) : (Clip_in[DW-2:ODW-1]=={(DW-ODW){1'b1}} ? Clip_in[ODW-1:0] : 8'h80);
    
    always @(posedge clk, negedge nRst) begin
        if(!nRst) begin
            valid <= 0;
            Clip_out <= 0;
        end
        else begin
            if(Clip_en) begin
                valid <= 1;
                Clip_out <= result;
            end
            else begin
                valid <= 0;
                Clip_out <= Clip_out;
            end
        end
    end
endmodule