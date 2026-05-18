`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/05/02 15:22:01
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


module tb(

    );
    reg m00_axi_aclk;
    reg m00_axi_aresetn;
    reg [32-1 : 0] s00_axi_awaddr;
    reg  s00_axi_awvalid;
    wire  s00_axi_awready;
    reg [32-1 : 0] s00_axi_wdata;
    reg  s00_axi_wvalid;
    wire  s00_axi_wready;
    wire  s00_axi_bvalid;
    reg  s00_axi_bready;
    reg [32-1 : 0] s00_axi_araddr;
    reg  s00_axi_arvalid;
    wire  s00_axi_arready;
    wire [32-1 : 0] s00_axi_rdata;
    wire  s00_axi_rvalid;
    reg  s00_axi_rready;
    
    always #2 m00_axi_aclk = ~m00_axi_aclk;
    
    initial begin
//        $readmemh("weight0.mem", weight);
//        $readmemh("img0.mem", img);
        m00_axi_aclk <= 0;
        m00_axi_aresetn <= 1;
        s00_axi_awvalid <= 0;
        s00_axi_wvalid <= 0;
        s00_axi_awaddr <= 32'h0000_0000;
        s00_axi_wdata <= 32'h0000_0000;
        s00_axi_bready <= 0;
        s00_axi_araddr <= 32'h0000_0000;
        s00_axi_arvalid <= 0;
        s00_axi_rready <= 0;
        
        #2
        m00_axi_aresetn <= 0;
        
        #4
        m00_axi_aresetn <= 1;
        
        #8
        s00_axi_awvalid <= 1;
        s00_axi_wvalid <= 1;
        s00_axi_awaddr <= 32'hB000_0000;
        s00_axi_wdata <= 32'hFFFF_FFFF;
        
        @ (posedge NPU_AXI_SLAVE_S00.slv_reg_wren)
        #4
        s00_axi_awvalid <= 0;
        s00_axi_wvalid <= 0;
        s00_axi_awaddr <= 32'h0000_0000;
        s00_axi_wdata <= 32'h0000_0000;
        s00_axi_bready <= 1;
        #4
        s00_axi_bready <= 0;
        
        #100
        s00_axi_araddr <= 32'hB000_0000;
        s00_axi_arvalid <= 1;
        s00_axi_rready <= 1;
        
        @ (posedge NPU_AXI_SLAVE_S00.axi_rvalid&&NPU_AXI_SLAVE_S00.S_AXI_RREADY)
        #4
        s00_axi_araddr <= 32'h0000_0000;
        s00_axi_arvalid <= 0;
        s00_axi_rready <= 0;
        
        #20
        $finish;
        
        
        
        
    end
    
        NPU_AXI_SLAVE_S00#(
                  .C_S_AXI_DATA_WIDTH(32),
                  .C_S_AXI_ADDR_WIDTH(32)
                ) 
                NPU_AXI_SLAVE_S00(   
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
                  .S_AXI_RREADY(s00_axi_rready)
                  );
                  
endmodule
