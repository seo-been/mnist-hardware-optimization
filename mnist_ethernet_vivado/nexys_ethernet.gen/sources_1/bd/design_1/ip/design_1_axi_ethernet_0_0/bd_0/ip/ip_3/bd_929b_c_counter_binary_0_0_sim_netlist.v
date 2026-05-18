// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (lin64) Build 3671981 Fri Oct 14 04:59:54 MDT 2022
// Date        : Wed Mar  5 13:40:12 2025
// Host        : msis-System-Product-Name running 64-bit Ubuntu 20.04.6 LTS
// Command     : write_verilog -force -mode funcsim -rename_top bd_929b_c_counter_binary_0_0 -prefix
//               bd_929b_c_counter_binary_0_0_ bd_929b_c_counter_binary_0_0_sim_netlist.v
// Design      : bd_929b_c_counter_binary_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a200tsbg484-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "bd_929b_c_counter_binary_0_0,c_counter_binary_v12_0_15,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_counter_binary_v12_0_15,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module bd_929b_c_counter_binary_0_0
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
  bd_929b_c_counter_binary_0_0_c_counter_binary_v12_0_15 U0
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 14736)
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
