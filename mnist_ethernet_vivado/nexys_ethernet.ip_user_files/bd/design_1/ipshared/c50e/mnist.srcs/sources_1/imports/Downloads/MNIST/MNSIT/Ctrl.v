`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/03/05 21:35:08
// Design Name: 
// Module Name: Ctrl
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


module Ctrl#(
    parameter M_AXI_ADDR_WIDTH = 32
    )(
    
    input clk,
    input nRst,
    
    input start_cnn,
    
    input conv0_done,
    input conv1_done,

    input active0_done,
    input active1_done,
    input FC_done,

    output reg conv0_start,
    output reg conv1_start,
    output reg Conv_inbuff,
    output reg Conv_outbuff,
    
    output reg [5:0] state,
    
    output reg FC_flag,

    output wire m_axi_start,
    
    output reg Active0_flag,
    output reg Active1_flag,
    
    input m_axi_rd_done,
    output reg [M_AXI_ADDR_WIDTH-1:0] m_axi_araddress,
    output reg m_axi_rden,
    
    input m_axi_wr_done,
    output reg [M_AXI_ADDR_WIDTH-1:0] m_axi_awaddress,
    output reg m_axi_wren,

    output reg [7:0] write_length,
    output reg [7:0] read_length,
    output reg out_iter,
    
    input Find_max_index_finish,
    output reg MNIST_done,
    output reg [31:0] MNIST_whole_cycle
    );
    
    reg [20:0] write_cnt;
    
    reg [9:0] active_cnt;
    reg [2:0] wait_cnt;

    localparam   IDLE                        = 1;

    localparam   CONV1_LD_WEI_START          = 3;
    localparam   CONV1_LD_WEI                = 4;
    localparam   CONV1_LD_IMG_START          = 5;
    localparam   CONV1_LD_IMG                = 6;
    localparam   CONV1                       = 7;
    localparam   CONV1_RELU_POOL             = 8;

    localparam   CONV2_READY                 = 11;
    localparam   CONV2_LD_WEI_START          = 12;
    localparam   CONV2_LD_WEI                = 15;

    localparam   CONV2                       = 18;
    localparam   CONV2_RELU_POOL             = 19;

    localparam   FC_LD_WEI_START             = 23;
    localparam   FC_LD_WEI                   = 26;

    localparam   FC_CONV                     = 29;

    localparam   FC_WR_DATA                  = 31;

    localparam   OUT_ITER_START              = 33;
    localparam   CONV2_OUT_ITER              = 34;
    localparam   CONV2_OUT_ITER_RELU_POOL    = 35;
    localparam   FC_FIND_MAX_INDEX           = 36;
    localparam   FC_READY                    = 37;
    localparam   MNIST_FINISH                = 38;
    
    reg [6:0] read_burst_num;
    reg [6:0] read_burst_cnt;
    
    
    always @ (*)
    begin
        if(state == CONV1_LD_IMG | state == CONV1_LD_IMG_START)
        begin
            read_burst_num = 4;
        end
        else if(state == CONV2_LD_WEI | state == CONV2_LD_WEI_START)
        begin
            read_burst_num = 24;
        end
        else if(state == FC_LD_WEI | state == FC_LD_WEI_START)
        begin
            read_burst_num = 64;
        end
        else
            read_burst_num = 0;
    end

    assign m_axi_start = m_axi_rden;

    always @ (posedge clk or negedge nRst)
    begin
        if(!nRst)
        begin
            m_axi_rden <= 0;
            m_axi_wren <= 0;
            write_cnt <= 0;
            state <= IDLE;
            Active0_flag <= 0;
            Active1_flag <= 0;
            write_length <= 0;
            read_length <= 0;
            m_axi_araddress <= 0;
            m_axi_awaddress <= 0;
            Conv_inbuff <= 0;
            Conv_outbuff <= 0;
            conv0_start <= 0;
            conv1_start <= 0;   
            out_iter<= 0;
            active_cnt <= 0;
            FC_flag <= 0;
            wait_cnt <= 0;
            MNIST_done <= 0;
            read_burst_cnt <= 0;
        end
        else
        begin
            case (state)
                IDLE: begin
                    if(start_cnn)
                    begin
                        MNIST_done <= 1'b0;
                        state <= CONV1_LD_WEI_START;
                    end
                    else
                    begin
                        state <= IDLE;
                    end
                end
                CONV1_LD_WEI_START: begin
                    m_axi_rden <= 1'd1;
                    state <= CONV1_LD_WEI;
                    m_axi_araddress <= 32'h0000_0000;
                    read_length <= 144;
                    Conv_inbuff <= 1;
                end
                CONV1_LD_WEI:begin
                    if(m_axi_rd_done)
                    begin
                        m_axi_rden <= 0;
                        state <= CONV1_LD_IMG_START;
                    end
                    else
                    begin
                        state <= CONV1_LD_WEI;
                    end
                end
                CONV1_LD_IMG_START: begin
                    if(read_burst_cnt == read_burst_num)
                    begin
                        m_axi_rden <= 1'd0;
                        state <= CONV1;
                        Conv_inbuff <= 0;
                        conv0_start <= 1;
                        read_burst_cnt <= 0;
                    end
                    else if(read_burst_cnt == 0 )
                    begin
                        m_axi_rden <= 1'd1;
                        state <= CONV1_LD_IMG;
                        read_length <= 196;
                        Conv_inbuff <= 1;
                        m_axi_araddress <= 32'h0001_3F40;
                        read_burst_cnt <= read_burst_cnt + 1;
                    end
                    else if(read_burst_cnt < read_burst_num && (read_burst_cnt != 0))
                    begin
                        m_axi_rden <= 1'd1;
                        state <= CONV1_LD_IMG;
                        read_length <= 196;
                        Conv_inbuff <= 1;
                        m_axi_araddress <= m_axi_araddress + 32'h0000_0310;
                        read_burst_cnt <= read_burst_cnt + 1;
                    end
                end
                CONV1_LD_IMG:begin
                    if(m_axi_rd_done)
                    begin
                        m_axi_rden <= 0;
                        state <= CONV1_LD_IMG_START;
                    end
                    else 
                    begin
                        state <= CONV1_LD_IMG;
                    end
                end
                CONV1: begin
                    conv0_start <= 0;
                    if(conv0_done)
                    begin
                        state <= CONV1_RELU_POOL;
                        Active0_flag <= 1;
                    end
                    else
                    begin
                        state <= CONV1;
                    end
                end
                CONV1_RELU_POOL: begin
                    Active0_flag <= 0;
                    if(active0_done)
                    begin
                        state <= CONV2_LD_WEI_START;
                    end
                    else
                    begin
                        state <= CONV1_RELU_POOL;
                    end
                end
                CONV2_LD_WEI_START: begin
                    if(read_burst_cnt == read_burst_num)
                    begin
                        m_axi_rden <= 1'd0;
                        state <= CONV2;
                        Conv_inbuff <= 0;
                        conv1_start <= 1;
                        read_burst_cnt <= 0;
                    end
                    else if(read_burst_cnt == 0 )
                    begin
                        m_axi_rden <= 1'd1;
                        state <= CONV2_LD_WEI;
                        read_length <= 192;
                        Conv_inbuff <= 1;
                        m_axi_araddress <= 32'h0000_0240;
                        read_burst_cnt <= read_burst_cnt + 1;
                    end
                    else if(read_burst_cnt < read_burst_num && (read_burst_cnt != 0))
                    begin
                        m_axi_rden <= 1'd1;
                        state <= CONV2_LD_WEI;
                        read_length <= 192;
                        Conv_inbuff <= 1;
                        m_axi_araddress <= m_axi_araddress + 32'h0000_0300;
                        read_burst_cnt <= read_burst_cnt + 1;
                    end
                end
                CONV2_LD_WEI:begin
                    if(m_axi_rd_done)
                    begin
                        m_axi_rden <= 0;
                        state <= CONV2_LD_WEI_START;
//                        Conv_inbuff <= 0;
//                        conv1_start <= 1;
                    end
                    else 
                    begin
                        state <= CONV2_LD_WEI;
                    end
                end
                CONV2: begin
                    conv1_start <= 0;
                    if(conv1_done)
                    begin
                        state <= CONV2_RELU_POOL;
                        Active1_flag <= 1;
                    end
                    else
                    begin
                        state <= CONV2;
                    end
                end
                CONV2_RELU_POOL: begin
                    active_cnt <= active_cnt + 1;
                    if(active_cnt == 195)
                    begin
                        state <= OUT_ITER_START;
                        Active1_flag <= 0;
                        active_cnt <= 0;
                    end
                    else
                    begin
                        state <= CONV2_RELU_POOL;
                    end
                end 
                OUT_ITER_START: begin
                    wait_cnt <= wait_cnt + 1;
                    if(wait_cnt == 4)
                    begin
                        out_iter <= 1;
                        state <= CONV2_OUT_ITER;
                        conv1_start <= 1;
                        wait_cnt <= 0;
                    end
                    else
                        state <= OUT_ITER_START;
                end
                CONV2_OUT_ITER: begin
                conv1_start <= 0;
                if(conv1_done)
                    begin
                        state <= CONV2_OUT_ITER_RELU_POOL;
                        Active1_flag <= 1;
                        
                    end
                    else
                    begin
                        state <= CONV2_OUT_ITER;
                    end
                end
                CONV2_OUT_ITER_RELU_POOL: begin
                active_cnt <= active_cnt + 1;
                    if(active_cnt == 195)
                    begin
                        state <= FC_READY;
                        Active1_flag <= 0;
                        active_cnt <= 0;
                    end
                    else
                    begin
                        state <= CONV2_OUT_ITER_RELU_POOL;
                    end
                end
                FC_READY: begin
                    wait_cnt <= wait_cnt + 1;
                    if(wait_cnt == 4)
                    begin
                        state <= FC_LD_WEI_START;
                        out_iter <= 0;
                    end
                    else
                        state <= FC_READY;
                end
                FC_LD_WEI_START: begin
                    if(read_burst_cnt == read_burst_num)
                    begin
                        m_axi_rden <= 1'd0;
                        state <= FC_CONV;
                        Conv_inbuff <= 0;
                        FC_flag <= 1;
                        read_burst_cnt <= 0;
                    end
                    else if(read_burst_cnt == 0 )
                    begin
                        m_axi_rden <= 1'd1;
                        state <= FC_LD_WEI;
                        read_length <= 245;
                        Conv_inbuff <= 1;
                        m_axi_araddress <= 32'h0000_4A40;
                        read_burst_cnt <= read_burst_cnt + 1;
                    end
                    else if(read_burst_cnt < read_burst_num && (read_burst_cnt != 0))
                    begin
                        m_axi_rden <= 1'd1;
                        state <= FC_LD_WEI;
                        read_length <= 245;
                        Conv_inbuff <= 1;
                        m_axi_araddress <= m_axi_araddress + 32'h0000_03D4;
                        read_burst_cnt <= read_burst_cnt + 1;
                    end
                end
                FC_LD_WEI:begin
                    if(m_axi_rd_done)
                    begin
                        m_axi_rden <= 0;
                        state <= FC_LD_WEI_START;
                    end
                    else 
                    begin
                        state <= FC_LD_WEI;
                    end
                end
                FC_CONV: begin
                    FC_flag <= 0;
                    if(FC_done)
                    begin
                        state <= FC_FIND_MAX_INDEX;
                    end
                    else
                    begin
                        state <= FC_CONV;
                    end
                end
                FC_FIND_MAX_INDEX: begin
                    if(Find_max_index_finish)
                    begin
                        state <= FC_WR_DATA;
                        Conv_outbuff <= 1;
                        m_axi_awaddress <= 32'h00F0_0000;
                        write_length <= 2;
                        m_axi_wren <= 1;
                    end
                    else
                        state <= FC_FIND_MAX_INDEX;
                end
                FC_WR_DATA: begin
                    if(m_axi_wr_done)
                    begin
                        state <= MNIST_FINISH;
                        m_axi_wren <= 0;
                        Conv_outbuff <= 0;
                        MNIST_done <= 0;
                    end
                    else begin
                        MNIST_done <= 1;
                        state <= FC_WR_DATA;
                    end
                end
                MNIST_FINISH: begin
                    state <= IDLE;
                end     
            endcase
        end
    end
    
//    always @ (posedge clk or negedge nRst)
//    begin
//        if(!nRst)
//        begin
//            MNIST_whole_cycle <= 0;
//        end
//        else
//        begin
//            if(state != IDLE && !MNIST_done)
//            begin
//                MNIST_whole_cycle <= MNIST_whole_cycle + 1;
//            end
//            else if(MNIST_done)
//            begin
//                MNIST_whole_cycle <= MNIST_whole_cycle;
//            end
//            else
//            begin
//                MNIST_whole_cycle <= MNIST_whole_cycle;
//            end
//        end
//    end
    
    always @ (posedge clk or negedge nRst)
    begin
        if(!nRst)
        begin
            MNIST_whole_cycle <= 0;
        end
        else
        begin
            if(state == IDLE)
            begin
                MNIST_whole_cycle <= 0;
            end
            else
            begin
                MNIST_whole_cycle <= MNIST_whole_cycle + 1;
            end
        end
end                   
    
endmodule
