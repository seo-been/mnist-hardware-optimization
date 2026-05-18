// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Fri May  2 14:37:10 2025
// Host        : DESKTOP-TGR526G running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_NPU_AXI_SLAVE_S00_0_0_sim_netlist.v
// Design      : design_1_NPU_AXI_SLAVE_S00_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a200tsbg484-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_NPU_AXI_SLAVE_S00
   (S_AXI_WREADY,
    S_AXI_AWREADY,
    S_AXI_ARREADY,
    S_AXI_RDATA,
    axi_rvalid_reg_0,
    S_AXI_BVALID,
    S_AXI_ARESETN,
    S_AXI_ACLK,
    S_AXI_WDATA,
    S_AXI_WVALID,
    S_AXI_AWVALID,
    S_AXI_ARVALID,
    S_AXI_RREADY,
    S_AXI_BREADY);
  output S_AXI_WREADY;
  output S_AXI_AWREADY;
  output S_AXI_ARREADY;
  output [31:0]S_AXI_RDATA;
  output axi_rvalid_reg_0;
  output S_AXI_BVALID;
  input S_AXI_ARESETN;
  input S_AXI_ACLK;
  input [31:0]S_AXI_WDATA;
  input S_AXI_WVALID;
  input S_AXI_AWVALID;
  input S_AXI_ARVALID;
  input S_AXI_RREADY;
  input S_AXI_BREADY;

  wire S_AXI_ACLK;
  wire S_AXI_ARESETN;
  wire S_AXI_ARREADY;
  wire S_AXI_ARVALID;
  wire S_AXI_AWREADY;
  wire S_AXI_AWVALID;
  wire S_AXI_BREADY;
  wire S_AXI_BVALID;
  wire [31:0]S_AXI_RDATA;
  wire S_AXI_RREADY;
  wire [31:0]S_AXI_WDATA;
  wire S_AXI_WREADY;
  wire S_AXI_WVALID;
  wire aw_en_i_1_n_0;
  wire aw_en_reg_n_0;
  wire axi_arready0;
  wire axi_awready0;
  wire axi_bvalid_i_1_n_0;
  wire \axi_rdata[31]_i_1_n_0 ;
  wire axi_rvalid_i_1_n_0;
  wire axi_rvalid_reg_0;
  wire axi_wready0;
  wire \clock_cnt[0]_i_1_n_0 ;
  wire \clock_cnt[0]_i_3_n_0 ;
  wire [31:0]clock_cnt_reg;
  wire \clock_cnt_reg[0]_i_2_n_0 ;
  wire \clock_cnt_reg[0]_i_2_n_1 ;
  wire \clock_cnt_reg[0]_i_2_n_2 ;
  wire \clock_cnt_reg[0]_i_2_n_3 ;
  wire \clock_cnt_reg[0]_i_2_n_4 ;
  wire \clock_cnt_reg[0]_i_2_n_5 ;
  wire \clock_cnt_reg[0]_i_2_n_6 ;
  wire \clock_cnt_reg[0]_i_2_n_7 ;
  wire \clock_cnt_reg[12]_i_1_n_0 ;
  wire \clock_cnt_reg[12]_i_1_n_1 ;
  wire \clock_cnt_reg[12]_i_1_n_2 ;
  wire \clock_cnt_reg[12]_i_1_n_3 ;
  wire \clock_cnt_reg[12]_i_1_n_4 ;
  wire \clock_cnt_reg[12]_i_1_n_5 ;
  wire \clock_cnt_reg[12]_i_1_n_6 ;
  wire \clock_cnt_reg[12]_i_1_n_7 ;
  wire \clock_cnt_reg[16]_i_1_n_0 ;
  wire \clock_cnt_reg[16]_i_1_n_1 ;
  wire \clock_cnt_reg[16]_i_1_n_2 ;
  wire \clock_cnt_reg[16]_i_1_n_3 ;
  wire \clock_cnt_reg[16]_i_1_n_4 ;
  wire \clock_cnt_reg[16]_i_1_n_5 ;
  wire \clock_cnt_reg[16]_i_1_n_6 ;
  wire \clock_cnt_reg[16]_i_1_n_7 ;
  wire \clock_cnt_reg[20]_i_1_n_0 ;
  wire \clock_cnt_reg[20]_i_1_n_1 ;
  wire \clock_cnt_reg[20]_i_1_n_2 ;
  wire \clock_cnt_reg[20]_i_1_n_3 ;
  wire \clock_cnt_reg[20]_i_1_n_4 ;
  wire \clock_cnt_reg[20]_i_1_n_5 ;
  wire \clock_cnt_reg[20]_i_1_n_6 ;
  wire \clock_cnt_reg[20]_i_1_n_7 ;
  wire \clock_cnt_reg[24]_i_1_n_0 ;
  wire \clock_cnt_reg[24]_i_1_n_1 ;
  wire \clock_cnt_reg[24]_i_1_n_2 ;
  wire \clock_cnt_reg[24]_i_1_n_3 ;
  wire \clock_cnt_reg[24]_i_1_n_4 ;
  wire \clock_cnt_reg[24]_i_1_n_5 ;
  wire \clock_cnt_reg[24]_i_1_n_6 ;
  wire \clock_cnt_reg[24]_i_1_n_7 ;
  wire \clock_cnt_reg[28]_i_1_n_1 ;
  wire \clock_cnt_reg[28]_i_1_n_2 ;
  wire \clock_cnt_reg[28]_i_1_n_3 ;
  wire \clock_cnt_reg[28]_i_1_n_4 ;
  wire \clock_cnt_reg[28]_i_1_n_5 ;
  wire \clock_cnt_reg[28]_i_1_n_6 ;
  wire \clock_cnt_reg[28]_i_1_n_7 ;
  wire \clock_cnt_reg[4]_i_1_n_0 ;
  wire \clock_cnt_reg[4]_i_1_n_1 ;
  wire \clock_cnt_reg[4]_i_1_n_2 ;
  wire \clock_cnt_reg[4]_i_1_n_3 ;
  wire \clock_cnt_reg[4]_i_1_n_4 ;
  wire \clock_cnt_reg[4]_i_1_n_5 ;
  wire \clock_cnt_reg[4]_i_1_n_6 ;
  wire \clock_cnt_reg[4]_i_1_n_7 ;
  wire \clock_cnt_reg[8]_i_1_n_0 ;
  wire \clock_cnt_reg[8]_i_1_n_1 ;
  wire \clock_cnt_reg[8]_i_1_n_2 ;
  wire \clock_cnt_reg[8]_i_1_n_3 ;
  wire \clock_cnt_reg[8]_i_1_n_4 ;
  wire \clock_cnt_reg[8]_i_1_n_5 ;
  wire \clock_cnt_reg[8]_i_1_n_6 ;
  wire \clock_cnt_reg[8]_i_1_n_7 ;
  wire p_0_in;
  wire slv_reg;
  wire slv_reg_i_1_n_0;
  wire slv_reg_i_2_n_0;
  wire slv_reg_i_3_n_0;
  wire slv_reg_i_4_n_0;
  wire slv_reg_i_5_n_0;
  wire slv_reg_i_6_n_0;
  wire slv_reg_i_7_n_0;
  wire slv_reg_i_8_n_0;
  wire slv_reg_rden;
  wire timer_reg;
  wire timer_reg_i_1_n_0;
  wire [3:3]\NLW_clock_cnt_reg[28]_i_1_CO_UNCONNECTED ;

  LUT6 #(
    .INIT(64'hF0FFFFFF88888888)) 
    aw_en_i_1
       (.I0(S_AXI_BREADY),
        .I1(S_AXI_BVALID),
        .I2(S_AXI_AWREADY),
        .I3(S_AXI_AWVALID),
        .I4(S_AXI_WVALID),
        .I5(aw_en_reg_n_0),
        .O(aw_en_i_1_n_0));
  FDSE aw_en_reg
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(aw_en_i_1_n_0),
        .Q(aw_en_reg_n_0),
        .S(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT2 #(
    .INIT(4'h2)) 
    axi_arready_i_1
       (.I0(S_AXI_ARVALID),
        .I1(S_AXI_ARREADY),
        .O(axi_arready0));
  FDRE axi_arready_reg
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(axi_arready0),
        .Q(S_AXI_ARREADY),
        .R(p_0_in));
  LUT1 #(
    .INIT(2'h1)) 
    axi_awready_i_1
       (.I0(S_AXI_ARESETN),
        .O(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h4000)) 
    axi_awready_i_2
       (.I0(S_AXI_AWREADY),
        .I1(S_AXI_AWVALID),
        .I2(S_AXI_WVALID),
        .I3(aw_en_reg_n_0),
        .O(axi_awready0));
  FDRE axi_awready_reg
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(axi_awready0),
        .Q(S_AXI_AWREADY),
        .R(p_0_in));
  LUT6 #(
    .INIT(64'h55555555C0000000)) 
    axi_bvalid_i_1
       (.I0(S_AXI_BREADY),
        .I1(S_AXI_WVALID),
        .I2(S_AXI_AWVALID),
        .I3(S_AXI_WREADY),
        .I4(S_AXI_AWREADY),
        .I5(S_AXI_BVALID),
        .O(axi_bvalid_i_1_n_0));
  FDRE axi_bvalid_reg
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(axi_bvalid_i_1_n_0),
        .Q(S_AXI_BVALID),
        .R(p_0_in));
  LUT3 #(
    .INIT(8'h8F)) 
    \axi_rdata[31]_i_1 
       (.I0(axi_rvalid_reg_0),
        .I1(S_AXI_RREADY),
        .I2(S_AXI_ARESETN),
        .O(\axi_rdata[31]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \axi_rdata[31]_i_2 
       (.I0(S_AXI_ARREADY),
        .I1(S_AXI_ARVALID),
        .I2(axi_rvalid_reg_0),
        .O(slv_reg_rden));
  FDRE \axi_rdata_reg[0] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[0]),
        .Q(S_AXI_RDATA[0]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[10] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[10]),
        .Q(S_AXI_RDATA[10]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[11] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[11]),
        .Q(S_AXI_RDATA[11]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[12] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[12]),
        .Q(S_AXI_RDATA[12]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[13] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[13]),
        .Q(S_AXI_RDATA[13]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[14] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[14]),
        .Q(S_AXI_RDATA[14]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[15] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[15]),
        .Q(S_AXI_RDATA[15]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[16] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[16]),
        .Q(S_AXI_RDATA[16]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[17] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[17]),
        .Q(S_AXI_RDATA[17]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[18] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[18]),
        .Q(S_AXI_RDATA[18]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[19] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[19]),
        .Q(S_AXI_RDATA[19]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[1] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[1]),
        .Q(S_AXI_RDATA[1]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[20] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[20]),
        .Q(S_AXI_RDATA[20]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[21] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[21]),
        .Q(S_AXI_RDATA[21]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[22] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[22]),
        .Q(S_AXI_RDATA[22]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[23] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[23]),
        .Q(S_AXI_RDATA[23]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[24] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[24]),
        .Q(S_AXI_RDATA[24]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[25] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[25]),
        .Q(S_AXI_RDATA[25]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[26] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[26]),
        .Q(S_AXI_RDATA[26]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[27] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[27]),
        .Q(S_AXI_RDATA[27]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[28] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[28]),
        .Q(S_AXI_RDATA[28]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[29] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[29]),
        .Q(S_AXI_RDATA[29]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[2] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[2]),
        .Q(S_AXI_RDATA[2]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[30] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[30]),
        .Q(S_AXI_RDATA[30]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[31] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[31]),
        .Q(S_AXI_RDATA[31]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[3] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[3]),
        .Q(S_AXI_RDATA[3]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[4] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[4]),
        .Q(S_AXI_RDATA[4]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[5] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[5]),
        .Q(S_AXI_RDATA[5]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[6] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[6]),
        .Q(S_AXI_RDATA[6]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[7] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[7]),
        .Q(S_AXI_RDATA[7]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[8] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[8]),
        .Q(S_AXI_RDATA[8]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[9] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(clock_cnt_reg[9]),
        .Q(S_AXI_RDATA[9]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h7444)) 
    axi_rvalid_i_1
       (.I0(S_AXI_RREADY),
        .I1(axi_rvalid_reg_0),
        .I2(S_AXI_ARVALID),
        .I3(S_AXI_ARREADY),
        .O(axi_rvalid_i_1_n_0));
  FDRE axi_rvalid_reg
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(axi_rvalid_i_1_n_0),
        .Q(axi_rvalid_reg_0),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h0080)) 
    axi_wready_i_1
       (.I0(aw_en_reg_n_0),
        .I1(S_AXI_WVALID),
        .I2(S_AXI_AWVALID),
        .I3(S_AXI_WREADY),
        .O(axi_wready0));
  FDRE axi_wready_reg
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(axi_wready0),
        .Q(S_AXI_WREADY),
        .R(p_0_in));
  LUT2 #(
    .INIT(4'h7)) 
    \clock_cnt[0]_i_1 
       (.I0(S_AXI_ARESETN),
        .I1(timer_reg),
        .O(\clock_cnt[0]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \clock_cnt[0]_i_3 
       (.I0(clock_cnt_reg[0]),
        .O(\clock_cnt[0]_i_3_n_0 ));
  FDRE \clock_cnt_reg[0] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[0]_i_2_n_7 ),
        .Q(clock_cnt_reg[0]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \clock_cnt_reg[0]_i_2 
       (.CI(1'b0),
        .CO({\clock_cnt_reg[0]_i_2_n_0 ,\clock_cnt_reg[0]_i_2_n_1 ,\clock_cnt_reg[0]_i_2_n_2 ,\clock_cnt_reg[0]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\clock_cnt_reg[0]_i_2_n_4 ,\clock_cnt_reg[0]_i_2_n_5 ,\clock_cnt_reg[0]_i_2_n_6 ,\clock_cnt_reg[0]_i_2_n_7 }),
        .S({clock_cnt_reg[3:1],\clock_cnt[0]_i_3_n_0 }));
  FDRE \clock_cnt_reg[10] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[8]_i_1_n_5 ),
        .Q(clock_cnt_reg[10]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  FDRE \clock_cnt_reg[11] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[8]_i_1_n_4 ),
        .Q(clock_cnt_reg[11]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  FDRE \clock_cnt_reg[12] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[12]_i_1_n_7 ),
        .Q(clock_cnt_reg[12]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \clock_cnt_reg[12]_i_1 
       (.CI(\clock_cnt_reg[8]_i_1_n_0 ),
        .CO({\clock_cnt_reg[12]_i_1_n_0 ,\clock_cnt_reg[12]_i_1_n_1 ,\clock_cnt_reg[12]_i_1_n_2 ,\clock_cnt_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\clock_cnt_reg[12]_i_1_n_4 ,\clock_cnt_reg[12]_i_1_n_5 ,\clock_cnt_reg[12]_i_1_n_6 ,\clock_cnt_reg[12]_i_1_n_7 }),
        .S(clock_cnt_reg[15:12]));
  FDRE \clock_cnt_reg[13] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[12]_i_1_n_6 ),
        .Q(clock_cnt_reg[13]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  FDRE \clock_cnt_reg[14] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[12]_i_1_n_5 ),
        .Q(clock_cnt_reg[14]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  FDRE \clock_cnt_reg[15] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[12]_i_1_n_4 ),
        .Q(clock_cnt_reg[15]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  FDRE \clock_cnt_reg[16] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[16]_i_1_n_7 ),
        .Q(clock_cnt_reg[16]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \clock_cnt_reg[16]_i_1 
       (.CI(\clock_cnt_reg[12]_i_1_n_0 ),
        .CO({\clock_cnt_reg[16]_i_1_n_0 ,\clock_cnt_reg[16]_i_1_n_1 ,\clock_cnt_reg[16]_i_1_n_2 ,\clock_cnt_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\clock_cnt_reg[16]_i_1_n_4 ,\clock_cnt_reg[16]_i_1_n_5 ,\clock_cnt_reg[16]_i_1_n_6 ,\clock_cnt_reg[16]_i_1_n_7 }),
        .S(clock_cnt_reg[19:16]));
  FDRE \clock_cnt_reg[17] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[16]_i_1_n_6 ),
        .Q(clock_cnt_reg[17]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  FDRE \clock_cnt_reg[18] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[16]_i_1_n_5 ),
        .Q(clock_cnt_reg[18]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  FDRE \clock_cnt_reg[19] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[16]_i_1_n_4 ),
        .Q(clock_cnt_reg[19]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  FDRE \clock_cnt_reg[1] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[0]_i_2_n_6 ),
        .Q(clock_cnt_reg[1]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  FDRE \clock_cnt_reg[20] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[20]_i_1_n_7 ),
        .Q(clock_cnt_reg[20]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \clock_cnt_reg[20]_i_1 
       (.CI(\clock_cnt_reg[16]_i_1_n_0 ),
        .CO({\clock_cnt_reg[20]_i_1_n_0 ,\clock_cnt_reg[20]_i_1_n_1 ,\clock_cnt_reg[20]_i_1_n_2 ,\clock_cnt_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\clock_cnt_reg[20]_i_1_n_4 ,\clock_cnt_reg[20]_i_1_n_5 ,\clock_cnt_reg[20]_i_1_n_6 ,\clock_cnt_reg[20]_i_1_n_7 }),
        .S(clock_cnt_reg[23:20]));
  FDRE \clock_cnt_reg[21] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[20]_i_1_n_6 ),
        .Q(clock_cnt_reg[21]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  FDRE \clock_cnt_reg[22] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[20]_i_1_n_5 ),
        .Q(clock_cnt_reg[22]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  FDRE \clock_cnt_reg[23] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[20]_i_1_n_4 ),
        .Q(clock_cnt_reg[23]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  FDRE \clock_cnt_reg[24] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[24]_i_1_n_7 ),
        .Q(clock_cnt_reg[24]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \clock_cnt_reg[24]_i_1 
       (.CI(\clock_cnt_reg[20]_i_1_n_0 ),
        .CO({\clock_cnt_reg[24]_i_1_n_0 ,\clock_cnt_reg[24]_i_1_n_1 ,\clock_cnt_reg[24]_i_1_n_2 ,\clock_cnt_reg[24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\clock_cnt_reg[24]_i_1_n_4 ,\clock_cnt_reg[24]_i_1_n_5 ,\clock_cnt_reg[24]_i_1_n_6 ,\clock_cnt_reg[24]_i_1_n_7 }),
        .S(clock_cnt_reg[27:24]));
  FDRE \clock_cnt_reg[25] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[24]_i_1_n_6 ),
        .Q(clock_cnt_reg[25]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  FDRE \clock_cnt_reg[26] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[24]_i_1_n_5 ),
        .Q(clock_cnt_reg[26]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  FDRE \clock_cnt_reg[27] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[24]_i_1_n_4 ),
        .Q(clock_cnt_reg[27]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  FDRE \clock_cnt_reg[28] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[28]_i_1_n_7 ),
        .Q(clock_cnt_reg[28]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \clock_cnt_reg[28]_i_1 
       (.CI(\clock_cnt_reg[24]_i_1_n_0 ),
        .CO({\NLW_clock_cnt_reg[28]_i_1_CO_UNCONNECTED [3],\clock_cnt_reg[28]_i_1_n_1 ,\clock_cnt_reg[28]_i_1_n_2 ,\clock_cnt_reg[28]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\clock_cnt_reg[28]_i_1_n_4 ,\clock_cnt_reg[28]_i_1_n_5 ,\clock_cnt_reg[28]_i_1_n_6 ,\clock_cnt_reg[28]_i_1_n_7 }),
        .S(clock_cnt_reg[31:28]));
  FDRE \clock_cnt_reg[29] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[28]_i_1_n_6 ),
        .Q(clock_cnt_reg[29]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  FDRE \clock_cnt_reg[2] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[0]_i_2_n_5 ),
        .Q(clock_cnt_reg[2]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  FDRE \clock_cnt_reg[30] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[28]_i_1_n_5 ),
        .Q(clock_cnt_reg[30]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  FDRE \clock_cnt_reg[31] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[28]_i_1_n_4 ),
        .Q(clock_cnt_reg[31]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  FDRE \clock_cnt_reg[3] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[0]_i_2_n_4 ),
        .Q(clock_cnt_reg[3]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  FDRE \clock_cnt_reg[4] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[4]_i_1_n_7 ),
        .Q(clock_cnt_reg[4]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \clock_cnt_reg[4]_i_1 
       (.CI(\clock_cnt_reg[0]_i_2_n_0 ),
        .CO({\clock_cnt_reg[4]_i_1_n_0 ,\clock_cnt_reg[4]_i_1_n_1 ,\clock_cnt_reg[4]_i_1_n_2 ,\clock_cnt_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\clock_cnt_reg[4]_i_1_n_4 ,\clock_cnt_reg[4]_i_1_n_5 ,\clock_cnt_reg[4]_i_1_n_6 ,\clock_cnt_reg[4]_i_1_n_7 }),
        .S(clock_cnt_reg[7:4]));
  FDRE \clock_cnt_reg[5] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[4]_i_1_n_6 ),
        .Q(clock_cnt_reg[5]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  FDRE \clock_cnt_reg[6] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[4]_i_1_n_5 ),
        .Q(clock_cnt_reg[6]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  FDRE \clock_cnt_reg[7] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[4]_i_1_n_4 ),
        .Q(clock_cnt_reg[7]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  FDRE \clock_cnt_reg[8] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[8]_i_1_n_7 ),
        .Q(clock_cnt_reg[8]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \clock_cnt_reg[8]_i_1 
       (.CI(\clock_cnt_reg[4]_i_1_n_0 ),
        .CO({\clock_cnt_reg[8]_i_1_n_0 ,\clock_cnt_reg[8]_i_1_n_1 ,\clock_cnt_reg[8]_i_1_n_2 ,\clock_cnt_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\clock_cnt_reg[8]_i_1_n_4 ,\clock_cnt_reg[8]_i_1_n_5 ,\clock_cnt_reg[8]_i_1_n_6 ,\clock_cnt_reg[8]_i_1_n_7 }),
        .S(clock_cnt_reg[11:8]));
  FDRE \clock_cnt_reg[9] 
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(\clock_cnt_reg[8]_i_1_n_6 ),
        .Q(clock_cnt_reg[9]),
        .R(\clock_cnt[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    slv_reg_i_1
       (.I0(slv_reg_i_2_n_0),
        .I1(slv_reg_i_3_n_0),
        .I2(slv_reg_i_4_n_0),
        .I3(slv_reg_i_5_n_0),
        .I4(slv_reg_i_6_n_0),
        .I5(slv_reg_i_7_n_0),
        .O(slv_reg_i_1_n_0));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    slv_reg_i_2
       (.I0(S_AXI_WDATA[31]),
        .I1(S_AXI_ARESETN),
        .I2(S_AXI_WDATA[29]),
        .I3(S_AXI_WDATA[30]),
        .I4(S_AXI_WREADY),
        .I5(S_AXI_AWREADY),
        .O(slv_reg_i_2_n_0));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    slv_reg_i_3
       (.I0(S_AXI_WDATA[19]),
        .I1(S_AXI_WDATA[20]),
        .I2(S_AXI_WDATA[17]),
        .I3(S_AXI_WDATA[18]),
        .I4(S_AXI_WDATA[22]),
        .I5(S_AXI_WDATA[21]),
        .O(slv_reg_i_3_n_0));
  LUT6 #(
    .INIT(64'h4000000000000000)) 
    slv_reg_i_4
       (.I0(slv_reg_i_8_n_0),
        .I1(S_AXI_WDATA[3]),
        .I2(S_AXI_WDATA[4]),
        .I3(S_AXI_WDATA[0]),
        .I4(S_AXI_WDATA[1]),
        .I5(S_AXI_WDATA[2]),
        .O(slv_reg_i_4_n_0));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    slv_reg_i_5
       (.I0(S_AXI_WDATA[25]),
        .I1(S_AXI_WDATA[26]),
        .I2(S_AXI_WDATA[23]),
        .I3(S_AXI_WDATA[24]),
        .I4(S_AXI_WDATA[28]),
        .I5(S_AXI_WDATA[27]),
        .O(slv_reg_i_5_n_0));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    slv_reg_i_6
       (.I0(S_AXI_WDATA[7]),
        .I1(S_AXI_WDATA[8]),
        .I2(S_AXI_WDATA[5]),
        .I3(S_AXI_WDATA[6]),
        .I4(S_AXI_WDATA[10]),
        .I5(S_AXI_WDATA[9]),
        .O(slv_reg_i_6_n_0));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    slv_reg_i_7
       (.I0(S_AXI_WDATA[13]),
        .I1(S_AXI_WDATA[14]),
        .I2(S_AXI_WDATA[11]),
        .I3(S_AXI_WDATA[12]),
        .I4(S_AXI_WDATA[16]),
        .I5(S_AXI_WDATA[15]),
        .O(slv_reg_i_7_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    slv_reg_i_8
       (.I0(S_AXI_WVALID),
        .I1(S_AXI_AWVALID),
        .O(slv_reg_i_8_n_0));
  FDRE slv_reg_reg
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(slv_reg_i_1_n_0),
        .Q(slv_reg),
        .R(1'b0));
  LUT4 #(
    .INIT(16'hF7F0)) 
    timer_reg_i_1
       (.I0(axi_rvalid_reg_0),
        .I1(S_AXI_RREADY),
        .I2(slv_reg),
        .I3(timer_reg),
        .O(timer_reg_i_1_n_0));
  FDRE timer_reg_reg
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(timer_reg_i_1_n_0),
        .Q(timer_reg),
        .R(p_0_in));
endmodule

(* CHECK_LICENSE_TYPE = "design_1_NPU_AXI_SLAVE_S00_0_0,NPU_AXI_SLAVE_S00,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "NPU_AXI_SLAVE_S00,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (S_AXI_ACLK,
    S_AXI_ARESETN,
    S_AXI_AWADDR,
    S_AXI_AWPROT,
    S_AXI_AWVALID,
    S_AXI_AWREADY,
    S_AXI_WDATA,
    S_AXI_WSTRB,
    S_AXI_WVALID,
    S_AXI_WREADY,
    S_AXI_BRESP,
    S_AXI_BVALID,
    S_AXI_BREADY,
    S_AXI_ARADDR,
    S_AXI_ARPROT,
    S_AXI_ARVALID,
    S_AXI_ARREADY,
    S_AXI_RDATA,
    S_AXI_RRESP,
    S_AXI_RVALID,
    S_AXI_RREADY);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 S_AXI_ACLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXI_ACLK, ASSOCIATED_BUSIF S_AXI, ASSOCIATED_RESET S_AXI_ARESETN, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_1_clk_out1, INSERT_VIP 0" *) input S_AXI_ACLK;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 S_AXI_ARESETN RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXI_ARESETN, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input S_AXI_ARESETN;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWADDR" *) input [10:0]S_AXI_AWADDR;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWPROT" *) input [2:0]S_AXI_AWPROT;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWVALID" *) input S_AXI_AWVALID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWREADY" *) output S_AXI_AWREADY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WDATA" *) input [31:0]S_AXI_WDATA;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WSTRB" *) input [3:0]S_AXI_WSTRB;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WVALID" *) input S_AXI_WVALID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WREADY" *) output S_AXI_WREADY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI BRESP" *) output [1:0]S_AXI_BRESP;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI BVALID" *) output S_AXI_BVALID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI BREADY" *) input S_AXI_BREADY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARADDR" *) input [10:0]S_AXI_ARADDR;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARPROT" *) input [2:0]S_AXI_ARPROT;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARVALID" *) input S_AXI_ARVALID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARREADY" *) output S_AXI_ARREADY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) output [31:0]S_AXI_RDATA;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RRESP" *) output [1:0]S_AXI_RRESP;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RVALID" *) output S_AXI_RVALID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RREADY" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXI, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 50000000, ID_WIDTH 0, ADDR_WIDTH 11, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN /clk_wiz_1_clk_out1, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input S_AXI_RREADY;

  wire \<const0> ;
  wire S_AXI_ACLK;
  wire S_AXI_ARESETN;
  wire S_AXI_ARREADY;
  wire S_AXI_ARVALID;
  wire S_AXI_AWREADY;
  wire S_AXI_AWVALID;
  wire S_AXI_BREADY;
  wire S_AXI_BVALID;
  wire [31:0]S_AXI_RDATA;
  wire S_AXI_RREADY;
  wire S_AXI_RVALID;
  wire [31:0]S_AXI_WDATA;
  wire S_AXI_WREADY;
  wire S_AXI_WVALID;

  assign S_AXI_BRESP[1] = \<const0> ;
  assign S_AXI_BRESP[0] = \<const0> ;
  assign S_AXI_RRESP[1] = \<const0> ;
  assign S_AXI_RRESP[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_NPU_AXI_SLAVE_S00 inst
       (.S_AXI_ACLK(S_AXI_ACLK),
        .S_AXI_ARESETN(S_AXI_ARESETN),
        .S_AXI_ARREADY(S_AXI_ARREADY),
        .S_AXI_ARVALID(S_AXI_ARVALID),
        .S_AXI_AWREADY(S_AXI_AWREADY),
        .S_AXI_AWVALID(S_AXI_AWVALID),
        .S_AXI_BREADY(S_AXI_BREADY),
        .S_AXI_BVALID(S_AXI_BVALID),
        .S_AXI_RDATA(S_AXI_RDATA),
        .S_AXI_RREADY(S_AXI_RREADY),
        .S_AXI_WDATA(S_AXI_WDATA),
        .S_AXI_WREADY(S_AXI_WREADY),
        .S_AXI_WVALID(S_AXI_WVALID),
        .axi_rvalid_reg_0(S_AXI_RVALID));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
