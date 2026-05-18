-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Fri May  2 14:37:10 2025
-- Host        : DESKTOP-TGR526G running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_NPU_AXI_SLAVE_S00_0_0_sim_netlist.vhdl
-- Design      : design_1_NPU_AXI_SLAVE_S00_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a200tsbg484-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_NPU_AXI_SLAVE_S00 is
  port (
    S_AXI_WREADY : out STD_LOGIC;
    S_AXI_AWREADY : out STD_LOGIC;
    S_AXI_ARREADY : out STD_LOGIC;
    S_AXI_RDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    axi_rvalid_reg_0 : out STD_LOGIC;
    S_AXI_BVALID : out STD_LOGIC;
    S_AXI_ARESETN : in STD_LOGIC;
    S_AXI_ACLK : in STD_LOGIC;
    S_AXI_WDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_WVALID : in STD_LOGIC;
    S_AXI_AWVALID : in STD_LOGIC;
    S_AXI_ARVALID : in STD_LOGIC;
    S_AXI_RREADY : in STD_LOGIC;
    S_AXI_BREADY : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_NPU_AXI_SLAVE_S00;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_NPU_AXI_SLAVE_S00 is
  signal \^s_axi_arready\ : STD_LOGIC;
  signal \^s_axi_awready\ : STD_LOGIC;
  signal \^s_axi_bvalid\ : STD_LOGIC;
  signal \^s_axi_wready\ : STD_LOGIC;
  signal aw_en_i_1_n_0 : STD_LOGIC;
  signal aw_en_reg_n_0 : STD_LOGIC;
  signal axi_arready0 : STD_LOGIC;
  signal axi_awready0 : STD_LOGIC;
  signal axi_bvalid_i_1_n_0 : STD_LOGIC;
  signal \axi_rdata[31]_i_1_n_0\ : STD_LOGIC;
  signal axi_rvalid_i_1_n_0 : STD_LOGIC;
  signal \^axi_rvalid_reg_0\ : STD_LOGIC;
  signal axi_wready0 : STD_LOGIC;
  signal \clock_cnt[0]_i_1_n_0\ : STD_LOGIC;
  signal \clock_cnt[0]_i_3_n_0\ : STD_LOGIC;
  signal clock_cnt_reg : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \clock_cnt_reg[0]_i_2_n_0\ : STD_LOGIC;
  signal \clock_cnt_reg[0]_i_2_n_1\ : STD_LOGIC;
  signal \clock_cnt_reg[0]_i_2_n_2\ : STD_LOGIC;
  signal \clock_cnt_reg[0]_i_2_n_3\ : STD_LOGIC;
  signal \clock_cnt_reg[0]_i_2_n_4\ : STD_LOGIC;
  signal \clock_cnt_reg[0]_i_2_n_5\ : STD_LOGIC;
  signal \clock_cnt_reg[0]_i_2_n_6\ : STD_LOGIC;
  signal \clock_cnt_reg[0]_i_2_n_7\ : STD_LOGIC;
  signal \clock_cnt_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \clock_cnt_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \clock_cnt_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \clock_cnt_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \clock_cnt_reg[12]_i_1_n_4\ : STD_LOGIC;
  signal \clock_cnt_reg[12]_i_1_n_5\ : STD_LOGIC;
  signal \clock_cnt_reg[12]_i_1_n_6\ : STD_LOGIC;
  signal \clock_cnt_reg[12]_i_1_n_7\ : STD_LOGIC;
  signal \clock_cnt_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \clock_cnt_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \clock_cnt_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \clock_cnt_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \clock_cnt_reg[16]_i_1_n_4\ : STD_LOGIC;
  signal \clock_cnt_reg[16]_i_1_n_5\ : STD_LOGIC;
  signal \clock_cnt_reg[16]_i_1_n_6\ : STD_LOGIC;
  signal \clock_cnt_reg[16]_i_1_n_7\ : STD_LOGIC;
  signal \clock_cnt_reg[20]_i_1_n_0\ : STD_LOGIC;
  signal \clock_cnt_reg[20]_i_1_n_1\ : STD_LOGIC;
  signal \clock_cnt_reg[20]_i_1_n_2\ : STD_LOGIC;
  signal \clock_cnt_reg[20]_i_1_n_3\ : STD_LOGIC;
  signal \clock_cnt_reg[20]_i_1_n_4\ : STD_LOGIC;
  signal \clock_cnt_reg[20]_i_1_n_5\ : STD_LOGIC;
  signal \clock_cnt_reg[20]_i_1_n_6\ : STD_LOGIC;
  signal \clock_cnt_reg[20]_i_1_n_7\ : STD_LOGIC;
  signal \clock_cnt_reg[24]_i_1_n_0\ : STD_LOGIC;
  signal \clock_cnt_reg[24]_i_1_n_1\ : STD_LOGIC;
  signal \clock_cnt_reg[24]_i_1_n_2\ : STD_LOGIC;
  signal \clock_cnt_reg[24]_i_1_n_3\ : STD_LOGIC;
  signal \clock_cnt_reg[24]_i_1_n_4\ : STD_LOGIC;
  signal \clock_cnt_reg[24]_i_1_n_5\ : STD_LOGIC;
  signal \clock_cnt_reg[24]_i_1_n_6\ : STD_LOGIC;
  signal \clock_cnt_reg[24]_i_1_n_7\ : STD_LOGIC;
  signal \clock_cnt_reg[28]_i_1_n_1\ : STD_LOGIC;
  signal \clock_cnt_reg[28]_i_1_n_2\ : STD_LOGIC;
  signal \clock_cnt_reg[28]_i_1_n_3\ : STD_LOGIC;
  signal \clock_cnt_reg[28]_i_1_n_4\ : STD_LOGIC;
  signal \clock_cnt_reg[28]_i_1_n_5\ : STD_LOGIC;
  signal \clock_cnt_reg[28]_i_1_n_6\ : STD_LOGIC;
  signal \clock_cnt_reg[28]_i_1_n_7\ : STD_LOGIC;
  signal \clock_cnt_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \clock_cnt_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \clock_cnt_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \clock_cnt_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \clock_cnt_reg[4]_i_1_n_4\ : STD_LOGIC;
  signal \clock_cnt_reg[4]_i_1_n_5\ : STD_LOGIC;
  signal \clock_cnt_reg[4]_i_1_n_6\ : STD_LOGIC;
  signal \clock_cnt_reg[4]_i_1_n_7\ : STD_LOGIC;
  signal \clock_cnt_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \clock_cnt_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \clock_cnt_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \clock_cnt_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \clock_cnt_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \clock_cnt_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \clock_cnt_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \clock_cnt_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal slv_reg : STD_LOGIC;
  signal slv_reg_i_1_n_0 : STD_LOGIC;
  signal slv_reg_i_2_n_0 : STD_LOGIC;
  signal slv_reg_i_3_n_0 : STD_LOGIC;
  signal slv_reg_i_4_n_0 : STD_LOGIC;
  signal slv_reg_i_5_n_0 : STD_LOGIC;
  signal slv_reg_i_6_n_0 : STD_LOGIC;
  signal slv_reg_i_7_n_0 : STD_LOGIC;
  signal slv_reg_i_8_n_0 : STD_LOGIC;
  signal slv_reg_rden : STD_LOGIC;
  signal timer_reg : STD_LOGIC;
  signal timer_reg_i_1_n_0 : STD_LOGIC;
  signal \NLW_clock_cnt_reg[28]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of axi_arready_i_1 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of axi_awready_i_2 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of axi_rvalid_i_1 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of axi_wready_i_1 : label is "soft_lutpair0";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \clock_cnt_reg[0]_i_2\ : label is 11;
  attribute ADDER_THRESHOLD of \clock_cnt_reg[12]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \clock_cnt_reg[16]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \clock_cnt_reg[20]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \clock_cnt_reg[24]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \clock_cnt_reg[28]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \clock_cnt_reg[4]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \clock_cnt_reg[8]_i_1\ : label is 11;
begin
  S_AXI_ARREADY <= \^s_axi_arready\;
  S_AXI_AWREADY <= \^s_axi_awready\;
  S_AXI_BVALID <= \^s_axi_bvalid\;
  S_AXI_WREADY <= \^s_axi_wready\;
  axi_rvalid_reg_0 <= \^axi_rvalid_reg_0\;
aw_en_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0FFFFFF88888888"
    )
        port map (
      I0 => S_AXI_BREADY,
      I1 => \^s_axi_bvalid\,
      I2 => \^s_axi_awready\,
      I3 => S_AXI_AWVALID,
      I4 => S_AXI_WVALID,
      I5 => aw_en_reg_n_0,
      O => aw_en_i_1_n_0
    );
aw_en_reg: unisim.vcomponents.FDSE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => aw_en_i_1_n_0,
      Q => aw_en_reg_n_0,
      S => p_0_in
    );
axi_arready_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => S_AXI_ARVALID,
      I1 => \^s_axi_arready\,
      O => axi_arready0
    );
axi_arready_reg: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => axi_arready0,
      Q => \^s_axi_arready\,
      R => p_0_in
    );
axi_awready_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => S_AXI_ARESETN,
      O => p_0_in
    );
axi_awready_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4000"
    )
        port map (
      I0 => \^s_axi_awready\,
      I1 => S_AXI_AWVALID,
      I2 => S_AXI_WVALID,
      I3 => aw_en_reg_n_0,
      O => axi_awready0
    );
axi_awready_reg: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => axi_awready0,
      Q => \^s_axi_awready\,
      R => p_0_in
    );
axi_bvalid_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55555555C0000000"
    )
        port map (
      I0 => S_AXI_BREADY,
      I1 => S_AXI_WVALID,
      I2 => S_AXI_AWVALID,
      I3 => \^s_axi_wready\,
      I4 => \^s_axi_awready\,
      I5 => \^s_axi_bvalid\,
      O => axi_bvalid_i_1_n_0
    );
axi_bvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => axi_bvalid_i_1_n_0,
      Q => \^s_axi_bvalid\,
      R => p_0_in
    );
\axi_rdata[31]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8F"
    )
        port map (
      I0 => \^axi_rvalid_reg_0\,
      I1 => S_AXI_RREADY,
      I2 => S_AXI_ARESETN,
      O => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata[31]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => \^s_axi_arready\,
      I1 => S_AXI_ARVALID,
      I2 => \^axi_rvalid_reg_0\,
      O => slv_reg_rden
    );
\axi_rdata_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(0),
      Q => S_AXI_RDATA(0),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(10),
      Q => S_AXI_RDATA(10),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(11),
      Q => S_AXI_RDATA(11),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(12),
      Q => S_AXI_RDATA(12),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(13),
      Q => S_AXI_RDATA(13),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(14),
      Q => S_AXI_RDATA(14),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(15),
      Q => S_AXI_RDATA(15),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(16),
      Q => S_AXI_RDATA(16),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(17),
      Q => S_AXI_RDATA(17),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(18),
      Q => S_AXI_RDATA(18),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(19),
      Q => S_AXI_RDATA(19),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(1),
      Q => S_AXI_RDATA(1),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(20),
      Q => S_AXI_RDATA(20),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(21),
      Q => S_AXI_RDATA(21),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(22),
      Q => S_AXI_RDATA(22),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(23),
      Q => S_AXI_RDATA(23),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(24),
      Q => S_AXI_RDATA(24),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(25),
      Q => S_AXI_RDATA(25),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(26),
      Q => S_AXI_RDATA(26),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(27),
      Q => S_AXI_RDATA(27),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(28),
      Q => S_AXI_RDATA(28),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(29),
      Q => S_AXI_RDATA(29),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(2),
      Q => S_AXI_RDATA(2),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(30),
      Q => S_AXI_RDATA(30),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(31),
      Q => S_AXI_RDATA(31),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(3),
      Q => S_AXI_RDATA(3),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(4),
      Q => S_AXI_RDATA(4),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(5),
      Q => S_AXI_RDATA(5),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(6),
      Q => S_AXI_RDATA(6),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(7),
      Q => S_AXI_RDATA(7),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(8),
      Q => S_AXI_RDATA(8),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => slv_reg_rden,
      D => clock_cnt_reg(9),
      Q => S_AXI_RDATA(9),
      R => \axi_rdata[31]_i_1_n_0\
    );
axi_rvalid_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7444"
    )
        port map (
      I0 => S_AXI_RREADY,
      I1 => \^axi_rvalid_reg_0\,
      I2 => S_AXI_ARVALID,
      I3 => \^s_axi_arready\,
      O => axi_rvalid_i_1_n_0
    );
axi_rvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => axi_rvalid_i_1_n_0,
      Q => \^axi_rvalid_reg_0\,
      R => p_0_in
    );
axi_wready_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0080"
    )
        port map (
      I0 => aw_en_reg_n_0,
      I1 => S_AXI_WVALID,
      I2 => S_AXI_AWVALID,
      I3 => \^s_axi_wready\,
      O => axi_wready0
    );
axi_wready_reg: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => axi_wready0,
      Q => \^s_axi_wready\,
      R => p_0_in
    );
\clock_cnt[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => S_AXI_ARESETN,
      I1 => timer_reg,
      O => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt[0]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => clock_cnt_reg(0),
      O => \clock_cnt[0]_i_3_n_0\
    );
\clock_cnt_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[0]_i_2_n_7\,
      Q => clock_cnt_reg(0),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[0]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \clock_cnt_reg[0]_i_2_n_0\,
      CO(2) => \clock_cnt_reg[0]_i_2_n_1\,
      CO(1) => \clock_cnt_reg[0]_i_2_n_2\,
      CO(0) => \clock_cnt_reg[0]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \clock_cnt_reg[0]_i_2_n_4\,
      O(2) => \clock_cnt_reg[0]_i_2_n_5\,
      O(1) => \clock_cnt_reg[0]_i_2_n_6\,
      O(0) => \clock_cnt_reg[0]_i_2_n_7\,
      S(3 downto 1) => clock_cnt_reg(3 downto 1),
      S(0) => \clock_cnt[0]_i_3_n_0\
    );
\clock_cnt_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[8]_i_1_n_5\,
      Q => clock_cnt_reg(10),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[8]_i_1_n_4\,
      Q => clock_cnt_reg(11),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[12]_i_1_n_7\,
      Q => clock_cnt_reg(12),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \clock_cnt_reg[8]_i_1_n_0\,
      CO(3) => \clock_cnt_reg[12]_i_1_n_0\,
      CO(2) => \clock_cnt_reg[12]_i_1_n_1\,
      CO(1) => \clock_cnt_reg[12]_i_1_n_2\,
      CO(0) => \clock_cnt_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \clock_cnt_reg[12]_i_1_n_4\,
      O(2) => \clock_cnt_reg[12]_i_1_n_5\,
      O(1) => \clock_cnt_reg[12]_i_1_n_6\,
      O(0) => \clock_cnt_reg[12]_i_1_n_7\,
      S(3 downto 0) => clock_cnt_reg(15 downto 12)
    );
\clock_cnt_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[12]_i_1_n_6\,
      Q => clock_cnt_reg(13),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[12]_i_1_n_5\,
      Q => clock_cnt_reg(14),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[12]_i_1_n_4\,
      Q => clock_cnt_reg(15),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[16]_i_1_n_7\,
      Q => clock_cnt_reg(16),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \clock_cnt_reg[12]_i_1_n_0\,
      CO(3) => \clock_cnt_reg[16]_i_1_n_0\,
      CO(2) => \clock_cnt_reg[16]_i_1_n_1\,
      CO(1) => \clock_cnt_reg[16]_i_1_n_2\,
      CO(0) => \clock_cnt_reg[16]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \clock_cnt_reg[16]_i_1_n_4\,
      O(2) => \clock_cnt_reg[16]_i_1_n_5\,
      O(1) => \clock_cnt_reg[16]_i_1_n_6\,
      O(0) => \clock_cnt_reg[16]_i_1_n_7\,
      S(3 downto 0) => clock_cnt_reg(19 downto 16)
    );
\clock_cnt_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[16]_i_1_n_6\,
      Q => clock_cnt_reg(17),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[16]_i_1_n_5\,
      Q => clock_cnt_reg(18),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[16]_i_1_n_4\,
      Q => clock_cnt_reg(19),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[0]_i_2_n_6\,
      Q => clock_cnt_reg(1),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[20]_i_1_n_7\,
      Q => clock_cnt_reg(20),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[20]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \clock_cnt_reg[16]_i_1_n_0\,
      CO(3) => \clock_cnt_reg[20]_i_1_n_0\,
      CO(2) => \clock_cnt_reg[20]_i_1_n_1\,
      CO(1) => \clock_cnt_reg[20]_i_1_n_2\,
      CO(0) => \clock_cnt_reg[20]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \clock_cnt_reg[20]_i_1_n_4\,
      O(2) => \clock_cnt_reg[20]_i_1_n_5\,
      O(1) => \clock_cnt_reg[20]_i_1_n_6\,
      O(0) => \clock_cnt_reg[20]_i_1_n_7\,
      S(3 downto 0) => clock_cnt_reg(23 downto 20)
    );
\clock_cnt_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[20]_i_1_n_6\,
      Q => clock_cnt_reg(21),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[20]_i_1_n_5\,
      Q => clock_cnt_reg(22),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[20]_i_1_n_4\,
      Q => clock_cnt_reg(23),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[24]_i_1_n_7\,
      Q => clock_cnt_reg(24),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[24]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \clock_cnt_reg[20]_i_1_n_0\,
      CO(3) => \clock_cnt_reg[24]_i_1_n_0\,
      CO(2) => \clock_cnt_reg[24]_i_1_n_1\,
      CO(1) => \clock_cnt_reg[24]_i_1_n_2\,
      CO(0) => \clock_cnt_reg[24]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \clock_cnt_reg[24]_i_1_n_4\,
      O(2) => \clock_cnt_reg[24]_i_1_n_5\,
      O(1) => \clock_cnt_reg[24]_i_1_n_6\,
      O(0) => \clock_cnt_reg[24]_i_1_n_7\,
      S(3 downto 0) => clock_cnt_reg(27 downto 24)
    );
\clock_cnt_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[24]_i_1_n_6\,
      Q => clock_cnt_reg(25),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[24]_i_1_n_5\,
      Q => clock_cnt_reg(26),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[24]_i_1_n_4\,
      Q => clock_cnt_reg(27),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[28]_i_1_n_7\,
      Q => clock_cnt_reg(28),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[28]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \clock_cnt_reg[24]_i_1_n_0\,
      CO(3) => \NLW_clock_cnt_reg[28]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \clock_cnt_reg[28]_i_1_n_1\,
      CO(1) => \clock_cnt_reg[28]_i_1_n_2\,
      CO(0) => \clock_cnt_reg[28]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \clock_cnt_reg[28]_i_1_n_4\,
      O(2) => \clock_cnt_reg[28]_i_1_n_5\,
      O(1) => \clock_cnt_reg[28]_i_1_n_6\,
      O(0) => \clock_cnt_reg[28]_i_1_n_7\,
      S(3 downto 0) => clock_cnt_reg(31 downto 28)
    );
\clock_cnt_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[28]_i_1_n_6\,
      Q => clock_cnt_reg(29),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[0]_i_2_n_5\,
      Q => clock_cnt_reg(2),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[28]_i_1_n_5\,
      Q => clock_cnt_reg(30),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[28]_i_1_n_4\,
      Q => clock_cnt_reg(31),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[0]_i_2_n_4\,
      Q => clock_cnt_reg(3),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[4]_i_1_n_7\,
      Q => clock_cnt_reg(4),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \clock_cnt_reg[0]_i_2_n_0\,
      CO(3) => \clock_cnt_reg[4]_i_1_n_0\,
      CO(2) => \clock_cnt_reg[4]_i_1_n_1\,
      CO(1) => \clock_cnt_reg[4]_i_1_n_2\,
      CO(0) => \clock_cnt_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \clock_cnt_reg[4]_i_1_n_4\,
      O(2) => \clock_cnt_reg[4]_i_1_n_5\,
      O(1) => \clock_cnt_reg[4]_i_1_n_6\,
      O(0) => \clock_cnt_reg[4]_i_1_n_7\,
      S(3 downto 0) => clock_cnt_reg(7 downto 4)
    );
\clock_cnt_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[4]_i_1_n_6\,
      Q => clock_cnt_reg(5),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[4]_i_1_n_5\,
      Q => clock_cnt_reg(6),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[4]_i_1_n_4\,
      Q => clock_cnt_reg(7),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[8]_i_1_n_7\,
      Q => clock_cnt_reg(8),
      R => \clock_cnt[0]_i_1_n_0\
    );
\clock_cnt_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \clock_cnt_reg[4]_i_1_n_0\,
      CO(3) => \clock_cnt_reg[8]_i_1_n_0\,
      CO(2) => \clock_cnt_reg[8]_i_1_n_1\,
      CO(1) => \clock_cnt_reg[8]_i_1_n_2\,
      CO(0) => \clock_cnt_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \clock_cnt_reg[8]_i_1_n_4\,
      O(2) => \clock_cnt_reg[8]_i_1_n_5\,
      O(1) => \clock_cnt_reg[8]_i_1_n_6\,
      O(0) => \clock_cnt_reg[8]_i_1_n_7\,
      S(3 downto 0) => clock_cnt_reg(11 downto 8)
    );
\clock_cnt_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => \clock_cnt_reg[8]_i_1_n_6\,
      Q => clock_cnt_reg(9),
      R => \clock_cnt[0]_i_1_n_0\
    );
slv_reg_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => slv_reg_i_2_n_0,
      I1 => slv_reg_i_3_n_0,
      I2 => slv_reg_i_4_n_0,
      I3 => slv_reg_i_5_n_0,
      I4 => slv_reg_i_6_n_0,
      I5 => slv_reg_i_7_n_0,
      O => slv_reg_i_1_n_0
    );
slv_reg_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => S_AXI_WDATA(31),
      I1 => S_AXI_ARESETN,
      I2 => S_AXI_WDATA(29),
      I3 => S_AXI_WDATA(30),
      I4 => \^s_axi_wready\,
      I5 => \^s_axi_awready\,
      O => slv_reg_i_2_n_0
    );
slv_reg_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => S_AXI_WDATA(19),
      I1 => S_AXI_WDATA(20),
      I2 => S_AXI_WDATA(17),
      I3 => S_AXI_WDATA(18),
      I4 => S_AXI_WDATA(22),
      I5 => S_AXI_WDATA(21),
      O => slv_reg_i_3_n_0
    );
slv_reg_i_4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4000000000000000"
    )
        port map (
      I0 => slv_reg_i_8_n_0,
      I1 => S_AXI_WDATA(3),
      I2 => S_AXI_WDATA(4),
      I3 => S_AXI_WDATA(0),
      I4 => S_AXI_WDATA(1),
      I5 => S_AXI_WDATA(2),
      O => slv_reg_i_4_n_0
    );
slv_reg_i_5: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => S_AXI_WDATA(25),
      I1 => S_AXI_WDATA(26),
      I2 => S_AXI_WDATA(23),
      I3 => S_AXI_WDATA(24),
      I4 => S_AXI_WDATA(28),
      I5 => S_AXI_WDATA(27),
      O => slv_reg_i_5_n_0
    );
slv_reg_i_6: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => S_AXI_WDATA(7),
      I1 => S_AXI_WDATA(8),
      I2 => S_AXI_WDATA(5),
      I3 => S_AXI_WDATA(6),
      I4 => S_AXI_WDATA(10),
      I5 => S_AXI_WDATA(9),
      O => slv_reg_i_6_n_0
    );
slv_reg_i_7: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => S_AXI_WDATA(13),
      I1 => S_AXI_WDATA(14),
      I2 => S_AXI_WDATA(11),
      I3 => S_AXI_WDATA(12),
      I4 => S_AXI_WDATA(16),
      I5 => S_AXI_WDATA(15),
      O => slv_reg_i_7_n_0
    );
slv_reg_i_8: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => S_AXI_WVALID,
      I1 => S_AXI_AWVALID,
      O => slv_reg_i_8_n_0
    );
slv_reg_reg: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => slv_reg_i_1_n_0,
      Q => slv_reg,
      R => '0'
    );
timer_reg_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F7F0"
    )
        port map (
      I0 => \^axi_rvalid_reg_0\,
      I1 => S_AXI_RREADY,
      I2 => slv_reg,
      I3 => timer_reg,
      O => timer_reg_i_1_n_0
    );
timer_reg_reg: unisim.vcomponents.FDRE
     port map (
      C => S_AXI_ACLK,
      CE => '1',
      D => timer_reg_i_1_n_0,
      Q => timer_reg,
      R => p_0_in
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  port (
    S_AXI_ACLK : in STD_LOGIC;
    S_AXI_ARESETN : in STD_LOGIC;
    S_AXI_AWADDR : in STD_LOGIC_VECTOR ( 10 downto 0 );
    S_AXI_AWPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_AWVALID : in STD_LOGIC;
    S_AXI_AWREADY : out STD_LOGIC;
    S_AXI_WDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_WSTRB : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_WVALID : in STD_LOGIC;
    S_AXI_WREADY : out STD_LOGIC;
    S_AXI_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_BVALID : out STD_LOGIC;
    S_AXI_BREADY : in STD_LOGIC;
    S_AXI_ARADDR : in STD_LOGIC_VECTOR ( 10 downto 0 );
    S_AXI_ARPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_ARVALID : in STD_LOGIC;
    S_AXI_ARREADY : out STD_LOGIC;
    S_AXI_RDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_RVALID : out STD_LOGIC;
    S_AXI_RREADY : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "design_1_NPU_AXI_SLAVE_S00_0_0,NPU_AXI_SLAVE_S00,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "NPU_AXI_SLAVE_S00,Vivado 2022.2";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  signal \<const0>\ : STD_LOGIC;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of S_AXI_ACLK : signal is "xilinx.com:signal:clock:1.0 S_AXI_ACLK CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of S_AXI_ACLK : signal is "XIL_INTERFACENAME S_AXI_ACLK, ASSOCIATED_BUSIF S_AXI, ASSOCIATED_RESET S_AXI_ARESETN, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_1_clk_out1, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of S_AXI_ARESETN : signal is "xilinx.com:signal:reset:1.0 S_AXI_ARESETN RST";
  attribute X_INTERFACE_PARAMETER of S_AXI_ARESETN : signal is "XIL_INTERFACENAME S_AXI_ARESETN, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of S_AXI_ARREADY : signal is "xilinx.com:interface:aximm:1.0 S_AXI ARREADY";
  attribute X_INTERFACE_INFO of S_AXI_ARVALID : signal is "xilinx.com:interface:aximm:1.0 S_AXI ARVALID";
  attribute X_INTERFACE_INFO of S_AXI_AWREADY : signal is "xilinx.com:interface:aximm:1.0 S_AXI AWREADY";
  attribute X_INTERFACE_INFO of S_AXI_AWVALID : signal is "xilinx.com:interface:aximm:1.0 S_AXI AWVALID";
  attribute X_INTERFACE_INFO of S_AXI_BREADY : signal is "xilinx.com:interface:aximm:1.0 S_AXI BREADY";
  attribute X_INTERFACE_INFO of S_AXI_BVALID : signal is "xilinx.com:interface:aximm:1.0 S_AXI BVALID";
  attribute X_INTERFACE_INFO of S_AXI_RREADY : signal is "xilinx.com:interface:aximm:1.0 S_AXI RREADY";
  attribute X_INTERFACE_PARAMETER of S_AXI_RREADY : signal is "XIL_INTERFACENAME S_AXI, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 50000000, ID_WIDTH 0, ADDR_WIDTH 11, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN /clk_wiz_1_clk_out1, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of S_AXI_RVALID : signal is "xilinx.com:interface:aximm:1.0 S_AXI RVALID";
  attribute X_INTERFACE_INFO of S_AXI_WREADY : signal is "xilinx.com:interface:aximm:1.0 S_AXI WREADY";
  attribute X_INTERFACE_INFO of S_AXI_WVALID : signal is "xilinx.com:interface:aximm:1.0 S_AXI WVALID";
  attribute X_INTERFACE_INFO of S_AXI_ARADDR : signal is "xilinx.com:interface:aximm:1.0 S_AXI ARADDR";
  attribute X_INTERFACE_INFO of S_AXI_ARPROT : signal is "xilinx.com:interface:aximm:1.0 S_AXI ARPROT";
  attribute X_INTERFACE_INFO of S_AXI_AWADDR : signal is "xilinx.com:interface:aximm:1.0 S_AXI AWADDR";
  attribute X_INTERFACE_INFO of S_AXI_AWPROT : signal is "xilinx.com:interface:aximm:1.0 S_AXI AWPROT";
  attribute X_INTERFACE_INFO of S_AXI_BRESP : signal is "xilinx.com:interface:aximm:1.0 S_AXI BRESP";
  attribute X_INTERFACE_INFO of S_AXI_RDATA : signal is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of S_AXI_RRESP : signal is "xilinx.com:interface:aximm:1.0 S_AXI RRESP";
  attribute X_INTERFACE_INFO of S_AXI_WDATA : signal is "xilinx.com:interface:aximm:1.0 S_AXI WDATA";
  attribute X_INTERFACE_INFO of S_AXI_WSTRB : signal is "xilinx.com:interface:aximm:1.0 S_AXI WSTRB";
begin
  S_AXI_BRESP(1) <= \<const0>\;
  S_AXI_BRESP(0) <= \<const0>\;
  S_AXI_RRESP(1) <= \<const0>\;
  S_AXI_RRESP(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_NPU_AXI_SLAVE_S00
     port map (
      S_AXI_ACLK => S_AXI_ACLK,
      S_AXI_ARESETN => S_AXI_ARESETN,
      S_AXI_ARREADY => S_AXI_ARREADY,
      S_AXI_ARVALID => S_AXI_ARVALID,
      S_AXI_AWREADY => S_AXI_AWREADY,
      S_AXI_AWVALID => S_AXI_AWVALID,
      S_AXI_BREADY => S_AXI_BREADY,
      S_AXI_BVALID => S_AXI_BVALID,
      S_AXI_RDATA(31 downto 0) => S_AXI_RDATA(31 downto 0),
      S_AXI_RREADY => S_AXI_RREADY,
      S_AXI_WDATA(31 downto 0) => S_AXI_WDATA(31 downto 0),
      S_AXI_WREADY => S_AXI_WREADY,
      S_AXI_WVALID => S_AXI_WVALID,
      axi_rvalid_reg_0 => S_AXI_RVALID
    );
end STRUCTURE;
