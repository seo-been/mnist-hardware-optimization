// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (lin64) Build 3671981 Fri Oct 14 04:59:54 MDT 2022
// Date        : Wed Mar  5 13:39:39 2025
// Host        : msis-System-Product-Name running 64-bit Ubuntu 20.04.6 LTS
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ bd_929b_c_shift_ram_0_0_sim_netlist.v
// Design      : bd_929b_c_shift_ram_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a200tsbg484-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "bd_929b_c_shift_ram_0_0,c_shift_ram_v12_0_14,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_shift_ram_v12_0_14,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (D,
    CLK,
    CE,
    SCLR,
    Q);
  (* x_interface_info = "xilinx.com:signal:data:1.0 d_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME d_intf, LAYERED_METADATA undef" *) input [0:0]D;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF q_intf:sinit_intf:sset_intf:d_intf:a_intf, ASSOCIATED_RESET SCLR, ASSOCIATED_CLKEN CE, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_1_clk_out1, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:clockenable:1.0 ce_intf CE" *) (* x_interface_parameter = "XIL_INTERFACENAME ce_intf, POLARITY ACTIVE_HIGH" *) input CE;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 sclr_intf RST" *) (* x_interface_parameter = "XIL_INTERFACENAME sclr_intf, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *) input SCLR;
  (* x_interface_info = "xilinx.com:signal:data:1.0 q_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME q_intf, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value data} bitwidth {attribs {resolve_type generated dependency data_bitwidth format long minimum {} maximum {}} value 1} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0}}} DATA_WIDTH 1}" *) output [0:0]Q;

  wire CE;
  wire CLK;
  wire [0:0]D;
  wire [0:0]Q;
  wire SCLR;

  (* C_AINIT_VAL = "0" *) 
  (* C_HAS_CE = "1" *) 
  (* C_HAS_SCLR = "1" *) 
  (* C_HAS_SINIT = "0" *) 
  (* C_HAS_SSET = "0" *) 
  (* C_SINIT_VAL = "0" *) 
  (* C_SYNC_ENABLE = "0" *) 
  (* C_SYNC_PRIORITY = "1" *) 
  (* C_WIDTH = "1" *) 
  (* c_addr_width = "4" *) 
  (* c_default_data = "0" *) 
  (* c_depth = "1" *) 
  (* c_elaboration_dir = "./" *) 
  (* c_has_a = "0" *) 
  (* c_mem_init_file = "no_coe_file_loaded" *) 
  (* c_opt_goal = "0" *) 
  (* c_parser_type = "0" *) 
  (* c_read_mif = "0" *) 
  (* c_reg_last_bit = "1" *) 
  (* c_shift_type = "0" *) 
  (* c_verbosity = "0" *) 
  (* c_xdevicefamily = "artix7" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_c_shift_ram_v12_0_14 U0
       (.A({1'b0,1'b0,1'b0,1'b0}),
        .CE(CE),
        .CLK(CLK),
        .D(D),
        .Q(Q),
        .SCLR(SCLR),
        .SINIT(1'b0),
        .SSET(1'b0));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2022.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
c/wA5liyV/LPsKRmFzwxOzMM9n38OKoskM2eV12+p8ymcpS5TSWtutYPfQvZnGZZfd8i/h93sskE
aYtyaj9r82ZsRS//wjee3CGcJ96gsie1s/zVMyvtQwl06PGFCfBpzauOVKiMwENeLpUT1RKqAXkx
Yl5ZRwDQye7scTEiJ00=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
pvq46JXLahp5XPx+a/0qqI+q3DAS5hdJHtrc58f+wKPIWSonA73Ry+sA2G22W5m9gcLjdutlrO3Z
tCFoOk9903pekANOyDnxNVC3XokdoOx60qR9SkTdoRSoFtoxsXGHf/DcXUII9M+W0bO/CDmYDcNo
r7aqLbU+SA6OqBOCM8rMYE4IRqWsN0B39RVdHWhmWVgQBS2mZk+30c3XYyN7rnCOE6eaGwaVtnwH
VfWH9pTe4g8uibOl93VQ7HnnI1im9xFEv0e1HXGZooWf4JBBcPjWG2olWoMegh1BWyXPDYsLai8q
DiMBE0Qcpk5n0TNTCsarWZUuaxcDrGxLdPdlKQ==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
mB8YWCR0O9x0T00SavylLJzD4EOwijo0xEcicZ6cVxQZWuyWbx+k/ZiPXGZlw54BI2rUVCcV2BLI
4gUw7aTkHqyMqWOZpc4RgAwB2x7+FB4EO/gBeGyMowJrid6yIiuOU1eXMIJlEudw057p9X069359
VOBwC7cPvZI8vSf4TAU=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Q3No/YDkVIy0FiweeVvn76i7Ri3EOYVbYAiHi2wWauttiokshnXqj8dkiKMFGvPocjMgQabi5r+y
aL7TsVpBMAiOxtVu1Mt6MAqN751M3k7qrb0Z0nLX3H/YHpXC7njMit3jmOHIafYANCF1YyMgR06C
lsmoPymvHm7N9d9Bj92VCkDOO0UYArO9YpQYzlUCe4iN6Bawbjge00kwpPm06b+LF85F+tlqlAxx
ntSor+XsBKxptIxSH+4BJafJ02+0JVXsdURVaycuWGCJsvUAbWNiRoPeN2woA3V/7ZIp551OSSJA
FHwaGLDcmtxipE0tjMmg/fMt8sEatgUs9amLcA==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
jnx7WBfdUta1DP+YRTT3fGRtjq857NO8Wcmmz63XNNB7mnqRUarhreRnndqogngF5poSxm+Fp9Qe
5/N64PQhcrXe7INbzX7GqJBCYQaDzLlx56Ezocscr/wB/94g1XHh5C7L+OaGsz73/C6nTrTx+qoO
vYXsLhOATbupH15I0QqrflKRn191h77YQ6O9D2LbiFJLiBIlQibYncy/VYCVBL3bZwpru4o+gy64
EClBbsC0+k/WEH0aCsQDlF37rB3VMvcwl0smwqdm6RZ2gzh2ohWxtz+8yh604ISRnvEqw+NQyZQf
QshGn3q1u43MADSpPe9C5Gl4T6pk+LZ/JSs3lw==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2021_07", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
S4JCYpvS357WfAEsQX/qUC4UZCr/A2YWWyJiXN9E8HjVpOdVBXoy9Yw4qqWt5SAZDrW3fpCiU6Xk
I3QWXZAsQv0gGfjq5c+nhZBf5SZ75y594X6JmZur+YdJk/D0QxsIXGWxZsRjfV5PXynYs9YZuxMc
PY5DzwXE9IIacOBWm31qWbCIhMpZwoDkmkU6+q8bWNbhSwGwr+XN9yy9KdFMwoQUPjQ7CL0HdF+o
DYz5SXrTzlc+1BZNT82zYZqGwxDcghaR33/vWKZMzqeR3ZpnIUUZBKJIroCkx+oEaeczxK5/DBcc
t7cgRzglxN2qg60fApXAf3SDcJ/+weCZKL1nGw==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Vjtlu8KNjnlNuUIE5zPRhhb8tB0OK/vR9xaBOqOYDrP2jeqyxMSFwVjyddbpvhJa4cs7tpaKRfqn
s4JFJ7oeyKOadS9yc/j1irJpOQQ4riipe4vewDCIq71FwpXqXOnRlt26x0r5rH9Y5eNCMItZs5II
8VnEtl8vauM5POdGNhFUGryFciFJg/7/xFV29uZxlno+WssvhIerE0b6i4Yj6PdEVf4KX2tMA8l9
g+sUhj5pwuErpZh8WwZYeve4N9FuVSUYlMmxJgpjPBPRdHXOtONBerkAJMxrr/1DhwILKg0RB3sm
rGYB7e6AiN9fJHD89spJ4K1S4h200ROiEbpNug==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
G43T8ZCfcyBws9KaAojYCDvIQxBJSUDk3BWoc7oxKs/Bh7fzJ8yxhRl3C4UER8pby+YR52a1OhxH
Gpcoj3PHLWs8FpQkDOgIbp7KEdqdbJ/7IjPbOWyn+Mjgni7Jk9ZsKLq023EGhEwxyz8KR492uBhP
y2S7Pkb9myeTsa6kHt6qseaYyHJG4Tt6iwEaQSFLscOQwGw2eNnH3Bm6v4ZEqL0W0iIpBqYvpeiE
GJApSzBSZ30dACWN2sN0OuBC0/IXNmR+syVqSB+PO/GN1n1p9E+ltyzmOgWeWiqBwxJhstmViafi
01TSaGccEU1yzCSNTWINZ7UhLf+0zGvHXdPZRblwHA91uxGramDe4ElhhYOLpbY8aKN1Tvst37Lw
Ev1cq+WJTrArjWnNufDZAxwO0huX9sDiT19/v28kSfYeTzFRxcyjCSRSjUxhmYMR+EM8DNfpvWFu
V2tqwwoQ35phMEIidKsu81KHd6hjUph5Ii3jbgSuDXYqHydSoflU4FZT

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
LTVGG4EqxAN35+EjEQ5dQgqkhUon8FKa6+oaA5F3/XQpOpJaz5NletAny4izGuEj/Rcko5Mb15Sv
55lokHX4MQDMfJEvj/xRT2uEHXNljDKmKN8zikxCTdy9H1PdStFfNS1CWujTtex7/zc9dxqgOd67
QcK7WbgKgh04q+osXEo4VG7R4xmwNDdiprgPhEOw+q0jLkLX9kdvNuzZ4KkdTBFHG2q2Ho4epXzg
wTRR/KDnf9ffxfSFCsxB49EOByzVzzdO2bud/VCR5VKw5dgQ3uTI6BTBEGKOe0igY+nZ2l6VtFv3
OL3+xEJUZheoPKRNA62H+2zw/prkdd2r+oBWOA==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
GZG+N2NsCdE5EVD0SsX3pR3iWu917784FgzvKWOuPqR2hG66j1vC5dEA8Huq4ooOGeqMrI70p447
sTtO7KgR9SuXgpeCQZCmBI8XidFvPVM4A56PnbE/zDSADzu2ObbZ2GhnS9VdpytZ5L3EeQ6ma4yL
ApFq1euC3GvtLrV7CtvVPO+Rozyoy16PabPj16TZQo5RJtISAbATtK7nkd1dFnEIyns9ya4imIY0
yflxlnFgBc4+Ucwj+QBIDNqsUw1ZftiqFd8+gdoGmueW0IVl7yfeYhLhsd9gOwP5Ql1lMN55NrBv
cU/2cLHPPvRjUQwm25p0HIyYAyzYJ8KAO8Okkg==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
0/A82TOOsiBwxjcZl5921XcP3IplhB/WG4f5owTv7ggBWa2noVoN5DqZNbi1tt+n+P13n1w1FQ/1
Hkz2a4B+ptVERpoyUmR0c1Bz8cxCq86U4tnCbkM29++utfkWxZWdUHkLE0lhGvVnX2inVJJvo4wf
zaW7geT4si4eXqZtrP6GHB4ImHpvl1lkCrDgHIzXbEiOkYZQ/T9S9AGXLtfinVaP4o2RvarZXtvw
fcg7Y+UCOluCN9RhNoPkE1jYeXQ5mCm+PGGy0nVKmvl5PVQGF3L2cAAXb++Nqw6DBjNH7WTn0sn+
WE/hkReHR0D6UO+oGrb3Q7pAWJSUQwdZKWecnw==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 6896)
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
