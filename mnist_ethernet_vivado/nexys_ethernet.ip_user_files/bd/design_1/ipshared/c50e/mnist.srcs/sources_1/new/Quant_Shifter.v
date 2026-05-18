`timescale 1ns / 1ps
// 25.03.11 Designed by WooyoungPark
// Master Degree in MSIS Lab

module Qu_Shifter#(
    parameter DW = 1,
    parameter SHIFT = 1
)(
    input wire clk,
    input wire nRst,
    input wire Shift_en,
    input wire signed [DW-1:0] Shift_in,
    output reg valid,
    output reg signed [DW-1:0] Shift_out
    );
    
    wire signed [DW-1:0] result;
    assign result = Shift_in >>> SHIFT;
    
    always @(posedge clk, negedge nRst) begin
        if(!nRst) begin
            valid <= 0;
            Shift_out <= 0;
        end
        else begin
            if(Shift_en) begin
                valid <= 1;
                Shift_out <= result;
            end
            else begin
                valid <= 0;
                Shift_out <= Shift_out;
            end
        end
    end
    
endmodule