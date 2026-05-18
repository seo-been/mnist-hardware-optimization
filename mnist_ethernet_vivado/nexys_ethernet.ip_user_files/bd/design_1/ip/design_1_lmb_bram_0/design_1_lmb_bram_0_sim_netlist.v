// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (lin64) Build 3671981 Fri Oct 14 04:59:54 MDT 2022
// Date        : Wed Mar  5 15:29:51 2025
// Host        : msis-System-Product-Name running 64-bit Ubuntu 20.04.6 LTS
// Command     : write_verilog -force -mode funcsim -rename_top design_1_lmb_bram_0 -prefix
//               design_1_lmb_bram_0_ design_1_lmb_bram_0_sim_netlist.v
// Design      : design_1_lmb_bram_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a200tsbg484-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_lmb_bram_0,blk_mem_gen_v8_4_5,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_5,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module design_1_lmb_bram_0
   (clka,
    rsta,
    ena,
    wea,
    addra,
    dina,
    douta,
    clkb,
    rstb,
    enb,
    web,
    addrb,
    dinb,
    doutb,
    rsta_busy,
    rstb_busy);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE BRAM_CTRL, READ_WRITE_MODE READ_WRITE, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA RST" *) input rsta;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA EN" *) input ena;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [3:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [31:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [31:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [31:0]douta;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTB, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE BRAM_CTRL, READ_WRITE_MODE READ_WRITE, READ_LATENCY 1" *) input clkb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB RST" *) input rstb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB EN" *) input enb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB WE" *) input [3:0]web;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB ADDR" *) input [31:0]addrb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DIN" *) input [31:0]dinb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DOUT" *) output [31:0]doutb;
  output rsta_busy;
  output rstb_busy;

  wire [31:0]addra;
  wire [31:0]addrb;
  wire clka;
  wire clkb;
  wire [31:0]dina;
  wire [31:0]dinb;
  wire [31:0]douta;
  wire [31:0]doutb;
  wire ena;
  wire enb;
  wire rsta;
  wire rsta_busy;
  wire rstb;
  wire rstb_busy;
  wire [3:0]wea;
  wire [3:0]web;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_sbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire [31:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [31:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [31:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "32" *) 
  (* C_ADDRB_WIDTH = "32" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "8" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "0" *) 
  (* C_COUNT_36K_BRAM = "2" *) 
  (* C_CTRL_ECC_ALGO = "NONE" *) 
  (* C_DEFAULT_DATA = "0" *) 
  (* C_DISABLE_WARN_BHV_COLL = "0" *) 
  (* C_DISABLE_WARN_BHV_RANGE = "0" *) 
  (* C_ELABORATION_DIR = "./" *) 
  (* C_ENABLE_32BIT_ADDRESS = "1" *) 
  (* C_EN_DEEPSLEEP_PIN = "0" *) 
  (* C_EN_ECC_PIPE = "0" *) 
  (* C_EN_RDADDRA_CHG = "0" *) 
  (* C_EN_RDADDRB_CHG = "0" *) 
  (* C_EN_SAFETY_CKT = "1" *) 
  (* C_EN_SHUTDOWN_PIN = "0" *) 
  (* C_EN_SLEEP_PIN = "0" *) 
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     10.7492 mW" *) 
  (* C_FAMILY = "artix7" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "1" *) 
  (* C_HAS_ENB = "1" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_REGCEA = "0" *) 
  (* C_HAS_REGCEB = "0" *) 
  (* C_HAS_RSTA = "1" *) 
  (* C_HAS_RSTB = "1" *) 
  (* C_HAS_SOFTECC_INPUT_REGS_A = "0" *) 
  (* C_HAS_SOFTECC_OUTPUT_REGS_B = "0" *) 
  (* C_INITA_VAL = "0" *) 
  (* C_INITB_VAL = "0" *) 
  (* C_INIT_FILE = "design_1_lmb_bram_0.mem" *) 
  (* C_INIT_FILE_NAME = "no_coe_file_loaded" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "0" *) 
  (* C_MEM_TYPE = "2" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "2048" *) 
  (* C_READ_DEPTH_B = "2048" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "32" *) 
  (* C_READ_WIDTH_B = "32" *) 
  (* C_RSTRAM_A = "0" *) 
  (* C_RSTRAM_B = "0" *) 
  (* C_RST_PRIORITY_A = "CE" *) 
  (* C_RST_PRIORITY_B = "CE" *) 
  (* C_SIM_COLLISION_CHECK = "ALL" *) 
  (* C_USE_BRAM_BLOCK = "1" *) 
  (* C_USE_BYTE_WEA = "1" *) 
  (* C_USE_BYTE_WEB = "1" *) 
  (* C_USE_DEFAULT_DATA = "0" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "4" *) 
  (* C_WEB_WIDTH = "4" *) 
  (* C_WRITE_DEPTH_A = "2048" *) 
  (* C_WRITE_DEPTH_B = "2048" *) 
  (* C_WRITE_MODE_A = "WRITE_FIRST" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "32" *) 
  (* C_WRITE_WIDTH_B = "32" *) 
  (* C_XDEVICEFAMILY = "artix7" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  design_1_lmb_bram_0_blk_mem_gen_v8_4_5 U0
       (.addra({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,addra[12:2],1'b0,1'b0}),
        .addrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,addrb[12:2],1'b0,1'b0}),
        .clka(clka),
        .clkb(clkb),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina(dina),
        .dinb(dinb),
        .douta(douta),
        .doutb(doutb),
        .eccpipece(1'b0),
        .ena(ena),
        .enb(enb),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[31:0]),
        .regcea(1'b0),
        .regceb(1'b0),
        .rsta(rsta),
        .rsta_busy(rsta_busy),
        .rstb(rstb),
        .rstb_busy(rstb_busy),
        .s_aclk(1'b0),
        .s_aresetn(1'b0),
        .s_axi_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arburst({1'b0,1'b0}),
        .s_axi_arid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arsize({1'b0,1'b0,1'b0}),
        .s_axi_arvalid(1'b0),
        .s_axi_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awburst({1'b0,1'b0}),
        .s_axi_awid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awsize({1'b0,1'b0,1'b0}),
        .s_axi_awvalid(1'b0),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[3:0]),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_dbiterr(NLW_U0_s_axi_dbiterr_UNCONNECTED),
        .s_axi_injectdbiterr(1'b0),
        .s_axi_injectsbiterr(1'b0),
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[31:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[31:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .shutdown(1'b0),
        .sleep(1'b0),
        .wea(wea),
        .web(web));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2022.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
VHPlDkoDlWlBfBMvPBmGYmaek3s9hXXhjF28kllYPnaNm3TSnzzpXHWHc8Ye9/2L2yiQfJ1hTWou
Ia/zeQ8h9/dtr6QB5YkyW4wlb/LbMgXb+DGIXPSllNl0IMsRQIcQDbcQm1bO/nlhb+2pjxiuaQrl
DbvxoDwPs7z3LunRxsg=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
lmIhoX8hXuc7tNV1sXY1K2/gXL7Y7Hq73qQF7+x03UWWTRd3uhGmVQtOMVbhIW+66UkWUHiD26zL
fzqGor8bgSNGpSFyS11k4TwLQT4OfAMGO8C9Qmmh4+VENBnpS9TW+wHzCv8oUwht7xYtYRZvOvYK
F3fMppz2sBkUd1lciw98ZE/UmNkhqBuMfIYF43j45DEJ55PBhOZNg91Ls4v3qBHyBAaYPFFoMry3
d5Fw1PZyFQSEOSSpwgyds2aN0g6oIwl7zm0LJrM9VDAOxBUE50hk+oHr4jj8J8UhHQJnlEHm1Idm
rvxKygNKRvfSpa90NYxZJFYgqnrMYg+19+9aZA==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
VkyCjO2onoeZWEoYQ/4ue7X5mkHyTYVW9xjdoTsGS4GdP/Q64VaCZL/jr6R8DVDXPMnH7tRMrDpo
jpYBnyzSgOkfgqM+96ioC2fDyAaG4gYgGLmrBR6qK3/mxXwAZZX+GJ9R/eWXkc9h8xN+gsSSX6/M
jIQCgeT6q7PB4dWT6KY=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Iub91V+TnhVlZCSLu6iKmFjix71y6/l83OPTs8uewWvkE7WcqYxEKi9fonXEkzAtWzuKwEUqnOlN
VBsNJqPUdKcd22q523mrdt89mpdosWD+hvZdO7ELhJniY5u9h49FFkubpN2JiUTcIcKEYxVNlds4
wyvaYUqbPVH5v2ooJwDdimS4GVn9HerCOgPwfshvQDNlMTxLcYju4v8BHMc5Rub9Q/ihvpQU74v2
ouZ9XIwA+C6pBLwvaqS8jE7HXOokgqJilaX/W/t+KEgiFry/txRTMU9WMD7tCN7lcfjCydmS3Lq+
3u6Hsr0S8BwNjcaDpZDnBTygUJd4JSqREnk33w==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
U46EWFmKmpZGaWfyL+dokyQtJtaOYsa7HCW/+fdtw9/yHKTWFpmqKBZngBj5rPkNhtTDDCJkqsYj
tUXg1j4tgIBaCQn9B0q/aG+B3gPLrudp9hLL25mVbsfiTzdekiV2hJMmhuMoavKKPJHC6zyW7kZi
80er82OQy8h+Df/fe6TRjH9xEt3/b80tRKUMbxkLfnnkAyyf1KfOhB6/uyI4mwXuQR+DsAbzybKR
YtXpOiW72tGrXTFlzcwbHamWZefqsilVpBw6V5dh33vYKGx50xwWpj76maAkpQrOpB7zufeldJe4
W1UOEN84AZdRTLkVSxamWo/wp8nP9fiGS/ItRw==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2021_07", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
qczgIJYpE/SzErzK7eWJBGcDFEzDLm8cKbwJbPXuM6YnJxx44W+E60R3war7K2QGFAkOoCDUtDC7
SghJGF32btaDLzeKm0tQ669sBtQmMIaBrlt7I9QBkNM8zN9GL92qxNC9o3UVWMOYy5BmH8nUPgcE
O6lRubeltlrTuDe7UJQ2nEPHcXjpUJJ8dxktyW+LovBy1OxW8g4GRAsmEJsoOEg0HuDdWcc4IshJ
PvwPJ7LblELAKsdkSt65y9VaklaEm7MlH4ImlgIa74TgRmutLUbWxM1QYhGE5rAzFhGU5i3RJOdx
L3N7GGGvLMW2z9NSHbIFX+/eNII9fNJ9nZbgLA==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Ti1NUgDv8YPk90APMwfu/mRr38QYwAxZfv0T6zQ89YS55t2EquEGVqrEafYX6rTydLOw8le1Oucv
f2oERpSSSTih/ScZneSZmuPE/Zh2BU1Ajv0j+/+0uEWXU+5lLPbDJjnapTmJXih1MYPf0SHpZZmE
BKj2IEBI9MPZlh6bxpa5BWJnyPdAvHf+UNaMXU9+pmbtrzUVebql4mFJu45Z3+ehmFY4FBW3zXMF
44C4TlHACLwL3vHVMCVfeKhgdVDbpE+/IFhTStz7mZ9h9RKGanQcs6YDVM1R+2RKA1QT1fX4FiQc
1V+FGmrm1ujxmFGXwpfNKByVlfCY0oWhRJCYYQ==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
HuEXFK0NXt09xU2yxxjng1OLsT+ZEM4EhqBgpr9D2ljw2vDaMBrqEsRQTc2B9soDq3ewDduHJXBd
OGYxkPnoN6LhjULtB2nTgjcH6NxA4puZ1ZNcndDndVBo8rTW5W1OqHq6InAG0CqPpTIkuqz3ECPl
EysI++MCDfH6tIzlekxJFIJ1McJsTq5rFuLzMMcrmkBxgcayDpOcCFuzZzCczxmt/cCCIKmDybwT
OQXmOcLJoYLP4sFu6R9c6xO8i6p++crv2N3eIxZHKbek9xBBZqQM9EYuEtsbkqAs9XZpa16i5njR
BDFxTKcP6r7JgFALJE89AZhBbate5JXWp0v4ECZD18aEL17CipwcWPutNMdG1apzSPP5y59n7rMG
yxBPz1gKHc3Emkl4WcO0hjICxqmO6dMXoY8JvBSf6ry2l0sH9Ihr3Bq5WWmlhPHnoaNr5jl//vNe
KfToWtn97eoVSt1LnmXXnSpdigbHr0UIg8AdkpdkuNRaWdVicDdgSo49

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
mokwst2bn6UxD6V9UdIgCIG1QQ/d0FiJqYGOTI2eHPV6YElaLjnJ8DnQmZnGS95o3x93FDOoa58C
RwYsX1fVoVtXkj1LuZq0k7q9vEe4T8xMjpkeYtIHY9k0Xhy1Lq/xRlfzGAf9fvf9e+f4r7aR/Sb/
uCZxxugG5niTwLENY1n3NthYL0jvo8Fmdw4Qg0nTCGWlVCws+09K0g9/lx6I9EcuHHemcHO3fOZG
lMc4NaPNozKwnyDMoWUkwiVxyFEPFaQLNYqzjvR+CqrWfhFLo96JWhL+eaDoNuZoBVYQtNH5ZwBL
BoO27Pw10lgcReGlZBz3BLO7T4ddynCx0+eSnw==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
PiP7AjOQqqouyQMoBQqgWIDhUSViq94rIvGiIJ/UKMDspM/yXw1caE8AhWHTjYckC4yLpPAz5P6s
1Z6flzDPrzVwg4e59X2cc4IMCHhedna0rDO804njcc6amRDTeLsMLTkWfvomB4xwszm2AgT+PRnB
WHd09ZUDVFjiBXT+Oa9AicgGJHrX3w823yBPuAa704kje/SzgtiDpcTU1eLmLhLW7LpEd9KIHd9s
ER7Uk9Orws0Kq9PMTqMX4hMn5K5mFakOeOURiEbUjdv5RiIJ2g/PlQXSItM8fHsBTQa6fOaJwQTI
vHwK3a8ZBHpfT1YH+n7wNiNUZwD4SFXm1QVx4g==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Ul5ZfTHJwMctaNhYRortUZizYMPYRef7uYqPSuMkxsArnxI/cjGh+KRMwzV86hyp/6TXSJIjm5ec
2wX2UONdPN+DOJ84jYC4JbgJQrPnTj7ioD8uLX/WlyPcQzyF5keqFgj5eR5s13FskVWCuAWf5m9w
mhFEKFjVXDAr7gVgAJh/hL8P6Psrnf+LGfiM8JhnDepsHEYykGlpD3fzru2BGgqHWqPqFMcnyVGl
vysaIXiJz/eYKvO8RGcgd3DJAM/wPm9A0m/DWcmSnczOgTjoqkHcBg2H5uJMLvufzmjImi6LYEqq
v04ESDEN31cSUzqUYcayvMFOnI/WNsWbFIa5+Q==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 59552)
`pragma protect data_block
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
`pragma protect end_protected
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
