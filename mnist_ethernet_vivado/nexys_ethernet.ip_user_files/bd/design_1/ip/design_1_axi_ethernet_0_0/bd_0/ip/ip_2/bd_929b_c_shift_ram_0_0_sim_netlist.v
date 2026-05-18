// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (lin64) Build 3671981 Fri Oct 14 04:59:54 MDT 2022
// Date        : Wed Mar  5 13:39:39 2025
// Host        : msis-System-Product-Name running 64-bit Ubuntu 20.04.6 LTS
// Command     : write_verilog -force -mode funcsim -rename_top bd_929b_c_shift_ram_0_0 -prefix
//               bd_929b_c_shift_ram_0_0_ bd_929b_c_shift_ram_0_0_sim_netlist.v
// Design      : bd_929b_c_shift_ram_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a200tsbg484-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "bd_929b_c_shift_ram_0_0,c_shift_ram_v12_0_14,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_shift_ram_v12_0_14,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module bd_929b_c_shift_ram_0_0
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
  bd_929b_c_shift_ram_0_0_c_shift_ram_v12_0_14 U0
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 6784)
`pragma protect data_block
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
gg==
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
