// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (lin64) Build 3671981 Fri Oct 14 04:59:54 MDT 2022
// Date        : Wed Mar  5 13:40:12 2025
// Host        : msis-System-Product-Name running 64-bit Ubuntu 20.04.6 LTS
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ bd_929b_c_counter_binary_0_0_sim_netlist.v
// Design      : bd_929b_c_counter_binary_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a200tsbg484-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "bd_929b_c_counter_binary_0_0,c_counter_binary_v12_0_15,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_counter_binary_v12_0_15,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (CLK,
    SCLR,
    THRESH0,
    Q);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF q_intf:thresh0_intf:l_intf:load_intf:up_intf:sinit_intf:sset_intf, ASSOCIATED_RESET SCLR, ASSOCIATED_CLKEN CE, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_1_clk_out1, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 sclr_intf RST" *) (* x_interface_parameter = "XIL_INTERFACENAME sclr_intf, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *) input SCLR;
  (* x_interface_info = "xilinx.com:signal:data:1.0 thresh0_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME thresh0_intf, LAYERED_METADATA undef" *) output THRESH0;
  (* x_interface_info = "xilinx.com:signal:data:1.0 q_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME q_intf, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value data} bitwidth {attribs {resolve_type generated dependency bitwidth format long minimum {} maximum {}} value 24} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} integer {signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}} DATA_WIDTH 24}" *) output [23:0]Q;

  wire CLK;
  wire [23:0]Q;
  wire SCLR;
  wire THRESH0;

  (* C_AINIT_VAL = "0" *) 
  (* C_CE_OVERRIDES_SYNC = "0" *) 
  (* C_FB_LATENCY = "0" *) 
  (* C_HAS_CE = "0" *) 
  (* C_HAS_SCLR = "1" *) 
  (* C_HAS_SINIT = "0" *) 
  (* C_HAS_SSET = "0" *) 
  (* C_IMPLEMENTATION = "0" *) 
  (* C_SCLR_OVERRIDES_SSET = "1" *) 
  (* C_SINIT_VAL = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_WIDTH = "24" *) 
  (* C_XDEVICEFAMILY = "artix7" *) 
  (* c_count_by = "1" *) 
  (* c_count_mode = "0" *) 
  (* c_count_to = "1100000000000000000000" *) 
  (* c_has_load = "0" *) 
  (* c_has_thresh0 = "1" *) 
  (* c_latency = "1" *) 
  (* c_load_low = "0" *) 
  (* c_restrict_count = "1" *) 
  (* c_thresh0_value = "1100000000000000000000" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_c_counter_binary_v12_0_15 U0
       (.CE(1'b1),
        .CLK(CLK),
        .L({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .LOAD(1'b0),
        .Q(Q),
        .SCLR(SCLR),
        .SINIT(1'b0),
        .SSET(1'b0),
        .THRESH0(THRESH0),
        .UP(1'b1));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2022.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
KdkdvVsuosc8qR9X5PxQ/ghTeTrEz4qKVuenhDR9wRSL/BO/mhSwQtiFj74UO0sGv0zvjAntaq/3
l2/v8gOiVKmM666gbk/2UCISA4OFA3FDR9jYmiXdNXb2qHeS1ywQz5n/sTR5iu4KFEfwrl3IXtQw
aEiGegL+CQMaovJsto4=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
pZCj3qT3VD1SCS5RiZExsqqu16KpMtHXilQL9p5/eBl7qrfQjT1VhFtVbYUusepbChjsCCmCn7hr
72SuHmOmDWG78UARN7MLdO/+sePuyS06ak4nAw5xwjT0g+9970uMWYKvTeeYqoz2i+k+zX60Cuvu
iwBfxWM22DqukHlYzbEFWhNyXIkgJe71p67vGdXBmqu4/2wmlwGApqBxlwR+alwZ9UGHlxNQS4N5
z1wHu3Cp8LwGRjlaXjElcY8RDpvyz5l59ey8ar5HXR9Zqf6e1unE2NdhzHhEGRerRFXoKZppk1HB
6kIEY4EHAWz+HvPcqoP9eoYKDazoAGkJRVP6YA==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
gLgm7VvY3cNcNvdXvikCQd2nRniE4ae4hePOcAUlPDMoHDzQAD7Ngo12MGFns9JNPcCaUXfAmxL2
JNGojjrDRUWrv8FPV6FOEbDHs96fef8+gqLF4OqLck4kWpKhnJwaJjjzQirvXEzZxP+GsBKnkSp8
ceVlZJwP0F6XRv+RpQA=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
GeZP242oKQSNuofqDs4oIIXZEufPhRVrlFFeRSLY4VCxhMEMwfPrNXe33xO0zIEBoPW2X9mvUoTY
izdWQEtWImFzjzPCjkSLhEdIMmUBH02Y+Tw3eW5x23T0cK96pmoV2MH8kl99I27MN6stVd977fuB
Mjao5MnSXIGZ/uXGtgfUO9Zjs4/2wGmsI2/lANN2WOL9Sz4xeA8k40c2dNYgxgHoCwx8Ya/RYIZS
Cpuvzq4ZyFSNT/kMXnUmqj75/flpXT3mmyW+frexux3j9PxpKHmxAE9crvDx85rMamGiA4ftl+ac
H0FtL2cBqdlP60x+FjqleWCJoN6AYdxA0YZaeg==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
URmEGftuxvv0+tViRUdsFNnPXucZlVDfUQpjjXkpOA38QUzsIL9j1pGGp9doC4jcg/9MD149BTSw
vAG8684a3k+Tx/8sFGl/viK1q8ty9nktEABSahv8Etm5ZJVAzQJT7EaOzrYqyywSwabogvGUmN/7
DE3eOn6+sMCiMl6BLUhYyK39ntTWNFYVPiheclbBb36V1vzMOQl0mvPuS4hDXqba/+qBZXhqeYWK
ceNfwci6SsRRef6hLF/1S+20r2uBxJeYJjyfWGGFEGfxlAOz1MiYUUR/bEHWnbjwIcJTBHQNRdq4
4Ryb+iPuKcsXU/8ApD14i6ScW+VBPWSqnH9w+A==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2021_07", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
NtQgA3rUKfJt+21sTot44yr4gmte57FoFl8Q/327tsRJeEyNAiwWZaZN2mbo2NFcvyN2GhDw6avJ
NsF1Oxs36P8shoqOOiloWWrdTcyAdMhdk+UjeZgKcNSqd4Js87w/5LVQTwjB2mcBDfe1jrivv+IW
ZRBC8NvlW5z/1wF7+vzXRMziLQYeOkLB0OkpIY+eT5cZXDKuZ+4l0FMPjd+El96JGAEHG7Q0qS3F
OEApYEp8+nSZnragoytq4pkhVJEC22ye0hBhoBClJpszCcg0u+Ugf+mYZsj8BC2uqSY6Hh/gpjjw
enQ7aEYBaUR7GCwQN7fZmNhZYtBkyvNqydRQcA==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
CpIFM8Y8dBmpjtOVnOKcfppEFV+c1cRgsQtewNUe+5apiLDoRCdMyTqoCay7nz+Xagc0OvfZDg/Y
jSTsDjKVcEIyxOfix7iwjKW8Rz+a5wBIatI8wfCo7uLtuucz9otOWWI7BFQ2gn4VdQ73HJJlZMMY
OyEOd33tGjNSjxz3W07knDr1FwTE3BOfhq+Qj2ErnuV1dQbrTb3MiQMTnHaTCwtz6ip0pD6b5G4K
kBRUYe+UNXCMvSfNIN9MPSmolO4MjNwM5gnZZqLcR1hGuzH/Yeb/jPnhsZ7jFvlTT3nsM9JzMRAE
QwlzVuulHKQDS2I96arFosYPYMsalmn6CQW0gg==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
qinIxHFISC9r9LS7OKOuYVGM5EBkuuQNV1nDRui+QVNLn2QFCrWPeEClQIlNViKOt8MX9urHvu4e
l2L+eZKw6+St9cW9yUsYu36yoB4LqwG+vKvfR9CW82LGPyMAxdgk/p3n+F0Xp9Y2HaERwWDL99tW
V7cDvLLhyIwz7w4rI0BWWV+KMjXP2F5MNgykzZn7tzV8oY6MxOykFqRdI8DLAdlYGAs90wjJ3x84
S3fHciSox97FYpDi64v31Vb4RmRrwueXcvCc3w8gzjuwg7qraWLMYyPB+mERB2v1htX80PsWWVHE
QXkWiHWYvvrXEykUS04MmLNHpV8ZgBXO/NBEGn7mrITDEswk3u1Yviqy7CW2wLPQBoo5xW+uiu2e
8YZV/E+bAt+P/EH5RsC9alBgtuVKU1s9DaiEH8eUPEgJQ/TXwQW01pg8ECTYgiBS+IQSbld23aq3
goVo0ZMzRu/SA00Jmwt7upvsMkh9Q+2732ahu1FmlSNmyNGB1+bYf782

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
T1jqx5hmzZZMhPApzUC1oZLMAkHma8Ki4b2CvLNqxSn+MNWoTPomvQ775DMBEDai/gahYALsohdX
0f/e6LuPqt4zYtyAzmH+nRgOG/tilS1J674KsaHxudAfo4sM3awB/C4Q3VdYsO9FgvPQylnYKSGE
gJ46W+1Y789VQqPbt4dpnprhix6sLlwfww7We6cq2wu4PilFzovejouUBZqNMZHYi4suKcMcenp3
C7QRKloo8IF9yKrhGPcRJLQt2nus3bI0Q3ICxRk13Nrfhh/z4cdm0OGXz42q44snFEVy1lLxPOs7
W9tSe5ag3923oCT4NGGgK/gMTx5qXxFhV2MJUw==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
fxItIEx2S3VWhBfxDZscF3Q+8BIS3guASAgyyNV3LbQCwM+BUsY01V/4ful1XovKzric910/lvuK
TLPtVqrz14aOJT0uDwKrvVgBgs2JIytAwsl4aVYa7FYFYS6JVJ8tiW78WqDIHtY0ox0pwin6+MDl
cnvZwcq0FUeXET6YszSHfJwljZp95jC8yurcvCwIGoyEb5UKrIfKpsoMxoA6y79EbqMXurgYO1/T
gA1Xfds/+IGxvdDQCaTTXKFRxkkt8O6pdRJCTQ+XLcr8MhLKir1ZPGUVRAphxR3xHhfLB+K9hRtp
fYVL1Rk8nQGQTvFtRI0p1VRddjBo3S0oJkD8pg==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Sp740/eELQIgo12ZJbbqGWBI5Yl6+5ag/NLYTBogz80vG1svmubH/JnYNyUdrR59IAiLcOikfIeS
IfvyE5dIRWjY1v5cF/2ap6bUkQHGwvI0HewXhQ9xg6CyO49/HX1JAzJDtqnyxQqosiVLGxXEh0t0
A4ouIYzGJdIYrPZMb7OT1+ZpSvq/xcpPrjJ4g0qazKQDVJeeJbj3gR/CtxPzFqlOXQBV4/B/07ns
XoOFy1ep2xnfVyBi3SVln7WFzwjLTXfEFj6WQa137fyMY2Wj3/fAUgFI3+MiE8TZpXJ8Vkk6nKD1
SnmG0f+RPLhg/TPkokJD9IdUFjdF8mN/JdmtvA==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 14912)
`pragma protect data_block
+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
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
