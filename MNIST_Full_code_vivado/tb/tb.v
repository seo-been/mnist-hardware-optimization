`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/03/05 16:01:54
// Design Name: 
// Module Name: tb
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


module tb#(
    parameter C_M00_AXI_DATA_WIDTH = 32,
    parameter C_S00_AXI_ID_WIDTH = 1,
    parameter C_S00_AXI_DATA_WIDTH = 32,
    parameter C_S00_AXI_ADDR_WIDTH = 32,
    parameter C_M00_AXI_ADDR_WIDTH = 13
    
    
    )(
    
    );
    
    localparam NPU_S00_AXI_DATA_WIDTH = C_M00_AXI_DATA_WIDTH;
    localparam NPU_S00_AXI_ADDR_WIDTH = C_M00_AXI_ADDR_WIDTH;
    
    localparam NPU_M00_TARGET_SLAVE_BASE_ADDR = 32'h00000000;
    localparam NPU_M00_AXI_BURST_LEN = 128;
    localparam NPU_M00_AXI_ID_WIDTH = C_S00_AXI_ID_WIDTH;
    localparam NPU_M00_AXI_ADDR_WIDTH = C_S00_AXI_ADDR_WIDTH;
    localparam NPU_M00_AXI_DATA_WIDTH = C_S00_AXI_DATA_WIDTH;
    
    
    reg clk;
    reg nRst;
    
    ///////////////AXI SLAVE PORT////////////
    wire  s00_axi_aclk;
    wire  s00_axi_aresetn;
    wire [C_S00_AXI_ID_WIDTH-1 : 0] s00_axi_awid;
    wire [C_S00_AXI_ADDR_WIDTH-1 : 0] s00_axi_awaddr;
    wire [7 : 0] s00_axi_awlen;
    wire [2 : 0] s00_axi_awsize;
    wire [1 : 0] s00_axi_awburst;
    wire  s00_axi_awlock;
    wire [3 : 0] s00_axi_awcache;
    wire [2 : 0] s00_axi_awprot;
    wire [3 : 0] s00_axi_awqos;
    wire [3 : 0] s00_axi_awregion;
    wire  s00_axi_awvalid;
    wire  s00_axi_awready;
    wire [C_S00_AXI_DATA_WIDTH-1 : 0] s00_axi_wdata;
    wire [(C_S00_AXI_DATA_WIDTH/8)-1 : 0] s00_axi_wstrb;
    wire  s00_axi_wlast;
//    wire [C_S00_AXI_WUSER_WIDTH-1 : 0] s00_axi_wuser;
    wire  s00_axi_wvalid;
    wire  s00_axi_wready;
    wire [C_S00_AXI_ID_WIDTH-1 : 0] s00_axi_bid;
    wire [1 : 0] s00_axi_bresp;
//    wire [C_S00_AXI_BUSER_WIDTH-1 : 0] s00_axi_buser;
    wire  s00_axi_bvalid;
    wire  s00_axi_bready;
    wire [C_S00_AXI_ID_WIDTH-1 : 0] s00_axi_arid;
    wire [C_S00_AXI_ADDR_WIDTH-1 : 0] s00_axi_araddr;
    wire [7 : 0] s00_axi_arlen;
    wire [2 : 0] s00_axi_arsize;
    wire [1 : 0] s00_axi_arburst;
    wire  s00_axi_arlock;
    wire [3 : 0] s00_axi_arcache;
    wire [2 : 0] s00_axi_arprot;
    wire [3 : 0] s00_axi_arqos;
    wire [3 : 0] s00_axi_arregion;
//    wire [C_S00_AXI_ARUSER_WIDTH-1 : 0] s00_axi_aruser;
    wire  s00_axi_arvalid;
    wire  s00_axi_arready;
    wire [C_S00_AXI_ID_WIDTH-1 : 0] s00_axi_rid;
    wire [C_S00_AXI_DATA_WIDTH-1 : 0] s00_axi_rdata;
    wire [1 : 0] s00_axi_rresp;
    wire  s00_axi_rlast;
//    wire [C_S00_AXI_RUSER_WIDTH-1 : 0] s00_axi_ruser;
    wire  s00_axi_rvalid;
    wire  s00_axi_rready;
    
     ///////////////AXI MASTER PORT////////////
    reg  m00_axi_init_axi_txn_w;
    reg  m00_axi_init_axi_txn_r;
    wire  m00_axi_writes_done;
    wire  m00_axi_reads_done;

    wire  m00_axi_aclk;
    wire  m00_axi_aresetn;
    wire [C_S00_AXI_ID_WIDTH-1 : 0] m00_axi_awid;
    wire [C_S00_AXI_DATA_WIDTH-1 : 0] m00_axi_awaddr;
    wire [7 : 0] m00_axi_awlen;
    wire [2 : 0] m00_axi_awsize;
    wire [1 : 0] m00_axi_awburst;
    wire  m00_axi_awlock;
    wire [3 : 0] m00_axi_awcache;
    wire [2 : 0] m00_axi_awprot;
    wire [3 : 0] m00_axi_awqos;
//		wire [C_M00_AXI_AWUSER_WIDTH-1 : 0] m00_axi_awuser;
    wire  m00_axi_awvalid;
    wire  m00_axi_awready;
    wire [C_M00_AXI_DATA_WIDTH-1 : 0] m00_axi_wdata;
    wire [C_M00_AXI_DATA_WIDTH/8-1 : 0] m00_axi_wstrb;
    wire  m00_axi_wlast;
//		wire [C_M00_AXI_WUSER_WIDTH-1 : 0] m00_axi_wuser;
    wire  m00_axi_wvalid;
    wire  m00_axi_wready;
    wire [C_S00_AXI_ID_WIDTH-1 : 0] m00_axi_bid;
    wire [1 : 0] m00_axi_bresp;
//		wire [C_M00_AXI_BUSER_WIDTH-1 : 0] m00_axi_buser;
    wire  m00_axi_bvalid;
    wire  m00_axi_bready;
    wire [C_S00_AXI_ID_WIDTH-1 : 0] m00_axi_arid;
    wire [C_S00_AXI_ADDR_WIDTH-1 : 0] m00_axi_araddr;
    wire [7 : 0] m00_axi_arlen;
    wire [2 : 0] m00_axi_arsize;
    wire [1 : 0] m00_axi_arburst;
    wire  m00_axi_arlock;
    wire [3 : 0] m00_axi_arcache;
    wire [2 : 0] m00_axi_arprot;
    wire [3 : 0] m00_axi_arqos;
//		wire [C_M00_AXI_ARUSER_WIDTH-1 : 0] m00_axi_aruser;
    wire  m00_axi_arvalid;
    wire  m00_axi_arready;
    wire [C_S00_AXI_ID_WIDTH-1 : 0] m00_axi_rid;
    wire [C_S00_AXI_DATA_WIDTH-1 : 0] m00_axi_rdata;
    wire [1 : 0] m00_axi_rresp;
    wire  m00_axi_rlast;
//		wire [C_M00_AXI_RUSER_WIDTH-1 : 0] m00_axi_ruser;
    wire  m00_axi_rvalid;
    wire  m00_axi_rready;
    
    MNIST_TOP #(
        .DW(8),
        .conv0_out_ch(16),
        .C_S00_AXI_DATA_WIDTH(NPU_S00_AXI_DATA_WIDTH),
        .C_S00_AXI_ADDR_WIDTH(NPU_S00_AXI_ADDR_WIDTH),
        .C_M00_TARGET_SLAVE_BASE_ADDR(NPU_M00_TARGET_SLAVE_BASE_ADDR),
        .C_M00_AXI_BURST_LEN(NPU_M00_AXI_BURST_LEN),
        .C_M00_AXI_ID_WIDTH(NPU_M00_AXI_ID_WIDTH),
        .C_M00_AXI_ADDR_WIDTH(NPU_M00_AXI_ADDR_WIDTH),
        .C_M00_AXI_DATA_WIDTH(NPU_M00_AXI_DATA_WIDTH)
    
                )
                MNIST_TOP
                (
                // Ports for Master_M00 AXI (It is connected with DRAM channel0 in FPGA)        
                .m00_axi_aclk(s00_axi_aclk),
                .m00_axi_aresetn(s00_axi_aresetn),
                .m00_axi_awid(s00_axi_awid),
                .m00_axi_awaddr(s00_axi_awaddr),
                .m00_axi_awlen(s00_axi_awlen),
                .m00_axi_awsize(s00_axi_awsize),
                .m00_axi_awburst(s00_axi_awburst),
                .m00_axi_awlock(s00_axi_awlock),
                .m00_axi_awcache(s00_axi_awcache),
                .m00_axi_awprot(s00_axi_awprot),
                .m00_axi_awqos(s00_axi_awqos),
        //        .m00_axi_awuser(s00_axi_awuser),
                .m00_axi_awvalid(s00_axi_awvalid),
                .m00_axi_awready(s00_axi_awready),
                .m00_axi_wdata(s00_axi_wdata),
                .m00_axi_wstrb(s00_axi_wstrb),
                .m00_axi_wlast(s00_axi_wlast),
        //        .m00_axi_wuser(s00_axi_wuser),
                .m00_axi_wvalid(s00_axi_wvalid),
                .m00_axi_wready(s00_axi_wready),
                .m00_axi_bid(s00_axi_bid),
                .m00_axi_bresp(s00_axi_bresp),
        //        .m00_axi_buser(s00_axi_buser),
                .m00_axi_bvalid(s00_axi_bvalid),
                .m00_axi_bready(s00_axi_bready),
                .m00_axi_arid(s00_axi_arid),
                .m00_axi_araddr(s00_axi_araddr),
                .m00_axi_arlen(s00_axi_arlen),
                .m00_axi_arsize(s00_axi_arsize),
                .m00_axi_arburst(s00_axi_arburst),
                .m00_axi_arlock(s00_axi_arlock),
                .m00_axi_arcache(s00_axi_arcache),
                .m00_axi_arprot(s00_axi_arprot),
                .m00_axi_arqos(s00_axi_arqos),
        //        .m00_axi_aruser(s00_axi_aruser),
                .m00_axi_arvalid(s00_axi_arvalid),
                .m00_axi_arready(s00_axi_arready),
                .m00_axi_rid(s00_axi_rid),
                .m00_axi_rdata(s00_axi_rdata),
                .m00_axi_rresp(s00_axi_rresp),
                .m00_axi_rlast(s00_axi_rlast),
        //        .m00_axi_ruser(s00_axi_ruser),
                .m00_axi_rvalid(s00_axi_rvalid),
                .m00_axi_rready(s00_axi_rready),
                
                
                .s00_axi_awaddr(m00_axi_awaddr),
                .s00_axi_awprot(m00_axi_awprot),
                .s00_axi_awvalid(m00_axi_awvalid),
                .s00_axi_awready(m00_axi_awready),
                .s00_axi_wdata(m00_axi_wdata),
                .s00_axi_wstrb(m00_axi_wstrb),
                .s00_axi_wvalid(m00_axi_wvalid),
                .s00_axi_wready(m00_axi_wready),
                .s00_axi_bresp(m00_axi_bresp),
                .s00_axi_bvalid(m00_axi_bvalid),
                .s00_axi_bready(m00_axi_bready),
                .s00_axi_araddr(m00_axi_araddr),
                .s00_axi_arprot(m00_axi_arprot),
                .s00_axi_arvalid(m00_axi_arvalid),
                .s00_axi_arready(m00_axi_arready),
                .s00_axi_rdata(m00_axi_rdata),
                .s00_axi_rresp(m00_axi_rresp),
                .s00_axi_rvalid(m00_axi_rvalid),
                .s00_axi_rready(m00_axi_rready)
                );
    
//    AXI_MASTER_M00 AXI_MASTER_M00(
    
//    );
    
    AXI_SLAVE_S00 #(
		.C_S_AXI_ID_WIDTH(C_S00_AXI_ID_WIDTH),
		.C_S_AXI_DATA_WIDTH(C_S00_AXI_DATA_WIDTH),
		.C_S_AXI_ADDR_WIDTH(C_S00_AXI_ADDR_WIDTH)
                )
                AXI_SLAVE_S00
                (
                .S_AXI_ACLK(s00_axi_aclk),
                .S_AXI_ARESETN(s00_axi_aresetn),
                .S_AXI_AWID(s00_axi_awid),
                .S_AXI_AWADDR(s00_axi_awaddr),
                .S_AXI_AWLEN(s00_axi_awlen),
                .S_AXI_AWSIZE(s00_axi_awsize),
                .S_AXI_AWBURST(s00_axi_awburst),
                .S_AXI_AWLOCK(s00_axi_awlock),
                .S_AXI_AWCACHE(s00_axi_awcache),
                .S_AXI_AWPROT(s00_axi_awprot),
                .S_AXI_AWQOS(s00_axi_awqos),
                .S_AXI_AWREGION(s00_axi_awregion),
        //		.S_AXI_AWUSER(s00_axi_awuser),
                .S_AXI_AWVALID(s00_axi_awvalid),
                .S_AXI_AWREADY(s00_axi_awready),
                .S_AXI_WDATA(s00_axi_wdata),
                .S_AXI_WSTRB(s00_axi_wstrb),
                .S_AXI_WLAST(s00_axi_wlast),
        //		.S_AXI_WUSER(s00_axi_wuser),
                .S_AXI_WVALID(s00_axi_wvalid),
                .S_AXI_WREADY(s00_axi_wready),
                .S_AXI_BID(s00_axi_bid),
                .S_AXI_BRESP(s00_axi_bresp),
        //		.S_AXI_BUSER(s00_axi_buser),
                .S_AXI_BVALID(s00_axi_bvalid),
                .S_AXI_BREADY(s00_axi_bready),
                .S_AXI_ARID(s00_axi_arid),
                .S_AXI_ARADDR(s00_axi_araddr),
                .S_AXI_ARLEN(s00_axi_arlen),
                .S_AXI_ARSIZE(s00_axi_arsize),
                .S_AXI_ARBURST(s00_axi_arburst),
                .S_AXI_ARLOCK(s00_axi_arlock),
                .S_AXI_ARCACHE(s00_axi_arcache),
                .S_AXI_ARPROT(s00_axi_arprot),
                .S_AXI_ARQOS(s00_axi_arqos),
                .S_AXI_ARREGION(s00_axi_arregion),
        //		.S_AXI_ARUSER(s00_axi_aruser),
                .S_AXI_ARVALID(s00_axi_arvalid),
                .S_AXI_ARREADY(s00_axi_arready),
                .S_AXI_RID(s00_axi_rid),
                .S_AXI_RDATA(s00_axi_rdata),
                .S_AXI_RRESP(s00_axi_rresp),
                .S_AXI_RLAST(s00_axi_rlast),
        //		.S_AXI_RUSER(s00_axi_ruser),
                .S_AXI_RVALID(s00_axi_rvalid),
                .S_AXI_RREADY(s00_axi_rready),
                .image_cnt(image_cnt)
 
                );
   
    // Instantiation of Axi Bus Interface M00_AXI
	AXI_MASTER_M00 # ( 
		.C_M_AXI_ID_WIDTH(C_S00_AXI_ID_WIDTH),
		.C_M_AXI_ADDR_WIDTH(C_S00_AXI_DATA_WIDTH),
		.C_M_AXI_DATA_WIDTH(C_S00_AXI_ADDR_WIDTH)
//		.C_M_AXI_AWUSER_WIDTH(C_M00_AXI_AWUSER_WIDTH),
//		.C_M_AXI_ARUSER_WIDTH(C_M00_AXI_ARUSER_WIDTH),
//		.C_M_AXI_WUSER_WIDTH(C_M00_AXI_WUSER_WIDTH),
//		.C_M_AXI_RUSER_WIDTH(C_M00_AXI_RUSER_WIDTH),
//		.C_M_AXI_BUSER_WIDTH(C_M00_AXI_BUSER_WIDTH)
	) M00_inst (
		.INIT_AXI_TXN_W(m00_axi_init_axi_txn_w),
		.INIT_AXI_TXN_R(m00_axi_init_axi_txn_r),
		.writes_done(m00_axi_writes_done),
		.reads_done(m00_axi_reads_done),

		.M_AXI_ACLK(s00_axi_aclk),
		.M_AXI_ARESETN(s00_axi_aresetn),
		.M_AXI_AWID(m00_axi_awid),
		.M_AXI_AWADDR(m00_axi_awaddr),
		.M_AXI_AWLEN(m00_axi_awlen),
		.M_AXI_AWSIZE(m00_axi_awsize),
		.M_AXI_AWBURST(m00_axi_awburst),
		.M_AXI_AWLOCK(m00_axi_awlock),
		.M_AXI_AWCACHE(m00_axi_awcache),
		.M_AXI_AWPROT(m00_axi_awprot),
		.M_AXI_AWQOS(m00_axi_awqos),
//		.M_AXI_AWUSER(m00_axi_awuser),
		.M_AXI_AWVALID(m00_axi_awvalid),
		.M_AXI_AWREADY(m00_axi_awready),
		.M_AXI_WDATA(m00_axi_wdata),
		.M_AXI_WSTRB(m00_axi_wstrb),
		.M_AXI_WLAST(m00_axi_wlast),
//		.M_AXI_WUSER(m00_axi_wuser),
		.M_AXI_WVALID(m00_axi_wvalid),
		.M_AXI_WREADY(m00_axi_wready),
		.M_AXI_BID(m00_axi_bid),
		.M_AXI_BRESP(m00_axi_bresp),
//		.M_AXI_BUSER(m00_axi_buser),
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
//		.M_AXI_ARUSER(m00_axi_aruser),
		.M_AXI_ARVALID(m00_axi_arvalid),
		.M_AXI_ARREADY(m00_axi_arready),
		.M_AXI_RID(m00_axi_rid),
		.M_AXI_RDATA(m00_axi_rdata),
		.M_AXI_RRESP(m00_axi_rresp),
		.M_AXI_RLAST(m00_axi_rlast),
//		.M_AXI_RUSER(m00_axi_ruser),
		.M_AXI_RVALID(m00_axi_rvalid),
		.M_AXI_RREADY(m00_axi_rready)
	);
	
    always #2 clk = ~clk;
    
    initial begin
//        $readmemh("weight0.mem", weight);
//        $readmemh("img0.mem", img);
        clk = 0;
        nRst = 1;
        m00_axi_init_axi_txn_w = 0;
        
        #2
        nRst = 0;
        
        #4
        nRst = 1;
        
        #2
        m00_axi_init_axi_txn_w = 1;
        
        #4
        m00_axi_init_axi_txn_w = 0;
        
        @ (posedge &m00_axi_rdata)
        #100
        m00_axi_init_axi_txn_w = 1;
        
        #4
        m00_axi_init_axi_txn_w = 0;
        
        @ (posedge &m00_axi_rdata)
        #80
        
        $finish;
        
        
        
        
    end
    
    reg [9:0] cnt;
    reg image_cnt;
    always @ (posedge clk, negedge nRst) begin
        if(!nRst) begin
            m00_axi_init_axi_txn_r <= 0;
            cnt <= 0;
            image_cnt <= 0;
        end
        else begin
            if(cnt == 800) begin
                m00_axi_init_axi_txn_r <= 1;
                cnt <= 0;
            end
            else begin
                m00_axi_init_axi_txn_r <= 0;
                cnt <= cnt + 1;
            end
            if(&m00_axi_rdata)
                image_cnt <= 1;
            else
                image_cnt <= image_cnt;
        end
    end
    
    assign s00_axi_aclk = clk;
    assign s00_axi_aresetn = nRst;


endmodule
