// Hand-maintained from the conversion at git 91b9b47 (second filing, 2026-11-10).
// Not regenerated: synth/convert_vhdl.sh refuses to overwrite this file.
// That conversion was legacy/rtl/top_system.vhd with patches/0001..0006 and 0010
// applied, by `ghdl --synth --std=08 --latches --out=verilog top_system`,
// from UATR_TDM commit c1fc108c68fad7cef11b884a3e889c5dd4281cc6 (GHDL 6.0.0).
// Hand edits, each marked [2nd filing] below (rtl_change_review.md, notes/decim24.md,
// notes/clkmon.md):
//   - three 8-channel decimators (u_decim_a/b/c, one per TDM line) between the
//     tdm16_merge outputs and packet_formatter: 24 channels at 24 kHz;
//   - clk_monitor (u_clkmon) and its four output ports clkmon_*.

module top_system
  (input  clk_24m576,
   input  rst_n,
   input  clk_50m_board,
   output adc_rst_n,
   output test_led,
   output debug_led_rx,
   output debug_led_tx,
   output en_15v,
   output en_48v,
   input  i2c_scl_i,
   output i2c_scl_o,
   output i2c_scl_oe,
   input  i2c_sda_i,
   output i2c_sda_o,
   output i2c_sda_oe,
   input  i2c2_scl_i,
   output i2c2_scl_o,
   output i2c2_scl_oe,
   input  i2c2_sda_i,
   output i2c2_sda_o,
   output i2c2_sda_oe,
   output bclk_out,
   output lrclk_out,
   input  sdata_in_A,
   input  sdata_in_B,
   input  sdata_in_C,
   output phy_rst_n,
   input  rmii_ref_clk,
   output rmii_tx_en,
   output [1:0] rmii_txd,
   input  rmii_crs_dv,
   input  [1:0] rmii_rxd,
   output eth_mdc,
   input  eth_mdio_i,
   output eth_mdio_o,
   output eth_mdio_oe,
   output buffer_state,
   // [2nd filing] clock monitor, all four driven by u_clkmon
   output clkmon_audio_ok,
   output clkmon_rmii_ok,
   output clkmon_board_ok,
   output clkmon_rosc_div);
  wire clk_18m;
  wire pll_locked;
  wire sys_rst;
  wire sys_rst_n;
  wire [1:0] rst_sync_a;
  wire [1:0] rst_sync_r;
  wire [1:0] rst_sync_b;
  wire sys_rst_a;
  wire sys_rst_r;
  wire sys_rst_b;
  wire sys_rst_r_n;
  reg [25:0] clk_div;
  reg [21:0] phy_rst_cnt;
  reg phy_rst_n_int;
  reg [26:0] adc_rst_cnt;
  reg adc_rst_n_int;
  reg [26:0] pwr_cnt;
  reg en_15v_int;
  reg en_48v_int;
  reg [7:0] udp_flags_int;
  reg en_48v_drv;
  wire en48_permit;
  wire ph_wd_gate;
  reg [1:0] active_tx;
  wire lrclk_int;
  wire [191:0] ch_data_a_int;
  wire [191:0] ch_data_b_int;
  wire [383:0] tdm16_out_int;
  wire tdm16_val_int;
  wire [191:0] ch_data_c_int;
  wire [383:0] merge_c_out;
  wire [575:0] fmt_data;
  // [2nd filing] decimator outputs, see u_decim_a/b/c
  wire [191:0] dec_a_out, dec_b_out, dec_c_out;
  wire dec_a_valid, dec_b_valid, dec_c_valid;
  wire fmt_valid;
  wire packet_ready_int;
  wire fifo_wr_en_int;
  wire [7:0] fifo_wr_data_int;
  wire fifo_rd_en_int;
  wire [7:0] fifo_rd_data_int;
  (* keep=1'b1 *) wire [7:0] rx_data_int;
  (* keep=1'b1 *) wire rx_valid_int;
  wire rx_end_int;
  (* keep=1'b1 *) wire rx_error_int;
  wire udp_tx_start_int;
  wire [7:0] udp_tx_data_int;
  wire udp_tx_ready_int;
  wire arp_tx_req_int;
  wire [7:0] arp_tx_data_int;
  wire arp_tx_ready_int;
  wire tx_start_int;
  wire [7:0] tx_data_int;
  wire tx_ready_int;
  wire tx_busy_int;
  wire i2c_ena_int;
  wire [6:0] i2c_addr_int;
  wire [7:0] i2c_reg_addr_int;
  wire [7:0] i2c_data_wr_int;
  wire i2c_busy_int;
  wire i2c_ack_err_int;
  wire i2c_stuck_int;
  wire i2c_scl_stuck;
  wire i2c_sda_stuck;
  wire i2c_rd_mode_int;
  wire m_scl_o;
  wire m_sda_o;
  wire m_scl_i;
  wire m_sda_i;
  wire scl_i_meta;
  wire scl_i_sync;
  wire sda_i_meta;
  wire sda_i_sync;
  wire i2c_scl_drv_ok;
  wire i2c_sda_drv_ok;
  wire i2c_st_done;
  wire i2c_recovered;
  wire b2_ena;
  wire b2_busy;
  wire b2_ack_err;
  wire b2_rd_mode;
  wire b2_probe;
  wire b2_nack;
  wire [6:0] b2_addr;
  wire [7:0] b2_reg_addr;
  wire [7:0] b2_data_wr;
  wire [7:0] b2_data_rd;
  wire b2_scl_o;
  wire b2_sda_o;
  wire b2_scl_meta;
  wire b2_scl_sync;
  wire b2_sda_meta;
  wire b2_sda_sync;
  wire [7:0] dbg_status2_int;
  reg [7:0] dbgt_meta;
  reg [7:0] dbgt_sync;
  reg [7:0] dbgu_meta;
  reg [7:0] dbgu_sync;
  reg [7:0] dbgv_meta;
  reg [7:0] dbgv_sync;
  wire i2c_probe_int;
  wire i2c_addr_nack_int;
  wire [7:0] dbg_scan_cnt_int;
  wire [7:0] dbg_scan_addr_int;
  wire [7:0] dbg_scan_mask_int;
  wire [7:0] dbg_vfy_mask_int;
  reg [7:0] dbgx_meta;
  reg [7:0] dbgx_sync;
  reg [7:0] dbgw_meta;
  reg [7:0] dbgw_sync;
  reg sd_a_f;
  reg sd_b_f;
  reg sd_a_d;
  reg sd_b_d;
  reg [7:0] act_a;
  reg [7:0] act_b;
  reg [7:0] act_a_l;
  reg [7:0] act_b_l;
  reg [7:0] slot_cnt;
  reg lr_d;
  reg pll_lock_s1;
  reg pll_lock_s2;
  reg pll_lock_d;
  reg [7:0] pll_drop;
  reg pll_ever_lost;
  reg rst_ever;
  reg rst_meta;
  reg rst_sync;
  reg pll_lost_meta;
  reg pll_lost_sync;
  reg [7:0] dbgy_meta;
  reg [7:0] dbgy_sync;
  reg [7:0] dbgz_meta;
  reg [7:0] dbgz_sync;
  reg rst_n_d;
  reg rst_seen;
  reg [7:0] rst_drop;
  wire [7:0] dbg_ot_int;
  wire [7:0] dbg_health_int;
  reg [15:0] act_win;
  wire [7:0] i2c_data_rd_int;
  wire adc_pll_lock_int;
  wire adc_cfg_ok_int;
  reg [7:0] dbgs_meta;
  reg [7:0] dbgs_sync;
  wire boot_done_int;
  wire [7:0] dbg_status_int;
  wire i2c_fault_int;
  reg udp_rx_req_int;
  wire udp_rx_ack_int;
  reg [1:0] udp_adc_sel_int;
  reg [1:0] udp_ch_sel_int;
  reg [7:0] udp_gain_int;
  reg [47:0] pc_mac_r;
  wire [47:0] arp_learn_mac;
  wire arp_learn_val;
  wire sdata_b_sel;
  reg lrclk_test;
  reg [25:0] lrclk_div;
  localparam n90 = 1'b0;
  localparam n91 = 1'b0;
  localparam n92 = 1'b0;
  wire n94;
  wire n95;
  wire [25:0] n100;
  wire n103;
  wire n104;
  wire n105;
  wire n106;
  wire n107;
  wire n138;
  wire n141;
  localparam n143 = 1'b0;
  wire n145;
  wire n147;
  wire n149;
  wire n150;
  localparam n152 = 1'b0;
  wire n154;
  wire n156;
  wire n158;
  wire n159;
  wire n178;
  wire n179;
  localparam n180 = 1'b0;
  wire n182;
  wire n183;
  localparam n185 = 1'b0;
  wire n187;
  wire n188;
  wire n215;
  wire n216;
  wire [7:0] n218;
  wire [7:0] n220;
  wire n222;
  wire [15:0] n224;
  wire n225;
  wire [2:0] n226;
  wire [7:0] n231;
  wire n232;
  wire [2:0] n233;
  wire [7:0] n238;
  wire [7:0] n240;
  wire [7:0] n242;
  wire [15:0] n246;
  wire [1:0] n258;
  wire n259;
  wire [2:0] n260;
  wire [3:0] n261;
  wire [4:0] n262;
  wire [5:0] n263;
  wire [6:0] n264;
  wire [7:0] n265;
  wire [1:0] n267;
  wire [2:0] n268;
  wire [3:0] n269;
  wire [4:0] n270;
  wire [5:0] n271;
  wire [6:0] n272;
  wire [7:0] n273;
  wire n274;
  wire n275;
  wire n279;
  wire [1:0] n281;
  wire n289;
  wire [1:0] n291;
  wire n299;
  wire [1:0] n301;
  wire n306;
  wire n307;
  wire n308;
  wire n309;
  wire n310;
  wire n311;
  wire n312;
  wire n317;
  wire [21:0] n319;
  wire [21:0] n320;
  wire n323;
  wire [21:0] n325;
  wire n327;
  wire n335;
  wire [26:0] n337;
  wire [26:0] n338;
  wire n341;
  wire [26:0] n343;
  wire n345;
  wire n352;
  wire n353;
  wire n355;
  wire n356;
  wire [7:0] n358;
  wire n362;
  wire n364;
  wire n365;
  wire [7:0] n367;
  wire n369;
  wire [7:0] n370;
  wire n371;
  wire [7:0] n374;
  wire n389;
  wire [26:0] n391;
  wire [26:0] n392;
  wire n394;
  wire n396;
  wire n398;
  wire n400;
  wire [26:0] n402;
  wire n404;
  wire n406;
  wire n413;
  wire n446;
  wire n448;
  wire n449;
  wire n450;
  wire n451;
  wire n453;
  wire [25:0] n458;
  wire n461;
  wire n463;
  wire n468;
  wire n469;
  wire [1:0] n471;
  wire [1:0] n473;
  wire [1:0] n474;
  wire n476;
  wire n477;
  wire n478;
  wire n480;
  wire n481;
  wire n482;
  wire [1:0] n484;
  wire [1:0] n486;
  wire [1:0] n487;
  wire [1:0] n489;
  wire n493;
  wire n494;
  wire n496;
  wire n497;
  wire n500;
  wire [7:0] n501;
  wire n503;
  wire [7:0] n504;
  wire n507;
  wire n508;
  wire n511;
  wire n512;
  wire u_master_n515;
  wire \u_master.bclk_out ;
  wire n520;
  wire [191:0] u_rx_a_n521;
  wire [191:0] u_rx_b_n524;
  wire [191:0] u_rx_c_n527;
  wire [383:0] u_merge_n530;
  wire u_merge_n531;
  localparam [191:0] n536 = 192'b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  wire [383:0] u_merge_c_n537;
  wire \u_merge_c.tdm16_valid ;
  wire [191:0] n542;
  wire [575:0] n543;
  wire u_fmt_n544;
  wire [7:0] u_fmt_n545;
  wire u_fmt_n546;
  wire \u_fifo.rdempty ;
  wire \u_fifo.wrfull ;
  wire [7:0] u_rmii_rx_n554;
  wire u_rmii_rx_n555;
  wire u_rmii_rx_n556;
  wire u_rmii_rx_n557;
  localparam [47:0] n566 = 48'b110111101010110110111110111011110000000000000001;
  localparam [31:0] n567 = 32'b11000000101010000000001101100101;
  localparam [31:0] n568 = 32'b11000000101010000000001100001010;
  localparam [15:0] n569 = 16'b0001001110001101;
  wire u_udp_n570;
  wire u_udp_n571;
  wire [7:0] u_udp_n572;
  wire [47:0] n587;
  wire [47:0] n589;
  wire [47:0] u_arp_n592;
  wire u_arp_n593;
  wire u_arp_n594;
  wire [7:0] u_arp_n595;
  wire u_rmii_n604;
  wire u_rmii_n605;
  wire u_rmii_n606;
  wire [1:0] u_rmii_n607;
  wire [7:0] u_i2c_master_n616;
  wire u_i2c_master_n617;
  wire u_i2c_master_n618;
  wire u_i2c_master_n619;
  wire u_i2c_master_n620;
  wire u_i2c_master_n621;
  wire u_i2c_master_n622;
  wire u_i2c_master_n623;
  wire u_i2c_master_n624;
  wire u_i2c_master_n625;
  wire u_i2c_master_n626;
  wire u_i2c_master_n627;
  wire u_i2c_master_n628;
  wire u_adau_sequencer_n655;
  wire u_adau_sequencer_n656;
  wire u_adau_sequencer_n657;
  wire [6:0] u_adau_sequencer_n658;
  wire [7:0] u_adau_sequencer_n659;
  wire [7:0] u_adau_sequencer_n660;
  wire u_adau_sequencer_n661;
  wire u_adau_sequencer_n662;
  wire u_adau_sequencer_n663;
  wire u_adau_sequencer_n664;
  wire u_adau_sequencer_n665;
  wire [7:0] u_adau_sequencer_n668;
  wire [7:0] u_adau_sequencer_n669;
  wire [7:0] u_adau_sequencer_n670;
  wire [7:0] u_adau_sequencer_n671;
  wire [7:0] u_adau_sequencer_n672;
  wire [7:0] u_adau_sequencer_n673;
  wire [7:0] \u_adau_sequencer.dbg_rd_pll ;
  wire [7:0] \u_adau_sequencer.dbg_rd_sai ;
  wire n715;
  wire [1:0] n716;
  wire [2:0] n717;
  wire [4:0] n718;
  wire [7:0] n719;
  wire n720;
  wire [1:0] n721;
  wire [5:0] n722;
  wire [7:0] n723;
  wire [7:0] u_i2c_master_2_n749;
  wire u_i2c_master_2_n750;
  wire u_i2c_master_2_n751;
  wire u_i2c_master_2_n752;
  wire u_i2c_master_2_n760;
  wire u_i2c_master_2_n761;
  wire \u_i2c_master_2.bus_stuck ;
  wire \u_i2c_master_2.scl_stuck ;
  wire \u_i2c_master_2.sda_stuck ;
  wire \u_i2c_master_2.scl_drv_ok ;
  wire \u_i2c_master_2.sda_drv_ok ;
  wire \u_i2c_master_2.selftest_done ;
  wire \u_i2c_master_2.recovered ;
  localparam n782 = 1'b0;
  localparam [1:0] n784 = 2'b00;
  localparam [1:0] n785 = 2'b00;
  localparam [7:0] n786 = 8'b00000000;
  wire u_adau_sequencer_2_n787;
  wire [6:0] u_adau_sequencer_2_n788;
  wire [7:0] u_adau_sequencer_2_n789;
  wire [7:0] u_adau_sequencer_2_n790;
  wire u_adau_sequencer_2_n791;
  wire u_adau_sequencer_2_n792;
  wire \u_adau_sequencer_2.boot_done ;
  wire \u_adau_sequencer_2.udp_ack ;
  wire \u_adau_sequencer_2.i2c_fault ;
  wire \u_adau_sequencer_2.adc_pll_lock ;
  wire \u_adau_sequencer_2.adc_cfg_ok ;
  wire [7:0] \u_adau_sequencer_2.dbg_rd_pll ;
  wire [7:0] \u_adau_sequencer_2.dbg_rd_sai ;
  wire [7:0] \u_adau_sequencer_2.dbg_scan_cnt ;
  wire [7:0] \u_adau_sequencer_2.dbg_scan_addr ;
  wire [7:0] \u_adau_sequencer_2.dbg_scan_mask ;
  wire [7:0] \u_adau_sequencer_2.dbg_ot ;
  wire [7:0] \u_adau_sequencer_2.dbg_health ;
  wire [7:0] \u_adau_sequencer_2.dbg_vfy_mask ;
  wire u_udp_rx_n829;
  wire [1:0] u_udp_rx_n830;
  wire [1:0] u_udp_rx_n831;
  wire [7:0] u_udp_rx_n832;
  wire [7:0] u_udp_rx_n833;
  wire \u_udp_rx.udp_flags_wr ;
  reg [1:0] n847;
  reg [1:0] n848;
  reg [1:0] n849;
  reg [25:0] n850;
  reg [21:0] n851;
  reg n852;
  reg [26:0] n853;
  reg n854;
  reg [26:0] n855;
  reg n856;
  reg n857;
  reg [1:0] n858;
  reg n859;
  reg n860;
  reg n861;
  reg n862;
  reg n863;
  reg n864;
  reg n865;
  reg n866;
  reg [7:0] n867;
  reg [7:0] n868;
  reg [7:0] n869;
  reg [7:0] n870;
  reg [7:0] n871;
  reg [7:0] n872;
  reg [7:0] n873;
  reg [7:0] n874;
  reg [7:0] n875;
  reg [7:0] n876;
  reg n877;
  reg n878;
  reg n879;
  reg n880;
  reg [7:0] n881;
  reg [7:0] n882;
  wire [7:0] n883;
  reg [7:0] n884;
  wire [7:0] n885;
  reg [7:0] n886;
  reg [7:0] n887;
  reg n888;
  reg n889;
  reg n890;
  reg n891;
  wire [7:0] n892;
  reg [7:0] n893;
  wire n894;
  reg n895;
  reg n896;
  reg n897;
  reg n898;
  reg n899;
  reg n900;
  reg [7:0] n901;
  reg [7:0] n902;
  reg [7:0] n903;
  reg [7:0] n904;
  reg n905;
  wire n906;
  reg n907;
  reg [7:0] n908;
  reg [15:0] n909;
  reg [7:0] n910;
  reg [7:0] n911;
  reg [47:0] n912;
  reg [25:0] n913;
  wire n914;
  wire n915;
  wire n916;
  wire n917;
  wire n918;
  wire n919;
  wire n920;
  wire n921;
  wire n922;
  wire n923;
  wire n924;
  wire n925;
  wire n926;
  wire n927;
  wire n928;
  wire n929;
  wire n930;
  wire n931;
  wire n932;
  wire n933;
  wire n934;
  wire n935;
  wire n936;
  wire n937;
  wire n938;
  wire n939;
  wire n940;
  wire n941;
  wire n942;
  wire n943;
  wire n944;
  wire n945;
  wire n946;
  wire n947;
  wire [7:0] n948;
  wire n949;
  wire n950;
  wire n951;
  wire n952;
  wire n953;
  wire n954;
  wire n955;
  wire n956;
  wire n957;
  wire n958;
  wire n959;
  wire n960;
  wire n961;
  wire n962;
  wire n963;
  wire n964;
  wire n965;
  wire n966;
  wire n967;
  wire n968;
  wire n969;
  wire n970;
  wire n971;
  wire n972;
  wire n973;
  wire n974;
  wire n975;
  wire n976;
  wire n977;
  wire n978;
  wire n979;
  wire n980;
  wire n981;
  wire n982;
  wire [7:0] n983;
  assign adc_rst_n = adc_rst_n_int; //(module output)
  assign test_led = n104; //(module output)
  assign debug_led_rx = n138; //(module output)
  assign debug_led_tx = n141; //(module output)
  assign en_15v = en_15v_int; //(module output)
  assign en_48v = en_48v_drv; //(module output)
  assign i2c_scl_o = n143; //(module output)
  assign i2c_scl_oe = n150; //(module output)
  assign i2c_sda_o = n152; //(module output)
  assign i2c_sda_oe = n159; //(module output)
  assign i2c2_scl_o = n180; //(module output)
  assign i2c2_scl_oe = n183; //(module output)
  assign i2c2_sda_o = n185; //(module output)
  assign i2c2_sda_oe = n188; //(module output)
  assign bclk_out = n453; //(module output)
  assign lrclk_out = n463; //(module output)
  assign phy_rst_n = phy_rst_n_int; //(module output)
  assign rmii_tx_en = u_rmii_n606; //(module output)
  assign rmii_txd = u_rmii_n607; //(module output)
  assign eth_mdc = n90; //(module output)
  assign eth_mdio_o = n91; //(module output)
  assign eth_mdio_oe = n92; //(module output)
  assign buffer_state = n94; //(module output)
  /*# top_asic.vhd:369:12 */
  assign clk_18m = clk_24m576; // (signal)
  /*# top_asic.vhd:370:12 */
  assign pll_locked = rst_n; // (signal)
  /*# top_asic.vhd:371:12 */
  assign sys_rst = n274; // (signal)
  /*# top_asic.vhd:372:12 */
  assign sys_rst_n = n275; // (signal)
  /*# top_asic.vhd:379:12 */
  assign rst_sync_a = n847; // (signal)
  /*# top_asic.vhd:380:12 */
  assign rst_sync_r = n848; // (signal)
  /*# top_asic.vhd:381:12 */
  assign rst_sync_b = n849; // (signal)
  /*# top_asic.vhd:382:12 */
  assign sys_rst_a = n307; // (signal)
  /*# top_asic.vhd:383:12 */
  assign sys_rst_r = n309; // (signal)
  /*# top_asic.vhd:384:12 */
  assign sys_rst_b = n311; // (signal)
  /*# top_asic.vhd:385:12 */
  assign sys_rst_r_n = n312; // (signal)
  /*# top_asic.vhd:388:12 */
  always @*
    clk_div = n850; // (isignal)
  initial
    clk_div = 26'b00000000000000000000000000;
  /*# top_asic.vhd:393:12 */
  always @*
    phy_rst_cnt = n851; // (isignal)
  initial
    phy_rst_cnt = 22'b0000000000000000000000;
  /*# top_asic.vhd:394:12 */
  always @*
    phy_rst_n_int = n852; // (isignal)
  initial
    phy_rst_n_int = 1'b0;
  /*# top_asic.vhd:397:12 */
  always @*
    adc_rst_cnt = n853; // (isignal)
  initial
    adc_rst_cnt = 27'b000000000000000000000000000;
  /*# top_asic.vhd:398:12 */
  always @*
    adc_rst_n_int = n854; // (isignal)
  initial
    adc_rst_n_int = 1'b0;
  /*# top_asic.vhd:401:12 */
  always @*
    pwr_cnt = n855; // (isignal)
  initial
    pwr_cnt = 27'b000000000000000000000000000;
  /*# top_asic.vhd:402:12 */
  always @*
    en_15v_int = n856; // (isignal)
  initial
    en_15v_int = 1'b0;
  /*# top_asic.vhd:403:12 */
  always @*
    en_48v_int = n857; // (isignal)
  initial
    en_48v_int = 1'b0;
  /*# top_asic.vhd:404:12 */
  always @*
    udp_flags_int = u_udp_rx_n833; // (isignal)
  initial
    udp_flags_int = 8'b00000000;
  /*# top_asic.vhd:408:12 */
  always @*
    en_48v_drv = n451; // (isignal)
  initial
    en_48v_drv = 1'b0;
  /*# top_asic.vhd:409:12 */
  assign en48_permit = n413; // (signal)
  /*# top_asic.vhd:416:12 */
  assign ph_wd_gate = n446; // (signal)
  /*# top_asic.vhd:419:12 */
  always @*
    active_tx = n858; // (isignal)
  initial
    active_tx = 2'b00;
  /*# top_asic.vhd:433:12 */
  assign lrclk_int = u_master_n515; // (signal)
  /*# top_asic.vhd:434:12 */
  assign ch_data_a_int = u_rx_a_n521; // (signal)
  /*# top_asic.vhd:435:12 */
  assign ch_data_b_int = u_rx_b_n524; // (signal)
  /*# top_asic.vhd:436:12 */
  assign tdm16_out_int = u_merge_n530; // (signal)
  /*# top_asic.vhd:437:12 */
  assign tdm16_val_int = u_merge_n531; // (signal)
  /*# top_asic.vhd:442:12 */
  assign ch_data_c_int = u_rx_c_n527; // (signal)
  /*# top_asic.vhd:443:12 */
  assign merge_c_out = u_merge_c_n537; // (signal)
  /*# top_asic.vhd:446:12 */
  // [2nd filing] decimated: was n543 = {tdm16_out_int, merge_c_out[383:192]}
assign fmt_data = {dec_a_out, dec_b_out, dec_c_out};
  /*# top_asic.vhd:447:12 */
  // [2nd filing] the three decimators share reset and strobe and run in
// lockstep, so u_decim_a's valid_out marks all three outputs.
assign fmt_valid = dec_a_valid;
  /*# top_asic.vhd:450:12 */
  assign packet_ready_int = u_fmt_n546; // (signal)
  /*# top_asic.vhd:451:12 */
  assign fifo_wr_en_int = u_fmt_n544; // (signal)
  /*# top_asic.vhd:452:12 */
  assign fifo_wr_data_int = u_fmt_n545; // (signal)
  /*# top_asic.vhd:453:12 */
  assign fifo_rd_en_int = u_udp_n570; // (signal)
  /*# top_asic.vhd:457:12 */
  assign rx_data_int = u_rmii_rx_n554; // (signal)
  /*# top_asic.vhd:458:12 */
  assign rx_valid_int = u_rmii_rx_n555; // (signal)
  /*# top_asic.vhd:459:12 */
  assign rx_end_int = u_rmii_rx_n556; // (signal)
  /*# top_asic.vhd:460:12 */
  assign rx_error_int = u_rmii_rx_n557; // (signal)
  /*# top_asic.vhd:463:12 */
  assign udp_tx_start_int = u_udp_n571; // (signal)
  /*# top_asic.vhd:464:12 */
  assign udp_tx_data_int = u_udp_n572; // (signal)
  /*# top_asic.vhd:465:12 */
  assign udp_tx_ready_int = n512; // (signal)
  /*# top_asic.vhd:468:12 */
  assign arp_tx_req_int = u_arp_n594; // (signal)
  /*# top_asic.vhd:469:12 */
  assign arp_tx_data_int = u_arp_n595; // (signal)
  /*# top_asic.vhd:470:12 */
  assign arp_tx_ready_int = n508; // (signal)
  /*# top_asic.vhd:473:12 */
  assign tx_start_int = n494; // (signal)
  /*# top_asic.vhd:474:12 */
  assign tx_data_int = n501; // (signal)
  /*# top_asic.vhd:475:12 */
  assign tx_ready_int = u_rmii_n604; // (signal)
  /*# top_asic.vhd:476:12 */
  assign tx_busy_int = u_rmii_n605; // (signal)
  /*# top_asic.vhd:479:12 */
  assign i2c_ena_int = u_adau_sequencer_n657; // (signal)
  /*# top_asic.vhd:480:12 */
  assign i2c_addr_int = u_adau_sequencer_n658; // (signal)
  /*# top_asic.vhd:481:12 */
  assign i2c_reg_addr_int = u_adau_sequencer_n659; // (signal)
  /*# top_asic.vhd:482:12 */
  assign i2c_data_wr_int = u_adau_sequencer_n660; // (signal)
  /*# top_asic.vhd:483:12 */
  assign i2c_busy_int = u_i2c_master_n617; // (signal)
  /*# top_asic.vhd:484:12 */
  assign i2c_ack_err_int = u_i2c_master_n618; // (signal)
  /*# top_asic.vhd:485:12 */
  assign i2c_stuck_int = u_i2c_master_n620; // (signal)
  /*# top_asic.vhd:486:12 */
  assign i2c_scl_stuck = u_i2c_master_n621; // (signal)
  /*# top_asic.vhd:487:12 */
  assign i2c_sda_stuck = u_i2c_master_n622; // (signal)
  /*# top_asic.vhd:488:12 */
  assign i2c_rd_mode_int = u_adau_sequencer_n661; // (signal)
  /*# top_asic.vhd:489:12 */
  assign m_scl_o = u_i2c_master_n627; // (signal)
  /*# top_asic.vhd:489:21 */
  assign m_sda_o = u_i2c_master_n628; // (signal)
  /*# top_asic.vhd:489:30 */
  assign m_scl_i = n178; // (signal)
  /*# top_asic.vhd:489:39 */
  assign m_sda_i = n179; // (signal)
  /*# top_asic.vhd:496:12 */
  assign scl_i_meta = n859; // (signal)
  /*# top_asic.vhd:496:24 */
  assign scl_i_sync = n860; // (signal)
  /*# top_asic.vhd:497:12 */
  assign sda_i_meta = n861; // (signal)
  /*# top_asic.vhd:497:24 */
  assign sda_i_sync = n862; // (signal)
  /*# top_asic.vhd:498:12 */
  assign i2c_scl_drv_ok = u_i2c_master_n623; // (signal)
  /*# top_asic.vhd:498:28 */
  assign i2c_sda_drv_ok = u_i2c_master_n624; // (signal)
  /*# top_asic.vhd:498:44 */
  assign i2c_st_done = u_i2c_master_n625; // (signal)
  /*# top_asic.vhd:499:12 */
  assign i2c_recovered = u_i2c_master_n626; // (signal)
  /*# top_asic.vhd:502:12 */
  assign b2_ena = u_adau_sequencer_2_n787; // (signal)
  /*# top_asic.vhd:502:20 */
  assign b2_busy = u_i2c_master_2_n750; // (signal)
  /*# top_asic.vhd:502:29 */
  assign b2_ack_err = u_i2c_master_2_n751; // (signal)
  /*# top_asic.vhd:502:41 */
  assign b2_rd_mode = u_adau_sequencer_2_n791; // (signal)
  /*# top_asic.vhd:502:53 */
  assign b2_probe = u_adau_sequencer_2_n792; // (signal)
  /*# top_asic.vhd:502:63 */
  assign b2_nack = u_i2c_master_2_n752; // (signal)
  /*# top_asic.vhd:503:12 */
  assign b2_addr = u_adau_sequencer_2_n788; // (signal)
  /*# top_asic.vhd:504:12 */
  assign b2_reg_addr = u_adau_sequencer_2_n789; // (signal)
  /*# top_asic.vhd:505:12 */
  assign b2_data_wr = u_adau_sequencer_2_n790; // (signal)
  /*# top_asic.vhd:506:12 */
  assign b2_data_rd = u_i2c_master_2_n749; // (signal)
  /*# top_asic.vhd:507:12 */
  assign b2_scl_o = u_i2c_master_2_n760; // (signal)
  /*# top_asic.vhd:507:22 */
  assign b2_sda_o = u_i2c_master_2_n761; // (signal)
  /*# top_asic.vhd:508:12 */
  assign b2_scl_meta = n863; // (signal)
  /*# top_asic.vhd:508:25 */
  assign b2_scl_sync = n864; // (signal)
  /*# top_asic.vhd:509:12 */
  assign b2_sda_meta = n865; // (signal)
  /*# top_asic.vhd:509:25 */
  assign b2_sda_sync = n866; // (signal)
  /*# top_asic.vhd:510:12 */
  assign dbg_status2_int = n265; // (signal)
  /*# top_asic.vhd:511:12 */
  always @*
    dbgt_meta = n867; // (isignal)
  initial
    dbgt_meta = 8'b00000000;
  /*# top_asic.vhd:511:23 */
  always @*
    dbgt_sync = n868; // (isignal)
  initial
    dbgt_sync = 8'b00000000;
  /*# top_asic.vhd:512:12 */
  always @*
    dbgu_meta = n869; // (isignal)
  initial
    dbgu_meta = 8'b00000000;
  /*# top_asic.vhd:512:23 */
  always @*
    dbgu_sync = n870; // (isignal)
  initial
    dbgu_sync = 8'b00000000;
  /*# top_asic.vhd:513:12 */
  always @*
    dbgv_meta = n871; // (isignal)
  initial
    dbgv_meta = 8'b00000000;
  /*# top_asic.vhd:513:23 */
  always @*
    dbgv_sync = n872; // (isignal)
  initial
    dbgv_sync = 8'b00000000;
  /*# top_asic.vhd:514:12 */
  assign i2c_probe_int = u_adau_sequencer_n662; // (signal)
  /*# top_asic.vhd:514:27 */
  assign i2c_addr_nack_int = u_i2c_master_n619; // (signal)
  /*# top_asic.vhd:515:12 */
  assign dbg_scan_cnt_int = u_adau_sequencer_n668; // (signal)
  /*# top_asic.vhd:515:30 */
  assign dbg_scan_addr_int = u_adau_sequencer_n669; // (signal)
  /*# top_asic.vhd:516:12 */
  assign dbg_scan_mask_int = u_adau_sequencer_n670; // (signal)
  /*# top_asic.vhd:517:12 */
  assign dbg_vfy_mask_int = u_adau_sequencer_n673; // (signal)
  /*# top_asic.vhd:518:12 */
  always @*
    dbgx_meta = n873; // (isignal)
  initial
    dbgx_meta = 8'b00000000;
  /*# top_asic.vhd:518:23 */
  always @*
    dbgx_sync = n874; // (isignal)
  initial
    dbgx_sync = 8'b00000000;
  /*# top_asic.vhd:519:12 */
  always @*
    dbgw_meta = n875; // (isignal)
  initial
    dbgw_meta = 8'b00000000;
  /*# top_asic.vhd:519:23 */
  always @*
    dbgw_sync = n876; // (isignal)
  initial
    dbgw_sync = 8'b00000000;
  /*# top_asic.vhd:534:12 */
  always @*
    sd_a_f = n877; // (isignal)
  initial
    sd_a_f = 1'b0;
  /*# top_asic.vhd:534:20 */
  always @*
    sd_b_f = n878; // (isignal)
  initial
    sd_b_f = 1'b0;
  /*# top_asic.vhd:535:12 */
  always @*
    sd_a_d = n879; // (isignal)
  initial
    sd_a_d = 1'b0;
  /*# top_asic.vhd:535:20 */
  always @*
    sd_b_d = n880; // (isignal)
  initial
    sd_b_d = 1'b0;
  /*# top_asic.vhd:538:12 */
  always @*
    act_a = n881; // (isignal)
  initial
    act_a = 8'b00000000;
  /*# top_asic.vhd:538:19 */
  always @*
    act_b = n882; // (isignal)
  initial
    act_b = 8'b00000000;
  /*# top_asic.vhd:539:12 */
  always @*
    act_a_l = n884; // (isignal)
  initial
    act_a_l = 8'b00000000;
  /*# top_asic.vhd:539:21 */
  always @*
    act_b_l = n886; // (isignal)
  initial
    act_b_l = 8'b00000000;
  /*# top_asic.vhd:541:12 */
  always @*
    slot_cnt = n887; // (isignal)
  initial
    slot_cnt = 8'b00000000;
  /*# top_asic.vhd:542:12 */
  always @*
    lr_d = n888; // (isignal)
  initial
    lr_d = 1'b0;
  /*# top_asic.vhd:558:12 */
  always @*
    pll_lock_s1 = n889; // (isignal)
  initial
    pll_lock_s1 = 1'b0;
  /*# top_asic.vhd:559:12 */
  always @*
    pll_lock_s2 = n890; // (isignal)
  initial
    pll_lock_s2 = 1'b0;
  /*# top_asic.vhd:560:12 */
  always @*
    pll_lock_d = n891; // (isignal)
  initial
    pll_lock_d = 1'b0;
  /*# top_asic.vhd:561:12 */
  always @*
    pll_drop = n893; // (isignal)
  initial
    pll_drop = 8'b00000000;
  /*# top_asic.vhd:566:12 */
  always @*
    pll_ever_lost = n895; // (isignal)
  initial
    pll_ever_lost = 1'b0;
  /*# top_asic.vhd:572:12 */
  always @*
    rst_ever = n896; // (isignal)
  initial
    rst_ever = 1'b0;
  /*# top_asic.vhd:573:12 */
  always @*
    rst_meta = n897; // (isignal)
  initial
    rst_meta = 1'b0;
  /*# top_asic.vhd:573:22 */
  always @*
    rst_sync = n898; // (isignal)
  initial
    rst_sync = 1'b0;
  /*# top_asic.vhd:574:12 */
  always @*
    pll_lost_meta = n899; // (isignal)
  initial
    pll_lost_meta = 1'b0;
  /*# top_asic.vhd:574:27 */
  always @*
    pll_lost_sync = n900; // (isignal)
  initial
    pll_lost_sync = 1'b0;
  /*# top_asic.vhd:579:12 */
  always @*
    dbgy_meta = n901; // (isignal)
  initial
    dbgy_meta = 8'b00000000;
  /*# top_asic.vhd:579:23 */
  always @*
    dbgy_sync = n902; // (isignal)
  initial
    dbgy_sync = 8'b00000000;
  /*# top_asic.vhd:580:12 */
  always @*
    dbgz_meta = n903; // (isignal)
  initial
    dbgz_meta = 8'b00000000;
  /*# top_asic.vhd:580:23 */
  always @*
    dbgz_sync = n904; // (isignal)
  initial
    dbgz_sync = 8'b00000000;
  /*# top_asic.vhd:581:12 */
  always @*
    rst_n_d = n905; // (isignal)
  initial
    rst_n_d = 1'b0;
  /*# top_asic.vhd:582:12 */
  always @*
    rst_seen = n907; // (isignal)
  initial
    rst_seen = 1'b0;
  /*# top_asic.vhd:583:12 */
  always @*
    rst_drop = n908; // (isignal)
  initial
    rst_drop = 8'b00000000;
  /*# top_asic.vhd:584:12 */
  assign dbg_ot_int = u_adau_sequencer_n671; // (signal)
  /*# top_asic.vhd:585:12 */
  assign dbg_health_int = u_adau_sequencer_n672; // (signal)
  /*# top_asic.vhd:586:12 */
  always @*
    act_win = n909; // (isignal)
  initial
    act_win = 16'b0000000000000000;
  /*# top_asic.vhd:587:12 */
  assign i2c_data_rd_int = u_i2c_master_n616; // (signal)
  /*# top_asic.vhd:588:12 */
  assign adc_pll_lock_int = u_adau_sequencer_n664; // (signal)
  /*# top_asic.vhd:589:12 */
  assign adc_cfg_ok_int = u_adau_sequencer_n665; // (signal)
  /*# top_asic.vhd:596:12 */
  always @*
    dbgs_meta = n910; // (isignal)
  initial
    dbgs_meta = 8'b00000000;
  /*# top_asic.vhd:596:23 */
  always @*
    dbgs_sync = n911; // (isignal)
  initial
    dbgs_sync = 8'b00000000;
  /*# top_asic.vhd:597:12 */
  assign boot_done_int = u_adau_sequencer_n655; // (signal)
  /*# top_asic.vhd:598:12 */
  assign dbg_status_int = n273; // (signal)
  /*# top_asic.vhd:599:12 */
  assign i2c_fault_int = u_adau_sequencer_n663; // (signal)
  /*# top_asic.vhd:602:12 */
  always @*
    udp_rx_req_int = u_udp_rx_n829; // (isignal)
  initial
    udp_rx_req_int = 1'b0;
  /*# top_asic.vhd:603:12 */
  assign udp_rx_ack_int = u_adau_sequencer_n656; // (signal)
  /*# top_asic.vhd:604:12 */
  always @*
    udp_adc_sel_int = u_udp_rx_n830; // (isignal)
  initial
    udp_adc_sel_int = 2'b00;
  /*# top_asic.vhd:605:12 */
  always @*
    udp_ch_sel_int = u_udp_rx_n831; // (isignal)
  initial
    udp_ch_sel_int = 2'b00;
  /*# top_asic.vhd:606:12 */
  always @*
    udp_gain_int = u_udp_rx_n832; // (isignal)
  initial
    udp_gain_int = 8'b10100000;
  /*# top_asic.vhd:679:12 */
  always @*
    pc_mac_r = n912; // (isignal)
  initial
    pc_mac_r = 48'b101000001010110110011111001000100100101101101110;
  /*# top_asic.vhd:680:12 */
  assign arp_learn_mac = u_arp_n592; // (signal)
  /*# top_asic.vhd:681:12 */
  assign arp_learn_val = u_arp_n593; // (signal)
  /*# top_asic.vhd:786:14 */
  assign sdata_b_sel = n520; // (signal)
  /*# top_asic.vhd:787:14 */
  always @*
    lrclk_test = n461; // (isignal)
  initial
    lrclk_test = 1'b0;
  /*# top_asic.vhd:788:14 */
  always @*
    lrclk_div = n913; // (isignal)
  initial
    lrclk_div = 26'b00000000000000000000000000;
  /*# top_asic.vhd:812:32 */
  assign n94 = 1'b1 ? pll_locked : n95;
  /*# top_asic.vhd:812:66 */
  assign n95 = ~pll_locked;
  /*# top_asic.vhd:820:32 */
  assign n100 = clk_div + 26'b00000000000000000000000001;
  /*# top_asic.vhd:832:34 */
  assign n103 = clk_div[21]; // extract
  /*# top_asic.vhd:832:40 */
  assign n104 = i2c_stuck_int ? n103 : n106;
  /*# top_asic.vhd:833:34 */
  assign n105 = clk_div[23]; // extract
  /*# top_asic.vhd:833:12 */
  assign n106 = i2c_fault_int ? n105 : n107;
  /*# top_asic.vhd:834:34 */
  assign n107 = clk_div[25]; // extract
  /*# top_asic.vhd:868:25 */
  assign n138 = i2c_scl_stuck ? 1'b0 : 1'b1;
  /*# top_asic.vhd:869:25 */
  assign n141 = i2c_sda_stuck ? 1'b0 : 1'b1;
  /*# top_asic.vhd:884:52 */
  assign n145 = ~m_sda_o;
  /*# top_asic.vhd:884:40 */
  assign n147 = n145 & 1'b1;
  /*# top_asic.vhd:884:25 */
  assign n149 = 1'b0 | n147;
  /*# top_asic.vhd:883:23 */
  assign n150 = n149 ? 1'b1 : 1'b0;
  /*# top_asic.vhd:887:52 */
  assign n154 = ~m_scl_o;
  /*# top_asic.vhd:887:40 */
  assign n156 = n154 & 1'b1;
  /*# top_asic.vhd:887:25 */
  assign n158 = 1'b0 | n156;
  /*# top_asic.vhd:886:23 */
  assign n159 = n158 ? 1'b1 : 1'b0;
  /*# top_asic.vhd:906:27 */
  assign n178 = 1'b1 ? sda_i_sync : scl_i_sync;
  /*# top_asic.vhd:907:27 */
  assign n179 = 1'b1 ? scl_i_sync : sda_i_sync;
  /*# top_asic.vhd:912:38 */
  assign n182 = ~b2_scl_o;
  /*# top_asic.vhd:912:24 */
  assign n183 = n182 ? 1'b1 : 1'b0;
  /*# top_asic.vhd:914:38 */
  assign n187 = ~b2_sda_o;
  /*# top_asic.vhd:914:24 */
  assign n188 = n187 ? 1'b1 : 1'b0;
  /*# top_asic.vhd:1010:41 */
  assign n215 = ~lr_d;
  /*# top_asic.vhd:1010:32 */
  assign n216 = n215 & lrclk_int;
  /*# top_asic.vhd:1013:38 */
  assign n218 = slot_cnt + 8'b00000001;
  /*# top_asic.vhd:1010:13 */
  assign n220 = n216 ? 8'b00000001 : n218;
  /*# top_asic.vhd:1016:24 */
  assign n222 = act_win == 16'b1111111111111111;
  /*# top_asic.vhd:1023:36 */
  assign n224 = act_win + 16'b0000000000000001;
  /*# top_asic.vhd:1025:27 */
  assign n225 = sd_a_f != sd_a_d;
  /*# top_asic.vhd:1026:46 */
  assign n226 = slot_cnt[7:5]; // extract
  /*# top_asic.vhd:1025:17 */
  assign n231 = n225 ? n948 : act_a;
  /*# top_asic.vhd:1028:27 */
  assign n232 = sd_b_f != sd_b_d;
  /*# top_asic.vhd:1029:46 */
  assign n233 = slot_cnt[7:5]; // extract
  /*# top_asic.vhd:1028:17 */
  assign n238 = n232 ? n983 : act_b;
  /*# top_asic.vhd:1016:13 */
  assign n240 = n222 ? 8'b00000000 : n231;
  /*# top_asic.vhd:1016:13 */
  assign n242 = n222 ? 8'b00000000 : n238;
  /*# top_asic.vhd:1016:13 */
  assign n246 = n222 ? 16'b0000000000000000 : n224;
  /*# top_asic.vhd:1067:22 */
  assign n258 = {1'b1, en_48v_drv};
  /*# top_asic.vhd:1068:37 */
  assign n259 = udp_flags_int[0]; // extract
  /*# top_asic.vhd:1068:22 */
  assign n260 = {n258, n259};
  /*# top_asic.vhd:1069:22 */
  assign n261 = {n260, en_48v_int};
  /*# top_asic.vhd:1070:22 */
  assign n262 = {n261, en48_permit};
  /*# top_asic.vhd:1071:22 */
  assign n263 = {n262, i2c_st_done};
  /*# top_asic.vhd:1072:22 */
  assign n264 = {n263, i2c_sda_drv_ok};
  /*# top_asic.vhd:1073:22 */
  assign n265 = {n264, i2c_scl_drv_ok};
  /*# top_asic.vhd:1086:21 */
  assign n267 = {1'b1, adc_cfg_ok_int};
  /*# top_asic.vhd:1087:21 */
  assign n268 = {n267, adc_pll_lock_int};
  /*# top_asic.vhd:1088:21 */
  assign n269 = {n268, boot_done_int};
  /*# top_asic.vhd:1089:21 */
  assign n270 = {n269, i2c_sda_stuck};
  /*# top_asic.vhd:1090:21 */
  assign n271 = {n270, i2c_scl_stuck};
  /*# top_asic.vhd:1091:21 */
  assign n272 = {n271, i2c_stuck_int};
  /*# top_asic.vhd:1092:21 */
  assign n273 = {n272, i2c_fault_int};
  /*# top_asic.vhd:1098:18 */
  assign n274 = ~pll_locked;
  /*# top_asic.vhd:1099:18 */
  assign n275 = ~sys_rst;
  /*# top_asic.vhd:1108:37 */
  assign n279 = rst_sync_a[0]; // extract
  /*# top_asic.vhd:1108:41 */
  assign n281 = {n279, 1'b1};
  /*# top_asic.vhd:1117:37 */
  assign n289 = rst_sync_r[0]; // extract
  /*# top_asic.vhd:1117:41 */
  assign n291 = {n289, 1'b1};
  /*# top_asic.vhd:1126:37 */
  assign n299 = rst_sync_b[0]; // extract
  /*# top_asic.vhd:1126:41 */
  assign n301 = {n299, 1'b1};
  /*# top_asic.vhd:1130:34 */
  assign n306 = rst_sync_a[1]; // extract
  /*# top_asic.vhd:1130:20 */
  assign n307 = ~n306;
  /*# top_asic.vhd:1131:34 */
  assign n308 = rst_sync_r[1]; // extract
  /*# top_asic.vhd:1131:20 */
  assign n309 = ~n308;
  /*# top_asic.vhd:1132:34 */
  assign n310 = rst_sync_b[1]; // extract
  /*# top_asic.vhd:1132:20 */
  assign n311 = ~n310;
  /*# top_asic.vhd:1133:30 */
  assign n312 = rst_sync_r[1]; // extract
  /*# top_asic.vhd:1149:32 */
  assign n317 = $unsigned(phy_rst_cnt) < $unsigned(22'b0001111010000100100000);
  /*# top_asic.vhd:1150:48 */
  assign n319 = phy_rst_cnt + 22'b0000000000000000000001;
  /*# top_asic.vhd:1149:17 */
  assign n320 = n317 ? n319 : phy_rst_cnt;
  /*# top_asic.vhd:1149:17 */
  assign n323 = n317 ? 1'b0 : 1'b1;
  /*# top_asic.vhd:1141:13 */
  assign n325 = sys_rst_b ? 22'b0000000000000000000000 : n320;
  /*# top_asic.vhd:1141:13 */
  assign n327 = sys_rst_b ? 1'b0 : n323;
  /*# top_asic.vhd:1190:32 */
  assign n335 = $unsigned(adc_rst_cnt) < $unsigned(27'b000010011000100101101000000);
  /*# top_asic.vhd:1191:50 */
  assign n337 = adc_rst_cnt + 27'b000000000000000000000000001;
  /*# top_asic.vhd:1190:17 */
  assign n338 = n335 ? n337 : adc_rst_cnt;
  /*# top_asic.vhd:1190:17 */
  assign n341 = n335 ? 1'b0 : 1'b1;
  /*# top_asic.vhd:1177:13 */
  assign n343 = sys_rst_b ? 27'b000000000000000000000000000 : n338;
  /*# top_asic.vhd:1177:13 */
  assign n345 = sys_rst_b ? 1'b0 : n341;
  /*# top_asic.vhd:1208:49 */
  assign n352 = ~pll_lock_s2;
  /*# top_asic.vhd:1208:33 */
  assign n353 = n352 & pll_lock_d;
  /*# top_asic.vhd:1208:68 */
  assign n355 = pll_drop != 8'b11111111;
  /*# top_asic.vhd:1208:55 */
  assign n356 = n355 & n353;
  /*# top_asic.vhd:1209:38 */
  assign n358 = pll_drop + 8'b00000001;
  /*# top_asic.vhd:1222:34 */
  assign n362 = rst_n_d & rst_seen;
  /*# top_asic.vhd:1222:65 */
  assign n364 = rst_drop != 8'b11111111;
  /*# top_asic.vhd:1222:52 */
  assign n365 = n364 & n362;
  /*# top_asic.vhd:1223:38 */
  assign n367 = rst_drop + 8'b00000001;
  /*# top_asic.vhd:1222:13 */
  assign n369 = n365 ? 1'b1 : rst_ever;
  /*# top_asic.vhd:1222:13 */
  assign n370 = n365 ? n367 : rst_drop;
  /*# top_asic.vhd:1220:13 */
  assign n371 = adc_rst_n_int ? rst_ever : n369;
  /*# top_asic.vhd:1220:13 */
  assign n374 = adc_rst_n_int ? rst_drop : n370;
  /*# top_asic.vhd:1260:28 */
  assign n389 = $unsigned(pwr_cnt) < $unsigned(27'b010111110101111000010000000);
  /*# top_asic.vhd:1261:40 */
  assign n391 = pwr_cnt + 27'b000000000000000000000000001;
  /*# top_asic.vhd:1260:17 */
  assign n392 = n389 ? n391 : pwr_cnt;
  /*# top_asic.vhd:1263:28 */
  assign n394 = $unsigned(pwr_cnt) >= $unsigned(27'b001011111010111100001000000);
  /*# top_asic.vhd:1263:17 */
  assign n396 = n394 ? 1'b1 : en_15v_int;
  /*# top_asic.vhd:1266:28 */
  assign n398 = $unsigned(pwr_cnt) >= $unsigned(27'b010111110101111000010000000);
  /*# top_asic.vhd:1266:17 */
  assign n400 = n398 ? 1'b1 : en_48v_int;
  /*# top_asic.vhd:1255:13 */
  assign n402 = sys_rst_b ? 27'b000000000000000000000000000 : n392;
  /*# top_asic.vhd:1255:13 */
  assign n404 = sys_rst_b ? 1'b0 : n396;
  /*# top_asic.vhd:1255:13 */
  assign n406 = sys_rst_b ? 1'b0 : n400;
  /*# top_asic.vhd:1278:24 */
  assign n413 = 1'b1 ? 1'b1 : 1'b0;
  /*# top_asic.vhd:1314:23 */
  assign n446 = 1'b0 ? 1'b0 : 1'b1;
  /*# top_asic.vhd:1316:48 */
  assign n448 = udp_flags_int[0]; // extract
  /*# top_asic.vhd:1316:31 */
  assign n449 = en_48v_int & n448;
  /*# top_asic.vhd:1316:52 */
  assign n450 = n449 & en48_permit;
  /*# top_asic.vhd:1316:68 */
  assign n451 = n450 & ph_wd_gate;
  /*# top_asic.vhd:1320:32 */
  assign n453 = 1'b0 ? lrclk_test : clk_18m;
  /*# top_asic.vhd:1336:36 */
  assign n458 = lrclk_div + 26'b00000000000000000000000001;
  /*# top_asic.vhd:1339:38 */
  assign n461 = lrclk_div[25]; // extract
  /*# top_asic.vhd:1344:33 */
  assign n463 = 1'b0 ? lrclk_test : lrclk_int;
  /*# top_asic.vhd:1356:30 */
  assign n468 = active_tx == 2'b00;
  /*# top_asic.vhd:1362:36 */
  assign n469 = ~tx_busy_int;
  /*# top_asic.vhd:1365:25 */
  assign n471 = udp_tx_start_int ? 2'b10 : active_tx;
  /*# top_asic.vhd:1363:25 */
  assign n473 = arp_tx_req_int ? 2'b01 : n471;
  /*# top_asic.vhd:1362:21 */
  assign n474 = n469 ? n473 : active_tx;
  /*# top_asic.vhd:1370:34 */
  assign n476 = active_tx == 2'b01;
  /*# top_asic.vhd:1370:60 */
  assign n477 = ~arp_tx_req_int;
  /*# top_asic.vhd:1370:41 */
  assign n478 = n477 & n476;
  /*# top_asic.vhd:1372:37 */
  assign n480 = active_tx == 2'b10;
  /*# top_asic.vhd:1372:65 */
  assign n481 = ~udp_tx_start_int;
  /*# top_asic.vhd:1372:44 */
  assign n482 = n481 & n480;
  /*# top_asic.vhd:1372:21 */
  assign n484 = n482 ? 2'b00 : active_tx;
  /*# top_asic.vhd:1370:21 */
  assign n486 = n478 ? 2'b00 : n484;
  /*# top_asic.vhd:1356:17 */
  assign n487 = n468 ? n474 : n486;
  /*# top_asic.vhd:1353:13 */
  assign n489 = sys_rst_r ? 2'b00 : n487;
  /*# top_asic.vhd:1380:52 */
  assign n493 = active_tx == 2'b01;
  /*# top_asic.vhd:1380:37 */
  assign n494 = n493 ? arp_tx_req_int : n497;
  /*# top_asic.vhd:1381:54 */
  assign n496 = active_tx == 2'b10;
  /*# top_asic.vhd:1380:59 */
  assign n497 = n496 ? udp_tx_start_int : 1'b0;
  /*# top_asic.vhd:1384:54 */
  assign n500 = active_tx == 2'b01;
  /*# top_asic.vhd:1384:39 */
  assign n501 = n500 ? arp_tx_data_int : n504;
  /*# top_asic.vhd:1385:54 */
  assign n503 = active_tx == 2'b10;
  /*# top_asic.vhd:1384:61 */
  assign n504 = n503 ? udp_tx_data_int : 8'b00000000;
  /*# top_asic.vhd:1388:53 */
  assign n507 = active_tx == 2'b01;
  /*# top_asic.vhd:1388:38 */
  assign n508 = n507 ? tx_ready_int : 1'b0;
  /*# top_asic.vhd:1389:53 */
  assign n511 = active_tx == 2'b10;
  /*# top_asic.vhd:1389:38 */
  assign n512 = n511 ? tx_ready_int : 1'b0;
  /*# top_asic.vhd:1403:5 */
  tdm8_master u_master (
    .rst(sys_rst_a),
    .clk_in(clk_18m),
    .bclk_out(),
    .lrclk_out(u_master_n515));
  /*# top_asic.vhd:1424:31 */
  assign n520 = 1'b0 ? sdata_in_A : sdata_in_B;
  /*# top_asic.vhd:1426:5 */
  tdm8_rx u_rx_a (
    .rst(sys_rst_a),
    .bclk_in(clk_18m),
    .lrclk_in(lrclk_int),
    .sdata_in(sdata_in_A),
    .ch_data_out(u_rx_a_n521));
  /*# top_asic.vhd:1434:5 */
  tdm8_rx u_rx_b (
    .rst(sys_rst_a),
    .bclk_in(clk_18m),
    .lrclk_in(lrclk_int),
    .sdata_in(sdata_b_sel),
    .ch_data_out(u_rx_b_n524));
  /*# top_asic.vhd:1443:5 */
  tdm8_rx u_rx_c (
    .rst(sys_rst_a),
    .bclk_in(clk_18m),
    .lrclk_in(lrclk_int),
    .sdata_in(sdata_in_C),
    .ch_data_out(u_rx_c_n527));
  /*# top_asic.vhd:1464:5 */
  tdm16_merge u_merge (
    .clk(clk_18m),
    .rst(sys_rst_a),
    .lrclk_pulse(lrclk_int),
    .ch_data_a(ch_data_a_int),
    .ch_data_b(ch_data_b_int),
    .tdm16_out(u_merge_n530),
    .tdm16_valid(u_merge_n531));
  /*# top_asic.vhd:1476:5 */
  tdm16_merge u_merge_c (
    .clk(clk_18m),
    .rst(sys_rst_a),
    .lrclk_pulse(lrclk_int),
    .ch_data_a(ch_data_c_int),
    .ch_data_b(192'b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000),
    .tdm16_out(u_merge_c_n537),
    .tdm16_valid());
  /*# top_asic.vhd:1488:45 */
  assign n542 = merge_c_out[383:192]; // extract
  /*# top_asic.vhd:1488:32 */
  assign n543 = {tdm16_out_int, n542};
  /*# top_asic.vhd:1492:5 */
  // [2nd filing] 96 kHz -> 24 kHz, 8 channels per instance, one per TDM line.
  // Inputs are the same slices patch 0010 fed to the formatter: A = ch 1-8,
  // B = ch 9-16 (tdm16_out_int), C = ch 17-24 (merge_c_out[383:192]), all on
  // tdm16_val_int, which also times line C (notes/channels24.md).
  // saturated is left open, as it was unread in the FPGA source.
  decimator u_decim_a (
    .clk(clk_18m),
    .rst(sys_rst_a),
    .data_in(tdm16_out_int[383:192]),
    .valid_in(tdm16_val_int),
    .data_out(dec_a_out),
    .valid_out(dec_a_valid),
    .saturated());
  decimator u_decim_b (
    .clk(clk_18m),
    .rst(sys_rst_a),
    .data_in(tdm16_out_int[191:0]),
    .valid_in(tdm16_val_int),
    .data_out(dec_b_out),
    .valid_out(dec_b_valid),
    .saturated());
  decimator u_decim_c (
    .clk(clk_18m),
    .rst(sys_rst_a),
    .data_in(merge_c_out[383:192]),
    .valid_in(tdm16_val_int),
    .data_out(dec_c_out),
    .valid_out(dec_c_valid),
    .saturated());

  // [2nd filing] ring oscillator and loss-of-clock monitor. Reset and ring
  // enable are the rst_n pin itself, so it runs whatever the clocks do.
  clk_monitor u_clkmon (
    .rst_n(rst_n),
    .clk_audio(clk_24m576),
    .clk_rmii(rmii_ref_clk),
    .clk_board(clk_50m_board),
    .audio_ok(clkmon_audio_ok),
    .rmii_ok(clkmon_rmii_ok),
    .board_ok(clkmon_board_ok),
    .rosc_div(clkmon_rosc_div));

  packet_formatter u_fmt (
    .clk_18m(clk_18m),
    .rst(sys_rst_a),
    .tdm16_valid(fmt_valid),
    .tdm16_data(fmt_data),
    .dbg_byte0(act_a_l),
    .dbg_byte1(act_b_l),
    .dbg_status(dbgs_sync),
    .dbg_status2(dbgt_sync),
    .dbg_status3(dbgu_sync),
    .dbg_status4(dbgv_sync),
    .dbg_status5(dbgw_sync),
    .dbg_status6(dbgy_sync),
    .dbg_status7(dbgz_sync),
    .dbg_status8(dbgx_sync),
    .fifo_wr_en(u_fmt_n544),
    .fifo_wr_data(u_fmt_n545),
    .packet_ready(u_fmt_n546));
  /*# top_asic.vhd:1536:5 */
  async_fifo #(
    .ADDR_WIDTH(10))
    u_fifo (
    .rst_n(sys_rst_n),
    .data(fifo_wr_data_int),
    .rdclk(rmii_ref_clk),
    .rdreq(fifo_rd_en_int),
    .wrclk(clk_18m),
    .wrreq(fifo_wr_en_int),
    .q(fifo_rd_data_int),
    .rdempty(),
    .wrfull());
  /*# top_asic.vhd:1552:5 */
  rmii_rx u_rmii_rx (
    .clk_50m(rmii_ref_clk),
    .rst(sys_rst_r),
    .rmii_crs_dv(rmii_crs_dv),
    .rmii_rxd(rmii_rxd),
    .rx_data(u_rmii_rx_n554),
    .rx_valid(u_rmii_rx_n555),
    .rx_end(u_rmii_rx_n556),
    .rx_error(u_rmii_rx_n557));
  /*# top_asic.vhd:1572:5 */
  udp_tx_core u_udp (
    .clk_50m(rmii_ref_clk),
    .rst(sys_rst_r),
    .fpga_mac(48'b110111101010110110111110111011110000000000000001),
    .fpga_ip(32'b11000000101010000000001101100101),
    .pc_mac(pc_mac_r),
    .pc_ip(32'b11000000101010000000001100001010),
    .udp_port(16'b0001001110001101),
    .packet_ready(packet_ready_int),
    .fifo_rd_data(fifo_rd_data_int),
    .tx_ready(udp_tx_ready_int),
    .fifo_rd_en(u_udp_n570),
    .tx_start(u_udp_n571),
    .tx_data(u_udp_n572));
  /*# top_asic.vhd:1641:13 */
  assign n587 = arp_learn_val ? arp_learn_mac : pc_mac_r;
  /*# top_asic.vhd:1639:13 */
  assign n589 = sys_rst_r ? 48'b101000001010110110011111001000100100101101101110 : n587;
  /*# top_asic.vhd:1647:5 */
  arp_responder u_arp (
    .clk_50m(rmii_ref_clk),
    .rst(sys_rst_r),
    .fpga_mac(48'b110111101010110110111110111011110000000000000001),
    .fpga_ip(32'b11000000101010000000001101100101),
    .pc_ip(32'b11000000101010000000001100001010),
    .rx_data(rx_data_int),
    .rx_valid(rx_valid_int),
    .rx_end(rx_end_int),
    .rx_error(rx_error_int),
    .tx_ready(arp_tx_ready_int),
    .learn_mac(u_arp_n592),
    .learn_valid(u_arp_n593),
    .arp_tx_req(u_arp_n594),
    .arp_tx_data(u_arp_n595));
  /*# top_asic.vhd:1664:5 */
  rmii_tx u_rmii (
    .clk_50m(rmii_ref_clk),
    .rst(sys_rst_r),
    .tx_start(tx_start_int),
    .tx_data(tx_data_int),
    .tx_ready(u_rmii_n604),
    .tx_busy(u_rmii_n605),
    .rmii_tx_en(u_rmii_n606),
    .rmii_txd(u_rmii_n607));
  /*# top_asic.vhd:1675:5 */
  i2c_master u_i2c_master (
    .clk(rmii_ref_clk),
    .rst_n(sys_rst_r_n),
    .ena(i2c_ena_int),
    .rd_mode(i2c_rd_mode_int),
    .probe_mode(i2c_probe_int),
    .addr(i2c_addr_int),
    .reg_addr(i2c_reg_addr_int),
    .data_wr(i2c_data_wr_int),
    .scl_i(m_scl_i),
    .sda_i(m_sda_i),
    .data_rd(u_i2c_master_n616),
    .busy(u_i2c_master_n617),
    .ack_error(u_i2c_master_n618),
    .addr_nack(u_i2c_master_n619),
    .bus_stuck(u_i2c_master_n620),
    .scl_stuck(u_i2c_master_n621),
    .sda_stuck(u_i2c_master_n622),
    .scl_drv_ok(u_i2c_master_n623),
    .sda_drv_ok(u_i2c_master_n624),
    .selftest_done(u_i2c_master_n625),
    .recovered(u_i2c_master_n626),
    .scl_o(u_i2c_master_n627),
    .sda_o(u_i2c_master_n628));
  /*# top_asic.vhd:1714:5 */
  adau1978_sequencer u_adau_sequencer (
    .clk(rmii_ref_clk),
    .rst_n(sys_rst_r_n),
    .udp_req(udp_rx_req_int),
    .udp_adc_sel(udp_adc_sel_int),
    .udp_ch_sel(udp_ch_sel_int),
    .udp_gain(udp_gain_int),
    .i2c_busy(i2c_busy_int),
    .i2c_ack_error(i2c_ack_err_int),
    .i2c_addr_nack(i2c_addr_nack_int),
    .i2c_data_rd(i2c_data_rd_int),
    .boot_done(u_adau_sequencer_n655),
    .udp_ack(u_adau_sequencer_n656),
    .i2c_ena(u_adau_sequencer_n657),
    .i2c_addr(u_adau_sequencer_n658),
    .i2c_reg_addr(u_adau_sequencer_n659),
    .i2c_data_wr(u_adau_sequencer_n660),
    .i2c_rd_mode(u_adau_sequencer_n661),
    .i2c_probe(u_adau_sequencer_n662),
    .i2c_fault(u_adau_sequencer_n663),
    .adc_pll_lock(u_adau_sequencer_n664),
    .adc_cfg_ok(u_adau_sequencer_n665),
    .dbg_rd_pll(),
    .dbg_rd_sai(),
    .dbg_scan_cnt(u_adau_sequencer_n668),
    .dbg_scan_addr(u_adau_sequencer_n669),
    .dbg_scan_mask(u_adau_sequencer_n670),
    .dbg_ot(u_adau_sequencer_n671),
    .dbg_health(u_adau_sequencer_n672),
    .dbg_vfy_mask(u_adau_sequencer_n673));
  /*# top_asic.vhd:1763:40 */
  assign n715 = dbg_status_int[7]; // extract
  /*# top_asic.vhd:1763:44 */
  assign n716 = {n715, rst_sync};
  /*# top_asic.vhd:1763:55 */
  assign n717 = {n716, pll_lost_sync};
  /*# top_asic.vhd:1764:40 */
  assign n718 = dbg_status_int[4:0]; // extract
  /*# top_asic.vhd:1764:24 */
  assign n719 = {n717, n718};
  /*# top_asic.vhd:1773:42 */
  assign n720 = dbg_vfy_mask_int[7]; // extract
  /*# top_asic.vhd:1773:46 */
  assign n721 = {n720, i2c_recovered};
  /*# top_asic.vhd:1774:42 */
  assign n722 = dbg_vfy_mask_int[5:0]; // extract
  /*# top_asic.vhd:1774:24 */
  assign n723 = {n721, n722};
  /*# top_asic.vhd:1785:5 */
  i2c_master u_i2c_master_2 (
    .clk(rmii_ref_clk),
    .rst_n(sys_rst_r_n),
    .ena(b2_ena),
    .rd_mode(b2_rd_mode),
    .probe_mode(b2_probe),
    .addr(b2_addr),
    .reg_addr(b2_reg_addr),
    .data_wr(b2_data_wr),
    .scl_i(b2_scl_sync),
    .sda_i(b2_sda_sync),
    .data_rd(u_i2c_master_2_n749),
    .busy(u_i2c_master_2_n750),
    .ack_error(u_i2c_master_2_n751),
    .addr_nack(u_i2c_master_2_n752),
    .bus_stuck(),
    .scl_stuck(),
    .sda_stuck(),
    .scl_drv_ok(),
    .sda_drv_ok(),
    .selftest_done(),
    .recovered(),
    .scl_o(u_i2c_master_2_n760),
    .sda_o(u_i2c_master_2_n761));
  /*# top_asic.vhd:1815:5 */
  adau1978_sequencer_bus2 u_adau_sequencer_2 (
    .clk(rmii_ref_clk),
    .rst_n(sys_rst_r_n),
    .udp_req(1'b0),
    .udp_adc_sel(2'b00),
    .udp_ch_sel(2'b00),
    .udp_gain(8'b00000000),
    .i2c_busy(b2_busy),
    .i2c_ack_error(b2_ack_err),
    .i2c_addr_nack(b2_nack),
    .i2c_data_rd(b2_data_rd),
    .boot_done(),
    .udp_ack(),
    .i2c_ena(u_adau_sequencer_2_n787),
    .i2c_addr(u_adau_sequencer_2_n788),
    .i2c_reg_addr(u_adau_sequencer_2_n789),
    .i2c_data_wr(u_adau_sequencer_2_n790),
    .i2c_rd_mode(u_adau_sequencer_2_n791),
    .i2c_probe(u_adau_sequencer_2_n792),
    .i2c_fault(),
    .adc_pll_lock(),
    .adc_cfg_ok(),
    .dbg_rd_pll(),
    .dbg_rd_sai(),
    .dbg_scan_cnt(),
    .dbg_scan_addr(),
    .dbg_scan_mask(),
    .dbg_ot(),
    .dbg_health(),
    .dbg_vfy_mask());
  /*# top_asic.vhd:1852:5 */
  udp_rx_core u_udp_rx (
    .clk_50m(rmii_ref_clk),
    .rst(sys_rst_r),
    .fpga_mac(48'b110111101010110110111110111011110000000000000001),
    .fpga_ip(32'b11000000101010000000001101100101),
    .rx_data(rx_data_int),
    .rx_valid(rx_valid_int),
    .rx_end(rx_end_int),
    .rx_error(rx_error_int),
    .udp_ack(udp_rx_ack_int),
    .udp_req(u_udp_rx_n829),
    .udp_adc_sel(u_udp_rx_n830),
    .udp_ch_sel(u_udp_rx_n831),
    .udp_gain(u_udp_rx_n832),
    .udp_flags(u_udp_rx_n833),
    .udp_flags_wr());
  /*# top_asic.vhd:1107:9 */
  always @(posedge clk_18m or posedge sys_rst)
    if (sys_rst)
      n847 <= 2'b00;
    else
      n847 <= n281;
  /*# top_asic.vhd:1116:9 */
  always @(posedge rmii_ref_clk or posedge sys_rst)
    if (sys_rst)
      n848 <= 2'b00;
    else
      n848 <= n291;
  /*# top_asic.vhd:1125:9 */
  always @(posedge clk_50m_board or posedge sys_rst)
    if (sys_rst)
      n849 <= 2'b00;
    else
      n849 <= n301;
  /*# top_asic.vhd:819:9 */
  always @(posedge clk_50m_board)
    n850 <= n100;
  initial
    n850 = 26'b00000000000000000000000000;
  /*# top_asic.vhd:1140:9 */
  always @(posedge clk_50m_board)
    n851 <= n325;
  initial
    n851 = 22'b0000000000000000000000;
  /*# top_asic.vhd:1140:9 */
  always @(posedge clk_50m_board)
    n852 <= n327;
  initial
    n852 = 1'b0;
  /*# top_asic.vhd:1176:9 */
  always @(posedge clk_50m_board)
    n853 <= n343;
  initial
    n853 = 27'b000000000000000000000000000;
  /*# top_asic.vhd:1176:9 */
  always @(posedge clk_50m_board)
    n854 <= n345;
  initial
    n854 = 1'b0;
  /*# top_asic.vhd:1254:9 */
  always @(posedge clk_50m_board)
    n855 <= n402;
  initial
    n855 = 27'b000000000000000000000000000;
  /*# top_asic.vhd:1254:9 */
  always @(posedge clk_50m_board)
    n856 <= n404;
  initial
    n856 = 1'b0;
  /*# top_asic.vhd:1254:9 */
  always @(posedge clk_50m_board)
    n857 <= n406;
  initial
    n857 = 1'b0;
  /*# top_asic.vhd:1352:9 */
  always @(posedge rmii_ref_clk)
    n858 <= n489;
  initial
    n858 = 2'b00;
  /*# top_asic.vhd:898:9 */
  always @(posedge rmii_ref_clk or posedge sys_rst)
    if (sys_rst)
      n859 <= 1'b1;
    else
      n859 <= i2c_scl_i;
  /*# top_asic.vhd:898:9 */
  always @(posedge rmii_ref_clk or posedge sys_rst)
    if (sys_rst)
      n860 <= 1'b1;
    else
      n860 <= scl_i_meta;
  /*# top_asic.vhd:898:9 */
  always @(posedge rmii_ref_clk or posedge sys_rst)
    if (sys_rst)
      n861 <= 1'b1;
    else
      n861 <= i2c_sda_i;
  /*# top_asic.vhd:898:9 */
  always @(posedge rmii_ref_clk or posedge sys_rst)
    if (sys_rst)
      n862 <= 1'b1;
    else
      n862 <= sda_i_meta;
  /*# top_asic.vhd:923:9 */
  always @(posedge rmii_ref_clk or posedge sys_rst)
    if (sys_rst)
      n863 <= 1'b1;
    else
      n863 <= i2c2_scl_i;
  /*# top_asic.vhd:923:9 */
  always @(posedge rmii_ref_clk or posedge sys_rst)
    if (sys_rst)
      n864 <= 1'b1;
    else
      n864 <= b2_scl_meta;
  /*# top_asic.vhd:923:9 */
  always @(posedge rmii_ref_clk or posedge sys_rst)
    if (sys_rst)
      n865 <= 1'b1;
    else
      n865 <= i2c2_sda_i;
  /*# top_asic.vhd:923:9 */
  always @(posedge rmii_ref_clk or posedge sys_rst)
    if (sys_rst)
      n866 <= 1'b1;
    else
      n866 <= b2_sda_meta;
  /*# top_asic.vhd:1755:9 */
  always @(posedge clk_18m)
    n867 <= dbg_status2_int;
  initial
    n867 = 8'b00000000;
  /*# top_asic.vhd:1755:9 */
  always @(posedge clk_18m)
    n868 <= dbgt_meta;
  initial
    n868 = 8'b00000000;
  /*# top_asic.vhd:1755:9 */
  always @(posedge clk_18m)
    n869 <= dbg_scan_cnt_int;
  initial
    n869 = 8'b00000000;
  /*# top_asic.vhd:1755:9 */
  always @(posedge clk_18m)
    n870 <= dbgu_meta;
  initial
    n870 = 8'b00000000;
  /*# top_asic.vhd:1755:9 */
  always @(posedge clk_18m)
    n871 <= dbg_scan_addr_int;
  initial
    n871 = 8'b00000000;
  /*# top_asic.vhd:1755:9 */
  always @(posedge clk_18m)
    n872 <= dbgv_meta;
  initial
    n872 = 8'b00000000;
  /*# top_asic.vhd:1755:9 */
  always @(posedge clk_18m)
    n873 <= n723;
  initial
    n873 = 8'b00000000;
  /*# top_asic.vhd:1755:9 */
  always @(posedge clk_18m)
    n874 <= dbgx_meta;
  initial
    n874 = 8'b00000000;
  /*# top_asic.vhd:1755:9 */
  always @(posedge clk_18m)
    n875 <= dbg_scan_mask_int;
  initial
    n875 = 8'b00000000;
  /*# top_asic.vhd:1755:9 */
  always @(posedge clk_18m)
    n876 <= dbgw_meta;
  initial
    n876 = 8'b00000000;
  /*# top_asic.vhd:988:9 */
  always @(negedge clk_18m)
    n877 <= sdata_in_A;
  initial
    n877 = 1'b0;
  /*# top_asic.vhd:988:9 */
  always @(negedge clk_18m)
    n878 <= sdata_in_B;
  initial
    n878 = 1'b0;
  /*# top_asic.vhd:996:9 */
  always @(posedge clk_18m)
    n879 <= sd_a_f;
  initial
    n879 = 1'b0;
  /*# top_asic.vhd:996:9 */
  always @(posedge clk_18m)
    n880 <= sd_b_f;
  initial
    n880 = 1'b0;
  /*# top_asic.vhd:996:9 */
  always @(posedge clk_18m)
    n881 <= n240;
  initial
    n881 = 8'b00000000;
  /*# top_asic.vhd:996:9 */
  always @(posedge clk_18m)
    n882 <= n242;
  initial
    n882 = 8'b00000000;
  /*# top_asic.vhd:996:9 */
  assign n883 = n222 ? act_a : act_a_l;
  /*# top_asic.vhd:996:9 */
  always @(posedge clk_18m)
    n884 <= n883;
  initial
    n884 = 8'b00000000;
  /*# top_asic.vhd:996:9 */
  assign n885 = n222 ? act_b : act_b_l;
  /*# top_asic.vhd:996:9 */
  always @(posedge clk_18m)
    n886 <= n885;
  initial
    n886 = 8'b00000000;
  /*# top_asic.vhd:996:9 */
  always @(posedge clk_18m)
    n887 <= n220;
  initial
    n887 = 8'b00000000;
  /*# top_asic.vhd:996:9 */
  always @(posedge clk_18m)
    n888 <= lrclk_int;
  initial
    n888 = 1'b0;
  /*# top_asic.vhd:1203:9 */
  always @(posedge clk_50m_board)
    n889 <= pll_locked;
  initial
    n889 = 1'b0;
  /*# top_asic.vhd:1203:9 */
  always @(posedge clk_50m_board)
    n890 <= pll_lock_s1;
  initial
    n890 = 1'b0;
  /*# top_asic.vhd:1203:9 */
  always @(posedge clk_50m_board)
    n891 <= pll_lock_s2;
  initial
    n891 = 1'b0;
  /*# top_asic.vhd:1203:9 */
  assign n892 = n356 ? n358 : pll_drop;
  /*# top_asic.vhd:1203:9 */
  always @(posedge clk_50m_board)
    n893 <= n892;
  initial
    n893 = 8'b00000000;
  /*# top_asic.vhd:1203:9 */
  assign n894 = n356 ? 1'b1 : pll_ever_lost;
  /*# top_asic.vhd:1203:9 */
  always @(posedge clk_50m_board)
    n895 <= n894;
  initial
    n895 = 1'b0;
  /*# top_asic.vhd:1203:9 */
  always @(posedge clk_50m_board)
    n896 <= n371;
  initial
    n896 = 1'b0;
  /*# top_asic.vhd:1755:9 */
  always @(posedge clk_18m)
    n897 <= rst_ever;
  initial
    n897 = 1'b0;
  /*# top_asic.vhd:1755:9 */
  always @(posedge clk_18m)
    n898 <= rst_meta;
  initial
    n898 = 1'b0;
  /*# top_asic.vhd:1755:9 */
  always @(posedge clk_18m)
    n899 <= pll_ever_lost;
  initial
    n899 = 1'b0;
  /*# top_asic.vhd:1755:9 */
  always @(posedge clk_18m)
    n900 <= pll_lost_meta;
  initial
    n900 = 1'b0;
  /*# top_asic.vhd:1755:9 */
  always @(posedge clk_18m)
    n901 <= dbg_health_int;
  initial
    n901 = 8'b00000000;
  /*# top_asic.vhd:1755:9 */
  always @(posedge clk_18m)
    n902 <= dbgy_meta;
  initial
    n902 = 8'b00000000;
  /*# top_asic.vhd:1755:9 */
  always @(posedge clk_18m)
    n903 <= dbg_ot_int;
  initial
    n903 = 8'b00000000;
  /*# top_asic.vhd:1755:9 */
  always @(posedge clk_18m)
    n904 <= dbgz_meta;
  initial
    n904 = 8'b00000000;
  /*# top_asic.vhd:1203:9 */
  always @(posedge clk_50m_board)
    n905 <= adc_rst_n_int;
  initial
    n905 = 1'b0;
  /*# top_asic.vhd:1203:9 */
  assign n906 = adc_rst_n_int ? 1'b1 : rst_seen;
  /*# top_asic.vhd:1203:9 */
  always @(posedge clk_50m_board)
    n907 <= n906;
  initial
    n907 = 1'b0;
  /*# top_asic.vhd:1203:9 */
  always @(posedge clk_50m_board)
    n908 <= n374;
  initial
    n908 = 8'b00000000;
  /*# top_asic.vhd:996:9 */
  always @(posedge clk_18m)
    n909 <= n246;
  initial
    n909 = 16'b0000000000000000;
  /*# top_asic.vhd:1755:9 */
  always @(posedge clk_18m)
    n910 <= n719;
  initial
    n910 = 8'b00000000;
  /*# top_asic.vhd:1755:9 */
  always @(posedge clk_18m)
    n911 <= dbgs_meta;
  initial
    n911 = 8'b00000000;
  /*# top_asic.vhd:1638:9 */
  always @(posedge rmii_ref_clk)
    n912 <= n589;
  initial
    n912 = 48'b101000001010110110011111001000100100101101101110;
  /*# top_asic.vhd:1335:9 */
  always @(posedge clk_18m)
    n913 <= n458;
  initial
    n913 = 26'b00000000000000000000000000;
  /*# top_asic.vhd:1026:21 */
  assign n914 = n226[2]; // extract
  /*# top_asic.vhd:1026:21 */
  assign n915 = ~n914;
  /*# top_asic.vhd:1026:21 */
  assign n916 = n226[1]; // extract
  /*# top_asic.vhd:1026:21 */
  assign n917 = ~n916;
  /*# top_asic.vhd:1026:21 */
  assign n918 = n915 & n917;
  /*# top_asic.vhd:1026:21 */
  assign n919 = n915 & n916;
  /*# top_asic.vhd:1026:21 */
  assign n920 = n914 & n917;
  /*# top_asic.vhd:1026:21 */
  assign n921 = n914 & n916;
  /*# top_asic.vhd:1026:21 */
  assign n922 = n226[0]; // extract
  /*# top_asic.vhd:1026:21 */
  assign n923 = ~n922;
  /*# top_asic.vhd:1026:21 */
  assign n924 = n918 & n923;
  /*# top_asic.vhd:1026:21 */
  assign n925 = n918 & n922;
  /*# top_asic.vhd:1026:21 */
  assign n926 = n919 & n923;
  /*# top_asic.vhd:1026:21 */
  assign n927 = n919 & n922;
  /*# top_asic.vhd:1026:21 */
  assign n928 = n920 & n923;
  /*# top_asic.vhd:1026:21 */
  assign n929 = n920 & n922;
  /*# top_asic.vhd:1026:21 */
  assign n930 = n921 & n923;
  /*# top_asic.vhd:1026:21 */
  assign n931 = n921 & n922;
  /*# top_asic.vhd:1026:21 */
  assign n932 = act_a[0]; // extract
  /*# top_asic.vhd:1026:21 */
  assign n933 = n924 ? 1'b1 : n932;
  /*# top_asic.vhd:1026:21 */
  assign n934 = act_a[1]; // extract
  /*# top_asic.vhd:1026:21 */
  assign n935 = n925 ? 1'b1 : n934;
  /*# top_asic.vhd:1026:21 */
  assign n936 = act_a[2]; // extract
  /*# top_asic.vhd:1026:21 */
  assign n937 = n926 ? 1'b1 : n936;
  /*# top_asic.vhd:1026:21 */
  assign n938 = act_a[3]; // extract
  /*# top_asic.vhd:1026:21 */
  assign n939 = n927 ? 1'b1 : n938;
  /*# top_asic.vhd:1026:21 */
  assign n940 = act_a[4]; // extract
  /*# top_asic.vhd:1026:21 */
  assign n941 = n928 ? 1'b1 : n940;
  /*# top_asic.vhd:1026:21 */
  assign n942 = act_a[5]; // extract
  /*# top_asic.vhd:1026:21 */
  assign n943 = n929 ? 1'b1 : n942;
  /*# top_asic.vhd:1026:21 */
  assign n944 = act_a[6]; // extract
  /*# top_asic.vhd:1026:21 */
  assign n945 = n930 ? 1'b1 : n944;
  /*# top_asic.vhd:1026:21 */
  assign n946 = act_a[7]; // extract
  /*# top_asic.vhd:1026:21 */
  assign n947 = n931 ? 1'b1 : n946;
  /*# top_asic.vhd:1026:21 */
  assign n948 = {n947, n945, n943, n941, n939, n937, n935, n933};
  /*# top_asic.vhd:1029:21 */
  assign n949 = n233[2]; // extract
  /*# top_asic.vhd:1029:21 */
  assign n950 = ~n949;
  /*# top_asic.vhd:1029:21 */
  assign n951 = n233[1]; // extract
  /*# top_asic.vhd:1029:21 */
  assign n952 = ~n951;
  /*# top_asic.vhd:1029:21 */
  assign n953 = n950 & n952;
  /*# top_asic.vhd:1029:21 */
  assign n954 = n950 & n951;
  /*# top_asic.vhd:1029:21 */
  assign n955 = n949 & n952;
  /*# top_asic.vhd:1029:21 */
  assign n956 = n949 & n951;
  /*# top_asic.vhd:1029:21 */
  assign n957 = n233[0]; // extract
  /*# top_asic.vhd:1029:21 */
  assign n958 = ~n957;
  /*# top_asic.vhd:1029:21 */
  assign n959 = n953 & n958;
  /*# top_asic.vhd:1029:21 */
  assign n960 = n953 & n957;
  /*# top_asic.vhd:1029:21 */
  assign n961 = n954 & n958;
  /*# top_asic.vhd:1029:21 */
  assign n962 = n954 & n957;
  /*# top_asic.vhd:1029:21 */
  assign n963 = n955 & n958;
  /*# top_asic.vhd:1029:21 */
  assign n964 = n955 & n957;
  /*# top_asic.vhd:1029:21 */
  assign n965 = n956 & n958;
  /*# top_asic.vhd:1029:21 */
  assign n966 = n956 & n957;
  /*# top_asic.vhd:1029:21 */
  assign n967 = act_b[0]; // extract
  /*# top_asic.vhd:1029:21 */
  assign n968 = n959 ? 1'b1 : n967;
  /*# top_asic.vhd:1029:21 */
  assign n969 = act_b[1]; // extract
  /*# top_asic.vhd:1029:21 */
  assign n970 = n960 ? 1'b1 : n969;
  /*# top_asic.vhd:1029:21 */
  assign n971 = act_b[2]; // extract
  /*# top_asic.vhd:1029:21 */
  assign n972 = n961 ? 1'b1 : n971;
  /*# top_asic.vhd:1029:21 */
  assign n973 = act_b[3]; // extract
  /*# top_asic.vhd:1029:21 */
  assign n974 = n962 ? 1'b1 : n973;
  /*# top_asic.vhd:1029:21 */
  assign n975 = act_b[4]; // extract
  /*# top_asic.vhd:1029:21 */
  assign n976 = n963 ? 1'b1 : n975;
  /*# top_asic.vhd:1029:21 */
  assign n977 = act_b[5]; // extract
  /*# top_asic.vhd:1029:21 */
  assign n978 = n964 ? 1'b1 : n977;
  /*# top_asic.vhd:1029:21 */
  assign n979 = act_b[6]; // extract
  /*# top_asic.vhd:1029:21 */
  assign n980 = n965 ? 1'b1 : n979;
  /*# top_asic.vhd:1029:21 */
  assign n981 = act_b[7]; // extract
  /*# top_asic.vhd:1029:21 */
  assign n982 = n966 ? 1'b1 : n981;
  /*# top_asic.vhd:1029:21 */
  assign n983 = {n982, n980, n978, n976, n974, n972, n970, n968};
endmodule
