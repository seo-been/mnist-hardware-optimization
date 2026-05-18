`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/03/08 20:43:21
// Design Name: 
// Module Name: MNIST_TOP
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


module MNIST_TOP#(
    parameter DW = 8,
    parameter ODW = 16,
    parameter conv0_out_ch = 16,
    parameter IBAW = 11,
    // Parameters of Axi Master Bus Interface M00_AXI
    parameter integer C_M00_TARGET_SLAVE_BASE_ADDR = 32'h00000000,
    parameter integer C_M00_AXI_BURST_LEN          = 256,
    parameter integer C_M00_AXI_ID_WIDTH         = 1,
    parameter integer C_M00_AXI_ADDR_WIDTH       = 32,
    parameter integer C_M00_AXI_DATA_WIDTH       = 32
    )(
    input m00_axi_aclk,
    input m00_axi_aresetn,
    output wire [C_M00_AXI_ID_WIDTH-1 : 0] m00_axi_awid,
    output wire [C_M00_AXI_ADDR_WIDTH-1 : 0] m00_axi_awaddr,
    output wire [7 : 0] m00_axi_awlen,
    output wire [2 : 0] m00_axi_awsize,
    output wire [1 : 0] m00_axi_awburst,
    output wire  m00_axi_awlock,
    output wire [3 : 0] m00_axi_awcache,
    output wire [2 : 0] m00_axi_awprot,
    output wire [3 : 0] m00_axi_awqos,
    
    output wire  m00_axi_awvalid,
    input wire  m00_axi_awready,
    output wire [C_M00_AXI_DATA_WIDTH-1 : 0] m00_axi_wdata,
    output wire [C_M00_AXI_DATA_WIDTH/8-1 : 0] m00_axi_wstrb,
    output wire  m00_axi_wlast,
//    output wire [C_M00_AXI_USER_WIDTH-1 : 0] m00_axi_wuser,
    output wire  m00_axi_wvalid,
    input wire  m00_axi_wready,
    input wire [C_M00_AXI_ID_WIDTH-1 : 0] m00_axi_bid,
    input wire [1 : 0] m00_axi_bresp,
//    input wire [C_M00_AXI_USER_WIDTH-1 : 0] m00_axi_buser,
    input wire  m00_axi_bvalid,
    output wire  m00_axi_bready,
    output wire [C_M00_AXI_ID_WIDTH-1 : 0] m00_axi_arid,
    output wire [C_M00_AXI_ADDR_WIDTH-1 : 0] m00_axi_araddr,
    output wire [7 : 0] m00_axi_arlen,
    output wire [2 : 0] m00_axi_arsize,
    output wire [1 : 0] m00_axi_arburst,
    output wire  m00_axi_arlock,
    output wire [3 : 0] m00_axi_arcache,
    output wire [2 : 0] m00_axi_arprot,
    output wire [3 : 0] m00_axi_arqos,
//    output wire [C_M00_AXI_USER_WIDTH-1 : 0] m00_axi_aruser,
    output wire  m00_axi_arvalid,
    input wire  m00_axi_arready,
    input wire [C_M00_AXI_ID_WIDTH-1 : 0] m00_axi_rid,
    input wire [C_M00_AXI_DATA_WIDTH-1 : 0] m00_axi_rdata,
    input wire [1 : 0] m00_axi_rresp,
    input wire  m00_axi_rlast,
//    input wire [C_M00_AXI_USER_WIDTH-1 : 0] m00_axi_ruser,
    input wire  m00_axi_rvalid,
    output wire  m00_axi_rready,
    
    //////////////////////////////////////////////////////////////////////
    input s00_axi_aclk,
    input s00_axi_aresetn,
    input  wire [C_M00_AXI_ADDR_WIDTH-1 : 0] s00_axi_awaddr,
    input  wire [2 : 0] s00_axi_awprot,
    input  wire  s00_axi_awvalid,
    output wire  s00_axi_awready,
    input  wire [C_M00_AXI_DATA_WIDTH-1 : 0] s00_axi_wdata,
    input  wire [(C_M00_AXI_DATA_WIDTH/8)-1 : 0] s00_axi_wstrb,
    input  wire  s00_axi_wvalid,
    output wire  s00_axi_wready,
    output wire [1 : 0] s00_axi_bresp,
    output wire  s00_axi_bvalid,
    input  wire  s00_axi_bready,
    input  wire [C_M00_AXI_ADDR_WIDTH-1 : 0] s00_axi_araddr,
    input  wire [2 : 0] s00_axi_arprot,
    input  wire  s00_axi_arvalid,
    output wire  s00_axi_arready,
    output wire [C_M00_AXI_DATA_WIDTH-1 : 0] s00_axi_rdata,
    output wire [1 : 0] s00_axi_rresp,
    output wire  s00_axi_rvalid,
    input  wire  s00_axi_rready
    //////////////////////////////////////////////////////////////////

    );
    
    genvar i, j;
    
    localparam   CONV1_LD_WEI                = 4;
    localparam   CONV2_LD_WEI                = 15;
    localparam   FC_LD_WEI                   = 26;
    localparam   CONV1_LD_IMG                = 6;

    wire CIB_w_en_00;
    wire COB_r_en_00;
    
    wire conv0_done;
    wire conv1_done;
    
    wire [5:0] state;
    
    wire start;
    wire mnist_start;
    reg mnist_start_reg;
    
    wire conv0_start;
    wire conv1_start;
    wire m_axi_start;
    
    wire [DW*16-1:0] Weight0_da;
    wire [DW*16-1:0] Weight1_da;
    wire [DW-1:0] Pix0_da_in;
    wire [DW-1:0] Pix1_da_in;
    wire Weight0_rd_en;
    wire Weight1_rd_en;
    wire Fmap0_rd_en;
    wire Fmap1_rd_en;

    wire Conv_inbuff;
    wire Conv_outbuff;
    
    wire Active0_flag;
    wire Active1_flag;
    wire active0_done;
    wire active1_done;
    
    wire post_enable;
    
    ////////AXI SIGNAL////////////////
    wire m_axi_wren;
    wire m_axi_rden;
    
    wire [C_M00_AXI_ADDR_WIDTH-1:0] m_axi_araddress;
    wire [C_M00_AXI_ADDR_WIDTH-1:0] m_axi_awaddress;
    
    wire [7:0] write_length;
    wire [7:0] read_length;
    
    wire m_axi_wr_done;
    wire m_axi_rd_done;
    
    wire [ODW*16-1:0] Cram_da_out_bundle;
    
    wire [ODW*16-1:0] Conv_da_out;
    
    wire [4:0] current_in_iter;
    
    wire [15:0] Clip0_valid;
    wire [15:0] Clip1_valid;
    
    wire [DW*16-1:0] Layer0_Clip_out;
    wire [DW*16-1:0] Layer1_Clip_out;
    
    wire Conv_da_valid;
    
    wire out_iter;
    
    wire FC_flag;
    wire FC_done;
    
    wire result_valid;
    wire [3:0] Max_index;
    wire [31:0] Max_index_;
    
    wire [31:0] MNIST_whole_cycle;
    
    wire MNIST_done;
    
    reg wdata_sel;
    
    wire [DW-1:0] input_data;
    
    reg m00_axi_rhandshake_;
    reg [C_M00_AXI_DATA_WIDTH-1 : 0] m00_axi_rdata_;
    wire  [C_M00_AXI_DATA_WIDTH-1 : 0] s00_done_data;
    always @(posedge m00_axi_aclk, negedge m00_axi_aresetn) begin
        if(!m00_axi_aresetn) begin
            m00_axi_rhandshake_ <= 0;
            m00_axi_rdata_ <= 0;
        end
        else begin
            m00_axi_rhandshake_ <= m00_axi_rvalid && m00_axi_rready;
            m00_axi_rdata_ <= m00_axi_rdata;
        end
    end
        
    assign input_data = (((state == CONV1_LD_WEI) | (state == CONV2_LD_WEI) | (state == FC_LD_WEI)) 
                        | (state == CONV1_LD_IMG)) ? m00_axi_rdata_[DW-1:0] : 8'b0;
    
    //////////////////////////////////
    
    always @(posedge m00_axi_aclk or negedge m00_axi_aresetn)
    begin
        if(!m00_axi_aresetn)
        begin
            mnist_start_reg <= 0;
        end
        else begin
            mnist_start_reg <= mnist_start;
        end
    end
    
    assign start = (!mnist_start_reg) && mnist_start;
    assign s00_done_data = (MNIST_done && m_axi_wr_done) ? 32'hFFFF_FFFF : 32'h0000_0000;
    
    Ctrl Ctrl (.clk(m00_axi_aclk), .nRst(m00_axi_aresetn), .start_cnn(start), .conv0_done(conv0_done), .conv1_done(conv1_done), .conv0_start(conv0_start), .conv1_start(conv1_start), .state(state), .m_axi_rd_done(m_axi_rd_done), .m_axi_wr_done(m_axi_wr_done),
                .m_axi_start(m_axi_start), .m_axi_araddress(m_axi_araddress), .m_axi_rden(m_axi_rden), .m_axi_awaddress(m_axi_awaddress), .m_axi_wren(m_axi_wren), .Conv_inbuff(Conv_inbuff), .out_iter(out_iter), .FC_flag(FC_flag), .FC_done(FC_done),
                .Conv_outbuff(Conv_outbuff), .write_length(write_length), .Active0_flag(Active0_flag), .Active1_flag(Active1_flag), .active0_done(active0_done), .active1_done(active1_done), .read_length(read_length), .Find_max_index_finish(result_valid),
                .MNIST_done(MNIST_done), .MNIST_whole_cycle(MNIST_whole_cycle));
    
    Conv0_InBuff Conv0_InBuff(.clk(m00_axi_aclk), .nRst(m00_axi_aresetn), .Conv_done(conv0_done), .data_in(input_data), .SOC_wr_en(CIB_w_en_00), .state(state), .Weight_rd_en(Weight0_rd_en), .Fmap_rd_en(Fmap0_rd_en),
                                .Pix_da_in(Pix0_da_in), .Weight_da(Weight0_da));
    
    Conv0_Layer Conv0_Layer(.clk(m00_axi_aclk), .rst_n(m00_axi_aresetn),.state(state), .Conv_start(conv0_start), .Weight_da(Weight0_da), .Pix_da_in(Pix0_da_in), .Cram_da_out_bundle(Cram_da_out_bundle), .post_enable(post_enable),
                            .Weight_rd_en(Weight0_rd_en), .Fmap_rd_en(Fmap0_rd_en), .Conv_done(conv0_done), .Active_flag(Active0_flag), .active_done(active0_done));
    
    Post_Conv0_Top Post_Conv0_Top(.clk(m00_axi_aclk), .nRst(m00_axi_aresetn), .data_in(Cram_da_out_bundle), .post_enable(post_enable), .Layer0_Clip_out(Layer0_Clip_out), .Clip_valid(Clip0_valid));
    
    Conv1_InBuff Conv1_InBuff(.clk(m00_axi_aclk), .nRst(m00_axi_aresetn), .Conv_done(conv1_done), .clip_data_in(Layer0_Clip_out), .data_in(input_data), .SOC_wr_en(CIB_w_en_00), .state(state), .Weight_rd_en(Weight1_rd_en), .Fmap_rd_en(Fmap1_rd_en),
                                .Pix_da_in(Pix1_da_in), .Weight_da(Weight1_da), .current_in_iter(current_in_iter), .Clip_valid(Clip0_valid), .Out_iter(out_iter));
    
    Conv_Layer1 Conv_Layer1(.clk(m00_axi_aclk), .rst_n(m00_axi_aresetn), .current_in_iter(current_in_iter), .Fmap_data_in(Pix1_da_in), .Active_flag(Active1_flag), .Weight_da_in(Weight1_da), .Conv_start(conv1_start),
                            .Conv_da_out(Conv_da_out), .Conv_done(conv1_done), .Conv_da_valid(Conv_da_valid), .Fmap_rd_en(Fmap1_rd_en), .Weight_rd_en(Weight1_rd_en), .active_done(active1_done));
    
    
    Post_Conv1_Top Post_Conv1_Top(.clk(m00_axi_aclk), .nRst(m00_axi_aresetn), .data_in(Conv_da_out), .enable(Conv_da_valid), .Layer1_Clip_out(Layer1_Clip_out), .Clip_valid(Clip1_valid));
    
    FULLY_CONNECTED_TOP #(.DW(DW), .IBAW(IBAW), .OBAW(IBAW)) FULLY_CONNECTED_TOP(.clk(m00_axi_aclk), .rst_n(m00_axi_aresetn), .clip_data_in(Layer1_Clip_out), .data_in(input_data), .INbuff_w_en(CIB_w_en_00), .Clip_valid(Clip1_valid), .SOC_r_en(COB_r_en_00),
                                                                                 .out_iter(out_iter), .FC_flag(FC_flag), .state(state), .FC_done(FC_done), .Max_index_reg(Max_index), .result_valid(result_valid));
    assign Max_index_ = {28'h0000000, Max_index};                                                                                                                                                                                                                     
    assign m00_axi_wdata = wdata_sel ? MNIST_whole_cycle : Max_index_;
     
    always @(posedge m00_axi_aclk, negedge m00_axi_aresetn) begin
        if(!m00_axi_aresetn) begin
            wdata_sel <= 0;
        end
        else begin
            if(m00_axi_wready && m00_axi_wvalid)
                wdata_sel <= wdata_sel + 1'b1;
            else if(m_axi_wr_done)
                wdata_sel <= 1'b0;
            else 
                wdata_sel <= wdata_sel;
        end
    end
        
    assign CIB_w_en_00 = (Conv_inbuff == 1 && m00_axi_rhandshake_) ? 1'b1 : 1'b0; 
    assign COB_r_en_00 = (Conv_outbuff == 1 && m00_axi_wvalid) ? 1'b1 : 1'b0;
        
   
    MNIST_AXI_MASTER_M00 # (
                   .C_M_TARGET_SLAVE_BASE_ADDR(C_M00_TARGET_SLAVE_BASE_ADDR),
                   .C_M_AXI_BURST_LEN(C_M00_AXI_BURST_LEN),
                   .C_M_AXI_ID_WIDTH(C_M00_AXI_ID_WIDTH),
                   .C_M_AXI_ADDR_WIDTH(C_M00_AXI_ADDR_WIDTH),
                   .C_M_AXI_DATA_WIDTH(C_M00_AXI_DATA_WIDTH)
                  ) 
                  MNIST_AXI_MASTER_M00(
                    //user port
                    .INIT_AXI_TXN_W(m_axi_wren),
                    .INIT_AXI_TXN_R(m_axi_rden),
                    .axi_awaddr(m_axi_awaddress),
                    .axi_araddr(m_axi_araddress),
                    .write_length(write_length),
                    .read_length(read_length),
                    .write_done(m_axi_wr_done),
                    .read_done(m_axi_rd_done),
//                    .axi_pre_wvalid(m00_axi_pre_wvalid),
//                    .axi_new_start_address(axi_new_start_address),
                     //user port end
                    .M_AXI_ACLK(m00_axi_aclk),
                    .M_AXI_ARESETN(m00_axi_aresetn),
                    .M_AXI_AWID(m00_axi_awid),
                    .M_AXI_AWADDR(m00_axi_awaddr),
                    .M_AXI_AWLEN(m00_axi_awlen),
                    .M_AXI_AWSIZE(m00_axi_awsize),
                    .M_AXI_AWBURST(m00_axi_awburst),
                    .M_AXI_AWLOCK(m00_axi_awlock),
                    .M_AXI_AWCACHE(m00_axi_awcache),
                    .M_AXI_AWPROT(m00_axi_awprot),
                    .M_AXI_AWQOS(m00_axi_awqos),
    //        		.M_AXI_AWUSER(m00_axi_awuser),
                    .M_AXI_AWVALID(m00_axi_awvalid),
                    .M_AXI_AWREADY(m00_axi_awready),
    //                .M_AXI_WDATA(m00_axi_wdata),
                    .M_AXI_WSTRB(m00_axi_wstrb),
                    .M_AXI_WLAST(m00_axi_wlast),
    //        		.M_AXI_WUSER(m00_axi_wuser),
                    .M_AXI_WVALID(m00_axi_wvalid),
                    .M_AXI_WREADY(m00_axi_wready),
                    .M_AXI_BID(m00_axi_bid),
                    .M_AXI_BRESP(m00_axi_bresp),
    //        		.M_AXI_BUSER(m00_axi_buser),
                    .M_AXI_BVALID(m00_axi_bvalid),
                    .M_AXI_BREADY(m00_axi_bready),
                    .M_AXI_ARID(m00_axi_arid),
                    .M_AXI_ARADDR(m00_axi_araddr),
                    .M_AXI_ARLEN(m00_axi_arlen),
                    .M_AXI_ARSIZE(m00_axi_arsize),
                    .M_AXI_ARBURST(m00_axi_arburst),
                    .M_AXI_ARLOCK(m00_axi_arlock),
                    .M_AXI_ARCACHE(m00_axi_arcache),
                    .M_AXI_ARPROT(m00_axi_arprot),
                    .M_AXI_ARQOS(m00_axi_arqos),
    //        		.M_AXI_ARUSER(m00_axi_aruser),
                    .M_AXI_ARVALID(m00_axi_arvalid),
                    .M_AXI_ARREADY(m00_axi_arready),
                    .M_AXI_RID(m00_axi_rid),
    //                .M_AXI_RDATA(m00_axi_rdata),
                    .M_AXI_RRESP(m00_axi_rresp),
                    .M_AXI_RLAST(m00_axi_rlast),
    //        		.M_AXI_RUSER(m00_axi_ruser),
                    .M_AXI_RVALID(m00_axi_rvalid),
                    .M_AXI_RREADY(m00_axi_rready) 
                  );
    NPU_AXI_SLAVE_S00#(
                  .C_S_AXI_DATA_WIDTH(C_M00_AXI_DATA_WIDTH),
                  .C_S_AXI_ADDR_WIDTH(C_M00_AXI_ADDR_WIDTH)
                ) 
                MYAXI_v1_0_S00_AXI_inst(   
                  .S_AXI_ACLK(m00_axi_aclk),
                  .S_AXI_ARESETN(m00_axi_aresetn),
                  .S_AXI_AWADDR(s00_axi_awaddr),
                  .S_AXI_AWPROT(s00_axi_awprot),
                  .S_AXI_AWVALID(s00_axi_awvalid),
                  .S_AXI_AWREADY(s00_axi_awready),
                  .S_AXI_WDATA(s00_axi_wdata),
                  .S_AXI_WSTRB(s00_axi_wstrb),
                  .S_AXI_WVALID(s00_axi_wvalid),
                  .S_AXI_WREADY(s00_axi_wready),
                  .S_AXI_BRESP(s00_axi_bresp),
                  .S_AXI_BVALID(s00_axi_bvalid),
                  .S_AXI_BREADY(s00_axi_bready),
                  .S_AXI_ARADDR(s00_axi_araddr),
                  .S_AXI_ARPROT(s00_axi_arprot),
                  .S_AXI_ARVALID(s00_axi_arvalid),
                  .S_AXI_ARREADY(s00_axi_arready),
                  .S_AXI_RDATA(s00_axi_rdata),
                  .S_AXI_RRESP(s00_axi_rresp),
                  .S_AXI_RVALID(s00_axi_rvalid),
                  .S_AXI_RREADY(s00_axi_rready), 
                  .MNIST_start(mnist_start),
                  .MNIST_done(s00_done_data),
                  .result_valid(result_valid),
                  .MNIST_whole_cycle(MNIST_whole_cycle),
                  .Max_index(Max_index_)
                  );
    
endmodule