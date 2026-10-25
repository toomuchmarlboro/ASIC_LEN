// DO NOT EDIT. Regenerate with synth/convert_vhdl.sh; see notes/conversion.md.
// Generated from legacy/rtl/top_system.vhd with patches/0001..0005 applied,
// by `ghdl --synth --std=08 --latches --out=verilog top_system`, which converts
// the whole hierarchy in one pass so the top's generic values are applied.
// Source: UATR_TDM commit c1fc108c68fad7cef11b884a3e889c5dd4281cc6, vendored in legacy/rtl.
// GHDL 6.0.0 (mcode). Module names are the VHDL entity names; GHDL's
// architecture/generic suffixes are stripped.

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
   output bclk_out,
   output lrclk_out,
   input  sdata_in_A,
   input  sdata_in_B,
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
   output buffer_state);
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
  wire [383:0] decim_data;
  wire decim_valid;
  wire [383:0] fmt_data;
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
  localparam n86 = 1'b0;
  localparam n87 = 1'b0;
  localparam n88 = 1'b0;
  wire n90;
  wire n91;
  wire [25:0] n96;
  wire n99;
  wire n100;
  wire n101;
  wire n102;
  wire n103;
  wire n134;
  wire n137;
  localparam n139 = 1'b0;
  wire n141;
  wire n143;
  wire n145;
  wire n146;
  localparam n148 = 1'b0;
  wire n150;
  wire n152;
  wire n154;
  wire n155;
  wire n174;
  wire n175;
  wire n185;
  wire n186;
  wire [7:0] n188;
  wire [7:0] n190;
  wire n192;
  wire [15:0] n194;
  wire n195;
  wire [2:0] n196;
  wire [7:0] n201;
  wire n202;
  wire [2:0] n203;
  wire [7:0] n208;
  wire [7:0] n210;
  wire [7:0] n212;
  wire [15:0] n216;
  wire [1:0] n228;
  wire n229;
  wire [2:0] n230;
  wire [3:0] n231;
  wire [4:0] n232;
  wire [5:0] n233;
  wire [6:0] n234;
  wire [7:0] n235;
  wire [1:0] n237;
  wire [2:0] n238;
  wire [3:0] n239;
  wire [4:0] n240;
  wire [5:0] n241;
  wire [6:0] n242;
  wire [7:0] n243;
  wire n244;
  wire n245;
  wire n249;
  wire [1:0] n251;
  wire n259;
  wire [1:0] n261;
  wire n269;
  wire [1:0] n271;
  wire n276;
  wire n277;
  wire n278;
  wire n279;
  wire n280;
  wire n281;
  wire n282;
  wire n287;
  wire [21:0] n289;
  wire [21:0] n290;
  wire n293;
  wire [21:0] n295;
  wire n297;
  wire n305;
  wire [26:0] n307;
  wire [26:0] n308;
  wire n311;
  wire [26:0] n313;
  wire n315;
  wire n322;
  wire n323;
  wire n325;
  wire n326;
  wire [7:0] n328;
  wire n332;
  wire n334;
  wire n335;
  wire [7:0] n337;
  wire n339;
  wire [7:0] n340;
  wire n341;
  wire [7:0] n344;
  wire n359;
  wire [26:0] n361;
  wire [26:0] n362;
  wire n364;
  wire n366;
  wire n368;
  wire n370;
  wire [26:0] n372;
  wire n374;
  wire n376;
  wire n383;
  wire n416;
  wire n418;
  wire n419;
  wire n420;
  wire n421;
  wire n423;
  wire [25:0] n428;
  wire n431;
  wire n433;
  wire n438;
  wire n439;
  wire [1:0] n441;
  wire [1:0] n443;
  wire [1:0] n444;
  wire n446;
  wire n447;
  wire n448;
  wire n450;
  wire n451;
  wire n452;
  wire [1:0] n454;
  wire [1:0] n456;
  wire [1:0] n457;
  wire [1:0] n459;
  wire n463;
  wire n464;
  wire n466;
  wire n467;
  wire n470;
  wire [7:0] n471;
  wire n473;
  wire [7:0] n474;
  wire n477;
  wire n478;
  wire n481;
  wire n482;
  wire u_master_n485;
  wire \u_master.bclk_out ;
  wire n490;
  wire [191:0] u_rx_a_n491;
  wire [191:0] u_rx_b_n494;
  wire [383:0] u_merge_n497;
  wire u_merge_n498;
  wire [383:0] u_decim_n503;
  wire u_decim_n504;
  wire \u_decim.saturated ;
  wire [383:0] n513;
  wire n514;
  wire u_fmt_n515;
  wire [7:0] u_fmt_n516;
  wire u_fmt_n517;
  wire \u_fifo.rdempty ;
  wire \u_fifo.wrfull ;
  wire [7:0] u_rmii_rx_n525;
  wire u_rmii_rx_n526;
  wire u_rmii_rx_n527;
  wire u_rmii_rx_n528;
  localparam [47:0] n537 = 48'b110111101010110110111110111011110000000000000001;
  localparam [31:0] n538 = 32'b11000000101010000000001101100101;
  localparam [31:0] n539 = 32'b11000000101010000000001100001010;
  localparam [15:0] n540 = 16'b0001001110001101;
  wire u_udp_n541;
  wire u_udp_n542;
  wire [7:0] u_udp_n543;
  wire [47:0] n558;
  wire [47:0] n560;
  wire [47:0] u_arp_n563;
  wire u_arp_n564;
  wire u_arp_n565;
  wire [7:0] u_arp_n566;
  wire u_rmii_n575;
  wire u_rmii_n576;
  wire u_rmii_n577;
  wire [1:0] u_rmii_n578;
  wire [7:0] u_i2c_master_n587;
  wire u_i2c_master_n588;
  wire u_i2c_master_n589;
  wire u_i2c_master_n590;
  wire u_i2c_master_n591;
  wire u_i2c_master_n592;
  wire u_i2c_master_n593;
  wire u_i2c_master_n594;
  wire u_i2c_master_n595;
  wire u_i2c_master_n596;
  wire u_i2c_master_n597;
  wire u_i2c_master_n598;
  wire u_i2c_master_n599;
  wire u_adau_sequencer_n626;
  wire u_adau_sequencer_n627;
  wire u_adau_sequencer_n628;
  wire [6:0] u_adau_sequencer_n629;
  wire [7:0] u_adau_sequencer_n630;
  wire [7:0] u_adau_sequencer_n631;
  wire u_adau_sequencer_n632;
  wire u_adau_sequencer_n633;
  wire u_adau_sequencer_n634;
  wire u_adau_sequencer_n635;
  wire u_adau_sequencer_n636;
  wire [7:0] u_adau_sequencer_n639;
  wire [7:0] u_adau_sequencer_n640;
  wire [7:0] u_adau_sequencer_n641;
  wire [7:0] u_adau_sequencer_n642;
  wire [7:0] u_adau_sequencer_n643;
  wire [7:0] u_adau_sequencer_n644;
  wire [7:0] \u_adau_sequencer.dbg_rd_pll ;
  wire [7:0] \u_adau_sequencer.dbg_rd_sai ;
  wire n686;
  wire [1:0] n687;
  wire [2:0] n688;
  wire [4:0] n689;
  wire [7:0] n690;
  wire n691;
  wire [1:0] n692;
  wire [5:0] n693;
  wire [7:0] n694;
  wire u_udp_rx_n720;
  wire [1:0] u_udp_rx_n721;
  wire [1:0] u_udp_rx_n722;
  wire [7:0] u_udp_rx_n723;
  wire [7:0] u_udp_rx_n724;
  wire \u_udp_rx.udp_flags_wr ;
  reg [1:0] n738;
  reg [1:0] n739;
  reg [1:0] n740;
  reg [25:0] n741;
  reg [21:0] n742;
  reg n743;
  reg [26:0] n744;
  reg n745;
  reg [26:0] n746;
  reg n747;
  reg n748;
  reg [1:0] n749;
  reg n750;
  reg n751;
  reg n752;
  reg n753;
  reg [7:0] n754;
  reg [7:0] n755;
  reg [7:0] n756;
  reg [7:0] n757;
  reg [7:0] n758;
  reg [7:0] n759;
  reg [7:0] n760;
  reg [7:0] n761;
  reg [7:0] n762;
  reg [7:0] n763;
  reg n764;
  reg n765;
  reg n766;
  reg n767;
  reg [7:0] n768;
  reg [7:0] n769;
  wire [7:0] n770;
  reg [7:0] n771;
  wire [7:0] n772;
  reg [7:0] n773;
  reg [7:0] n774;
  reg n775;
  reg n776;
  reg n777;
  reg n778;
  wire [7:0] n779;
  reg [7:0] n780;
  wire n781;
  reg n782;
  reg n783;
  reg n784;
  reg n785;
  reg n786;
  reg n787;
  reg [7:0] n788;
  reg [7:0] n789;
  reg [7:0] n790;
  reg [7:0] n791;
  reg n792;
  wire n793;
  reg n794;
  reg [7:0] n795;
  reg [15:0] n796;
  reg [7:0] n797;
  reg [7:0] n798;
  reg [47:0] n799;
  reg [25:0] n800;
  wire n801;
  wire n802;
  wire n803;
  wire n804;
  wire n805;
  wire n806;
  wire n807;
  wire n808;
  wire n809;
  wire n810;
  wire n811;
  wire n812;
  wire n813;
  wire n814;
  wire n815;
  wire n816;
  wire n817;
  wire n818;
  wire n819;
  wire n820;
  wire n821;
  wire n822;
  wire n823;
  wire n824;
  wire n825;
  wire n826;
  wire n827;
  wire n828;
  wire n829;
  wire n830;
  wire n831;
  wire n832;
  wire n833;
  wire n834;
  wire [7:0] n835;
  wire n836;
  wire n837;
  wire n838;
  wire n839;
  wire n840;
  wire n841;
  wire n842;
  wire n843;
  wire n844;
  wire n845;
  wire n846;
  wire n847;
  wire n848;
  wire n849;
  wire n850;
  wire n851;
  wire n852;
  wire n853;
  wire n854;
  wire n855;
  wire n856;
  wire n857;
  wire n858;
  wire n859;
  wire n860;
  wire n861;
  wire n862;
  wire n863;
  wire n864;
  wire n865;
  wire n866;
  wire n867;
  wire n868;
  wire n869;
  wire [7:0] n870;
  assign adc_rst_n = adc_rst_n_int; //(module output)
  assign test_led = n100; //(module output)
  assign debug_led_rx = n134; //(module output)
  assign debug_led_tx = n137; //(module output)
  assign en_15v = en_15v_int; //(module output)
  assign en_48v = en_48v_drv; //(module output)
  assign i2c_scl_o = n139; //(module output)
  assign i2c_scl_oe = n146; //(module output)
  assign i2c_sda_o = n148; //(module output)
  assign i2c_sda_oe = n155; //(module output)
  assign bclk_out = n423; //(module output)
  assign lrclk_out = n433; //(module output)
  assign phy_rst_n = phy_rst_n_int; //(module output)
  assign rmii_tx_en = u_rmii_n577; //(module output)
  assign rmii_txd = u_rmii_n578; //(module output)
  assign eth_mdc = n86; //(module output)
  assign eth_mdio_o = n87; //(module output)
  assign eth_mdio_oe = n88; //(module output)
  assign buffer_state = n90; //(module output)
  /*# top_asic.vhd:356:12 */
  assign clk_18m = clk_24m576; // (signal)
  /*# top_asic.vhd:357:12 */
  assign pll_locked = rst_n; // (signal)
  /*# top_asic.vhd:358:12 */
  assign sys_rst = n244; // (signal)
  /*# top_asic.vhd:359:12 */
  assign sys_rst_n = n245; // (signal)
  /*# top_asic.vhd:366:12 */
  assign rst_sync_a = n738; // (signal)
  /*# top_asic.vhd:367:12 */
  assign rst_sync_r = n739; // (signal)
  /*# top_asic.vhd:368:12 */
  assign rst_sync_b = n740; // (signal)
  /*# top_asic.vhd:369:12 */
  assign sys_rst_a = n277; // (signal)
  /*# top_asic.vhd:370:12 */
  assign sys_rst_r = n279; // (signal)
  /*# top_asic.vhd:371:12 */
  assign sys_rst_b = n281; // (signal)
  /*# top_asic.vhd:372:12 */
  assign sys_rst_r_n = n282; // (signal)
  /*# top_asic.vhd:375:12 */
  always @*
    clk_div = n741; // (isignal)
  initial
    clk_div = 26'b00000000000000000000000000;
  /*# top_asic.vhd:380:12 */
  always @*
    phy_rst_cnt = n742; // (isignal)
  initial
    phy_rst_cnt = 22'b0000000000000000000000;
  /*# top_asic.vhd:381:12 */
  always @*
    phy_rst_n_int = n743; // (isignal)
  initial
    phy_rst_n_int = 1'b0;
  /*# top_asic.vhd:384:12 */
  always @*
    adc_rst_cnt = n744; // (isignal)
  initial
    adc_rst_cnt = 27'b000000000000000000000000000;
  /*# top_asic.vhd:385:12 */
  always @*
    adc_rst_n_int = n745; // (isignal)
  initial
    adc_rst_n_int = 1'b0;
  /*# top_asic.vhd:388:12 */
  always @*
    pwr_cnt = n746; // (isignal)
  initial
    pwr_cnt = 27'b000000000000000000000000000;
  /*# top_asic.vhd:389:12 */
  always @*
    en_15v_int = n747; // (isignal)
  initial
    en_15v_int = 1'b0;
  /*# top_asic.vhd:390:12 */
  always @*
    en_48v_int = n748; // (isignal)
  initial
    en_48v_int = 1'b0;
  /*# top_asic.vhd:391:12 */
  always @*
    udp_flags_int = u_udp_rx_n724; // (isignal)
  initial
    udp_flags_int = 8'b00000000;
  /*# top_asic.vhd:395:12 */
  always @*
    en_48v_drv = n421; // (isignal)
  initial
    en_48v_drv = 1'b0;
  /*# top_asic.vhd:396:12 */
  assign en48_permit = n383; // (signal)
  /*# top_asic.vhd:403:12 */
  assign ph_wd_gate = n416; // (signal)
  /*# top_asic.vhd:406:12 */
  always @*
    active_tx = n749; // (isignal)
  initial
    active_tx = 2'b00;
  /*# top_asic.vhd:442:12 */
  assign lrclk_int = u_master_n485; // (signal)
  /*# top_asic.vhd:443:12 */
  assign ch_data_a_int = u_rx_a_n491; // (signal)
  /*# top_asic.vhd:444:12 */
  assign ch_data_b_int = u_rx_b_n494; // (signal)
  /*# top_asic.vhd:445:12 */
  assign tdm16_out_int = u_merge_n497; // (signal)
  /*# top_asic.vhd:446:12 */
  assign tdm16_val_int = u_merge_n498; // (signal)
  /*# top_asic.vhd:449:12 */
  assign decim_data = u_decim_n503; // (signal)
  /*# top_asic.vhd:450:12 */
  assign decim_valid = u_decim_n504; // (signal)
  /*# top_asic.vhd:466:12 */
  assign fmt_data = n513; // (signal)
  /*# top_asic.vhd:467:12 */
  assign fmt_valid = n514; // (signal)
  /*# top_asic.vhd:470:12 */
  assign packet_ready_int = u_fmt_n517; // (signal)
  /*# top_asic.vhd:471:12 */
  assign fifo_wr_en_int = u_fmt_n515; // (signal)
  /*# top_asic.vhd:472:12 */
  assign fifo_wr_data_int = u_fmt_n516; // (signal)
  /*# top_asic.vhd:473:12 */
  assign fifo_rd_en_int = u_udp_n541; // (signal)
  /*# top_asic.vhd:477:12 */
  assign rx_data_int = u_rmii_rx_n525; // (signal)
  /*# top_asic.vhd:478:12 */
  assign rx_valid_int = u_rmii_rx_n526; // (signal)
  /*# top_asic.vhd:479:12 */
  assign rx_end_int = u_rmii_rx_n527; // (signal)
  /*# top_asic.vhd:480:12 */
  assign rx_error_int = u_rmii_rx_n528; // (signal)
  /*# top_asic.vhd:483:12 */
  assign udp_tx_start_int = u_udp_n542; // (signal)
  /*# top_asic.vhd:484:12 */
  assign udp_tx_data_int = u_udp_n543; // (signal)
  /*# top_asic.vhd:485:12 */
  assign udp_tx_ready_int = n482; // (signal)
  /*# top_asic.vhd:488:12 */
  assign arp_tx_req_int = u_arp_n565; // (signal)
  /*# top_asic.vhd:489:12 */
  assign arp_tx_data_int = u_arp_n566; // (signal)
  /*# top_asic.vhd:490:12 */
  assign arp_tx_ready_int = n478; // (signal)
  /*# top_asic.vhd:493:12 */
  assign tx_start_int = n464; // (signal)
  /*# top_asic.vhd:494:12 */
  assign tx_data_int = n471; // (signal)
  /*# top_asic.vhd:495:12 */
  assign tx_ready_int = u_rmii_n575; // (signal)
  /*# top_asic.vhd:496:12 */
  assign tx_busy_int = u_rmii_n576; // (signal)
  /*# top_asic.vhd:499:12 */
  assign i2c_ena_int = u_adau_sequencer_n628; // (signal)
  /*# top_asic.vhd:500:12 */
  assign i2c_addr_int = u_adau_sequencer_n629; // (signal)
  /*# top_asic.vhd:501:12 */
  assign i2c_reg_addr_int = u_adau_sequencer_n630; // (signal)
  /*# top_asic.vhd:502:12 */
  assign i2c_data_wr_int = u_adau_sequencer_n631; // (signal)
  /*# top_asic.vhd:503:12 */
  assign i2c_busy_int = u_i2c_master_n588; // (signal)
  /*# top_asic.vhd:504:12 */
  assign i2c_ack_err_int = u_i2c_master_n589; // (signal)
  /*# top_asic.vhd:505:12 */
  assign i2c_stuck_int = u_i2c_master_n591; // (signal)
  /*# top_asic.vhd:506:12 */
  assign i2c_scl_stuck = u_i2c_master_n592; // (signal)
  /*# top_asic.vhd:507:12 */
  assign i2c_sda_stuck = u_i2c_master_n593; // (signal)
  /*# top_asic.vhd:508:12 */
  assign i2c_rd_mode_int = u_adau_sequencer_n632; // (signal)
  /*# top_asic.vhd:509:12 */
  assign m_scl_o = u_i2c_master_n598; // (signal)
  /*# top_asic.vhd:509:21 */
  assign m_sda_o = u_i2c_master_n599; // (signal)
  /*# top_asic.vhd:509:30 */
  assign m_scl_i = n174; // (signal)
  /*# top_asic.vhd:509:39 */
  assign m_sda_i = n175; // (signal)
  /*# top_asic.vhd:516:12 */
  assign scl_i_meta = n750; // (signal)
  /*# top_asic.vhd:516:24 */
  assign scl_i_sync = n751; // (signal)
  /*# top_asic.vhd:517:12 */
  assign sda_i_meta = n752; // (signal)
  /*# top_asic.vhd:517:24 */
  assign sda_i_sync = n753; // (signal)
  /*# top_asic.vhd:518:12 */
  assign i2c_scl_drv_ok = u_i2c_master_n594; // (signal)
  /*# top_asic.vhd:518:28 */
  assign i2c_sda_drv_ok = u_i2c_master_n595; // (signal)
  /*# top_asic.vhd:518:44 */
  assign i2c_st_done = u_i2c_master_n596; // (signal)
  /*# top_asic.vhd:519:12 */
  assign i2c_recovered = u_i2c_master_n597; // (signal)
  /*# top_asic.vhd:520:12 */
  assign dbg_status2_int = n235; // (signal)
  /*# top_asic.vhd:521:12 */
  always @*
    dbgt_meta = n754; // (isignal)
  initial
    dbgt_meta = 8'b00000000;
  /*# top_asic.vhd:521:23 */
  always @*
    dbgt_sync = n755; // (isignal)
  initial
    dbgt_sync = 8'b00000000;
  /*# top_asic.vhd:522:12 */
  always @*
    dbgu_meta = n756; // (isignal)
  initial
    dbgu_meta = 8'b00000000;
  /*# top_asic.vhd:522:23 */
  always @*
    dbgu_sync = n757; // (isignal)
  initial
    dbgu_sync = 8'b00000000;
  /*# top_asic.vhd:523:12 */
  always @*
    dbgv_meta = n758; // (isignal)
  initial
    dbgv_meta = 8'b00000000;
  /*# top_asic.vhd:523:23 */
  always @*
    dbgv_sync = n759; // (isignal)
  initial
    dbgv_sync = 8'b00000000;
  /*# top_asic.vhd:524:12 */
  assign i2c_probe_int = u_adau_sequencer_n633; // (signal)
  /*# top_asic.vhd:524:27 */
  assign i2c_addr_nack_int = u_i2c_master_n590; // (signal)
  /*# top_asic.vhd:525:12 */
  assign dbg_scan_cnt_int = u_adau_sequencer_n639; // (signal)
  /*# top_asic.vhd:525:30 */
  assign dbg_scan_addr_int = u_adau_sequencer_n640; // (signal)
  /*# top_asic.vhd:526:12 */
  assign dbg_scan_mask_int = u_adau_sequencer_n641; // (signal)
  /*# top_asic.vhd:527:12 */
  assign dbg_vfy_mask_int = u_adau_sequencer_n644; // (signal)
  /*# top_asic.vhd:528:12 */
  always @*
    dbgx_meta = n760; // (isignal)
  initial
    dbgx_meta = 8'b00000000;
  /*# top_asic.vhd:528:23 */
  always @*
    dbgx_sync = n761; // (isignal)
  initial
    dbgx_sync = 8'b00000000;
  /*# top_asic.vhd:529:12 */
  always @*
    dbgw_meta = n762; // (isignal)
  initial
    dbgw_meta = 8'b00000000;
  /*# top_asic.vhd:529:23 */
  always @*
    dbgw_sync = n763; // (isignal)
  initial
    dbgw_sync = 8'b00000000;
  /*# top_asic.vhd:544:12 */
  always @*
    sd_a_f = n764; // (isignal)
  initial
    sd_a_f = 1'b0;
  /*# top_asic.vhd:544:20 */
  always @*
    sd_b_f = n765; // (isignal)
  initial
    sd_b_f = 1'b0;
  /*# top_asic.vhd:545:12 */
  always @*
    sd_a_d = n766; // (isignal)
  initial
    sd_a_d = 1'b0;
  /*# top_asic.vhd:545:20 */
  always @*
    sd_b_d = n767; // (isignal)
  initial
    sd_b_d = 1'b0;
  /*# top_asic.vhd:548:12 */
  always @*
    act_a = n768; // (isignal)
  initial
    act_a = 8'b00000000;
  /*# top_asic.vhd:548:19 */
  always @*
    act_b = n769; // (isignal)
  initial
    act_b = 8'b00000000;
  /*# top_asic.vhd:549:12 */
  always @*
    act_a_l = n771; // (isignal)
  initial
    act_a_l = 8'b00000000;
  /*# top_asic.vhd:549:21 */
  always @*
    act_b_l = n773; // (isignal)
  initial
    act_b_l = 8'b00000000;
  /*# top_asic.vhd:551:12 */
  always @*
    slot_cnt = n774; // (isignal)
  initial
    slot_cnt = 8'b00000000;
  /*# top_asic.vhd:552:12 */
  always @*
    lr_d = n775; // (isignal)
  initial
    lr_d = 1'b0;
  /*# top_asic.vhd:568:12 */
  always @*
    pll_lock_s1 = n776; // (isignal)
  initial
    pll_lock_s1 = 1'b0;
  /*# top_asic.vhd:569:12 */
  always @*
    pll_lock_s2 = n777; // (isignal)
  initial
    pll_lock_s2 = 1'b0;
  /*# top_asic.vhd:570:12 */
  always @*
    pll_lock_d = n778; // (isignal)
  initial
    pll_lock_d = 1'b0;
  /*# top_asic.vhd:571:12 */
  always @*
    pll_drop = n780; // (isignal)
  initial
    pll_drop = 8'b00000000;
  /*# top_asic.vhd:576:12 */
  always @*
    pll_ever_lost = n782; // (isignal)
  initial
    pll_ever_lost = 1'b0;
  /*# top_asic.vhd:582:12 */
  always @*
    rst_ever = n783; // (isignal)
  initial
    rst_ever = 1'b0;
  /*# top_asic.vhd:583:12 */
  always @*
    rst_meta = n784; // (isignal)
  initial
    rst_meta = 1'b0;
  /*# top_asic.vhd:583:22 */
  always @*
    rst_sync = n785; // (isignal)
  initial
    rst_sync = 1'b0;
  /*# top_asic.vhd:584:12 */
  always @*
    pll_lost_meta = n786; // (isignal)
  initial
    pll_lost_meta = 1'b0;
  /*# top_asic.vhd:584:27 */
  always @*
    pll_lost_sync = n787; // (isignal)
  initial
    pll_lost_sync = 1'b0;
  /*# top_asic.vhd:589:12 */
  always @*
    dbgy_meta = n788; // (isignal)
  initial
    dbgy_meta = 8'b00000000;
  /*# top_asic.vhd:589:23 */
  always @*
    dbgy_sync = n789; // (isignal)
  initial
    dbgy_sync = 8'b00000000;
  /*# top_asic.vhd:590:12 */
  always @*
    dbgz_meta = n790; // (isignal)
  initial
    dbgz_meta = 8'b00000000;
  /*# top_asic.vhd:590:23 */
  always @*
    dbgz_sync = n791; // (isignal)
  initial
    dbgz_sync = 8'b00000000;
  /*# top_asic.vhd:591:12 */
  always @*
    rst_n_d = n792; // (isignal)
  initial
    rst_n_d = 1'b0;
  /*# top_asic.vhd:592:12 */
  always @*
    rst_seen = n794; // (isignal)
  initial
    rst_seen = 1'b0;
  /*# top_asic.vhd:593:12 */
  always @*
    rst_drop = n795; // (isignal)
  initial
    rst_drop = 8'b00000000;
  /*# top_asic.vhd:594:12 */
  assign dbg_ot_int = u_adau_sequencer_n642; // (signal)
  /*# top_asic.vhd:595:12 */
  assign dbg_health_int = u_adau_sequencer_n643; // (signal)
  /*# top_asic.vhd:596:12 */
  always @*
    act_win = n796; // (isignal)
  initial
    act_win = 16'b0000000000000000;
  /*# top_asic.vhd:597:12 */
  assign i2c_data_rd_int = u_i2c_master_n587; // (signal)
  /*# top_asic.vhd:598:12 */
  assign adc_pll_lock_int = u_adau_sequencer_n635; // (signal)
  /*# top_asic.vhd:599:12 */
  assign adc_cfg_ok_int = u_adau_sequencer_n636; // (signal)
  /*# top_asic.vhd:606:12 */
  always @*
    dbgs_meta = n797; // (isignal)
  initial
    dbgs_meta = 8'b00000000;
  /*# top_asic.vhd:606:23 */
  always @*
    dbgs_sync = n798; // (isignal)
  initial
    dbgs_sync = 8'b00000000;
  /*# top_asic.vhd:607:12 */
  assign boot_done_int = u_adau_sequencer_n626; // (signal)
  /*# top_asic.vhd:608:12 */
  assign dbg_status_int = n243; // (signal)
  /*# top_asic.vhd:609:12 */
  assign i2c_fault_int = u_adau_sequencer_n634; // (signal)
  /*# top_asic.vhd:612:12 */
  always @*
    udp_rx_req_int = u_udp_rx_n720; // (isignal)
  initial
    udp_rx_req_int = 1'b0;
  /*# top_asic.vhd:613:12 */
  assign udp_rx_ack_int = u_adau_sequencer_n627; // (signal)
  /*# top_asic.vhd:614:12 */
  always @*
    udp_adc_sel_int = u_udp_rx_n721; // (isignal)
  initial
    udp_adc_sel_int = 2'b00;
  /*# top_asic.vhd:615:12 */
  always @*
    udp_ch_sel_int = u_udp_rx_n722; // (isignal)
  initial
    udp_ch_sel_int = 2'b00;
  /*# top_asic.vhd:616:12 */
  always @*
    udp_gain_int = u_udp_rx_n723; // (isignal)
  initial
    udp_gain_int = 8'b10100000;
  /*# top_asic.vhd:689:12 */
  always @*
    pc_mac_r = n799; // (isignal)
  initial
    pc_mac_r = 48'b101000001010110110011111001000100100101101101110;
  /*# top_asic.vhd:690:12 */
  assign arp_learn_mac = u_arp_n563; // (signal)
  /*# top_asic.vhd:691:12 */
  assign arp_learn_val = u_arp_n564; // (signal)
  /*# top_asic.vhd:796:14 */
  assign sdata_b_sel = n490; // (signal)
  /*# top_asic.vhd:797:14 */
  always @*
    lrclk_test = n431; // (isignal)
  initial
    lrclk_test = 1'b0;
  /*# top_asic.vhd:798:14 */
  always @*
    lrclk_div = n800; // (isignal)
  initial
    lrclk_div = 26'b00000000000000000000000000;
  /*# top_asic.vhd:822:32 */
  assign n90 = 1'b1 ? pll_locked : n91;
  /*# top_asic.vhd:822:66 */
  assign n91 = ~pll_locked;
  /*# top_asic.vhd:830:32 */
  assign n96 = clk_div + 26'b00000000000000000000000001;
  /*# top_asic.vhd:842:34 */
  assign n99 = clk_div[21]; // extract
  /*# top_asic.vhd:842:40 */
  assign n100 = i2c_stuck_int ? n99 : n102;
  /*# top_asic.vhd:843:34 */
  assign n101 = clk_div[23]; // extract
  /*# top_asic.vhd:843:12 */
  assign n102 = i2c_fault_int ? n101 : n103;
  /*# top_asic.vhd:844:34 */
  assign n103 = clk_div[25]; // extract
  /*# top_asic.vhd:878:25 */
  assign n134 = i2c_scl_stuck ? 1'b0 : 1'b1;
  /*# top_asic.vhd:879:25 */
  assign n137 = i2c_sda_stuck ? 1'b0 : 1'b1;
  /*# top_asic.vhd:894:52 */
  assign n141 = ~m_sda_o;
  /*# top_asic.vhd:894:40 */
  assign n143 = n141 & 1'b1;
  /*# top_asic.vhd:894:25 */
  assign n145 = 1'b0 | n143;
  /*# top_asic.vhd:893:23 */
  assign n146 = n145 ? 1'b1 : 1'b0;
  /*# top_asic.vhd:897:52 */
  assign n150 = ~m_scl_o;
  /*# top_asic.vhd:897:40 */
  assign n152 = n150 & 1'b1;
  /*# top_asic.vhd:897:25 */
  assign n154 = 1'b0 | n152;
  /*# top_asic.vhd:896:23 */
  assign n155 = n154 ? 1'b1 : 1'b0;
  /*# top_asic.vhd:916:27 */
  assign n174 = 1'b1 ? sda_i_sync : scl_i_sync;
  /*# top_asic.vhd:917:27 */
  assign n175 = 1'b1 ? scl_i_sync : sda_i_sync;
  /*# top_asic.vhd:998:41 */
  assign n185 = ~lr_d;
  /*# top_asic.vhd:998:32 */
  assign n186 = n185 & lrclk_int;
  /*# top_asic.vhd:1001:38 */
  assign n188 = slot_cnt + 8'b00000001;
  /*# top_asic.vhd:998:13 */
  assign n190 = n186 ? 8'b00000001 : n188;
  /*# top_asic.vhd:1004:24 */
  assign n192 = act_win == 16'b1111111111111111;
  /*# top_asic.vhd:1011:36 */
  assign n194 = act_win + 16'b0000000000000001;
  /*# top_asic.vhd:1013:27 */
  assign n195 = sd_a_f != sd_a_d;
  /*# top_asic.vhd:1014:46 */
  assign n196 = slot_cnt[7:5]; // extract
  /*# top_asic.vhd:1013:17 */
  assign n201 = n195 ? n835 : act_a;
  /*# top_asic.vhd:1016:27 */
  assign n202 = sd_b_f != sd_b_d;
  /*# top_asic.vhd:1017:46 */
  assign n203 = slot_cnt[7:5]; // extract
  /*# top_asic.vhd:1016:17 */
  assign n208 = n202 ? n870 : act_b;
  /*# top_asic.vhd:1004:13 */
  assign n210 = n192 ? 8'b00000000 : n201;
  /*# top_asic.vhd:1004:13 */
  assign n212 = n192 ? 8'b00000000 : n208;
  /*# top_asic.vhd:1004:13 */
  assign n216 = n192 ? 16'b0000000000000000 : n194;
  /*# top_asic.vhd:1055:22 */
  assign n228 = {1'b1, en_48v_drv};
  /*# top_asic.vhd:1056:37 */
  assign n229 = udp_flags_int[0]; // extract
  /*# top_asic.vhd:1056:22 */
  assign n230 = {n228, n229};
  /*# top_asic.vhd:1057:22 */
  assign n231 = {n230, en_48v_int};
  /*# top_asic.vhd:1058:22 */
  assign n232 = {n231, en48_permit};
  /*# top_asic.vhd:1059:22 */
  assign n233 = {n232, i2c_st_done};
  /*# top_asic.vhd:1060:22 */
  assign n234 = {n233, i2c_sda_drv_ok};
  /*# top_asic.vhd:1061:22 */
  assign n235 = {n234, i2c_scl_drv_ok};
  /*# top_asic.vhd:1074:21 */
  assign n237 = {1'b1, adc_cfg_ok_int};
  /*# top_asic.vhd:1075:21 */
  assign n238 = {n237, adc_pll_lock_int};
  /*# top_asic.vhd:1076:21 */
  assign n239 = {n238, boot_done_int};
  /*# top_asic.vhd:1077:21 */
  assign n240 = {n239, i2c_sda_stuck};
  /*# top_asic.vhd:1078:21 */
  assign n241 = {n240, i2c_scl_stuck};
  /*# top_asic.vhd:1079:21 */
  assign n242 = {n241, i2c_stuck_int};
  /*# top_asic.vhd:1080:21 */
  assign n243 = {n242, i2c_fault_int};
  /*# top_asic.vhd:1086:18 */
  assign n244 = ~pll_locked;
  /*# top_asic.vhd:1087:18 */
  assign n245 = ~sys_rst;
  /*# top_asic.vhd:1096:37 */
  assign n249 = rst_sync_a[0]; // extract
  /*# top_asic.vhd:1096:41 */
  assign n251 = {n249, 1'b1};
  /*# top_asic.vhd:1105:37 */
  assign n259 = rst_sync_r[0]; // extract
  /*# top_asic.vhd:1105:41 */
  assign n261 = {n259, 1'b1};
  /*# top_asic.vhd:1114:37 */
  assign n269 = rst_sync_b[0]; // extract
  /*# top_asic.vhd:1114:41 */
  assign n271 = {n269, 1'b1};
  /*# top_asic.vhd:1118:34 */
  assign n276 = rst_sync_a[1]; // extract
  /*# top_asic.vhd:1118:20 */
  assign n277 = ~n276;
  /*# top_asic.vhd:1119:34 */
  assign n278 = rst_sync_r[1]; // extract
  /*# top_asic.vhd:1119:20 */
  assign n279 = ~n278;
  /*# top_asic.vhd:1120:34 */
  assign n280 = rst_sync_b[1]; // extract
  /*# top_asic.vhd:1120:20 */
  assign n281 = ~n280;
  /*# top_asic.vhd:1121:30 */
  assign n282 = rst_sync_r[1]; // extract
  /*# top_asic.vhd:1137:32 */
  assign n287 = $unsigned(phy_rst_cnt) < $unsigned(22'b0001111010000100100000);
  /*# top_asic.vhd:1138:48 */
  assign n289 = phy_rst_cnt + 22'b0000000000000000000001;
  /*# top_asic.vhd:1137:17 */
  assign n290 = n287 ? n289 : phy_rst_cnt;
  /*# top_asic.vhd:1137:17 */
  assign n293 = n287 ? 1'b0 : 1'b1;
  /*# top_asic.vhd:1129:13 */
  assign n295 = sys_rst_b ? 22'b0000000000000000000000 : n290;
  /*# top_asic.vhd:1129:13 */
  assign n297 = sys_rst_b ? 1'b0 : n293;
  /*# top_asic.vhd:1178:32 */
  assign n305 = $unsigned(adc_rst_cnt) < $unsigned(27'b000010011000100101101000000);
  /*# top_asic.vhd:1179:50 */
  assign n307 = adc_rst_cnt + 27'b000000000000000000000000001;
  /*# top_asic.vhd:1178:17 */
  assign n308 = n305 ? n307 : adc_rst_cnt;
  /*# top_asic.vhd:1178:17 */
  assign n311 = n305 ? 1'b0 : 1'b1;
  /*# top_asic.vhd:1165:13 */
  assign n313 = sys_rst_b ? 27'b000000000000000000000000000 : n308;
  /*# top_asic.vhd:1165:13 */
  assign n315 = sys_rst_b ? 1'b0 : n311;
  /*# top_asic.vhd:1196:49 */
  assign n322 = ~pll_lock_s2;
  /*# top_asic.vhd:1196:33 */
  assign n323 = n322 & pll_lock_d;
  /*# top_asic.vhd:1196:68 */
  assign n325 = pll_drop != 8'b11111111;
  /*# top_asic.vhd:1196:55 */
  assign n326 = n325 & n323;
  /*# top_asic.vhd:1197:38 */
  assign n328 = pll_drop + 8'b00000001;
  /*# top_asic.vhd:1210:34 */
  assign n332 = rst_n_d & rst_seen;
  /*# top_asic.vhd:1210:65 */
  assign n334 = rst_drop != 8'b11111111;
  /*# top_asic.vhd:1210:52 */
  assign n335 = n334 & n332;
  /*# top_asic.vhd:1211:38 */
  assign n337 = rst_drop + 8'b00000001;
  /*# top_asic.vhd:1210:13 */
  assign n339 = n335 ? 1'b1 : rst_ever;
  /*# top_asic.vhd:1210:13 */
  assign n340 = n335 ? n337 : rst_drop;
  /*# top_asic.vhd:1208:13 */
  assign n341 = adc_rst_n_int ? rst_ever : n339;
  /*# top_asic.vhd:1208:13 */
  assign n344 = adc_rst_n_int ? rst_drop : n340;
  /*# top_asic.vhd:1248:28 */
  assign n359 = $unsigned(pwr_cnt) < $unsigned(27'b010111110101111000010000000);
  /*# top_asic.vhd:1249:40 */
  assign n361 = pwr_cnt + 27'b000000000000000000000000001;
  /*# top_asic.vhd:1248:17 */
  assign n362 = n359 ? n361 : pwr_cnt;
  /*# top_asic.vhd:1251:28 */
  assign n364 = $unsigned(pwr_cnt) >= $unsigned(27'b001011111010111100001000000);
  /*# top_asic.vhd:1251:17 */
  assign n366 = n364 ? 1'b1 : en_15v_int;
  /*# top_asic.vhd:1254:28 */
  assign n368 = $unsigned(pwr_cnt) >= $unsigned(27'b010111110101111000010000000);
  /*# top_asic.vhd:1254:17 */
  assign n370 = n368 ? 1'b1 : en_48v_int;
  /*# top_asic.vhd:1243:13 */
  assign n372 = sys_rst_b ? 27'b000000000000000000000000000 : n362;
  /*# top_asic.vhd:1243:13 */
  assign n374 = sys_rst_b ? 1'b0 : n366;
  /*# top_asic.vhd:1243:13 */
  assign n376 = sys_rst_b ? 1'b0 : n370;
  /*# top_asic.vhd:1266:24 */
  assign n383 = 1'b1 ? 1'b1 : 1'b0;
  /*# top_asic.vhd:1302:23 */
  assign n416 = 1'b0 ? 1'b0 : 1'b1;
  /*# top_asic.vhd:1304:48 */
  assign n418 = udp_flags_int[0]; // extract
  /*# top_asic.vhd:1304:31 */
  assign n419 = en_48v_int & n418;
  /*# top_asic.vhd:1304:52 */
  assign n420 = n419 & en48_permit;
  /*# top_asic.vhd:1304:68 */
  assign n421 = n420 & ph_wd_gate;
  /*# top_asic.vhd:1308:32 */
  assign n423 = 1'b0 ? lrclk_test : clk_18m;
  /*# top_asic.vhd:1324:36 */
  assign n428 = lrclk_div + 26'b00000000000000000000000001;
  /*# top_asic.vhd:1327:38 */
  assign n431 = lrclk_div[25]; // extract
  /*# top_asic.vhd:1332:33 */
  assign n433 = 1'b0 ? lrclk_test : lrclk_int;
  /*# top_asic.vhd:1344:30 */
  assign n438 = active_tx == 2'b00;
  /*# top_asic.vhd:1350:36 */
  assign n439 = ~tx_busy_int;
  /*# top_asic.vhd:1353:25 */
  assign n441 = udp_tx_start_int ? 2'b10 : active_tx;
  /*# top_asic.vhd:1351:25 */
  assign n443 = arp_tx_req_int ? 2'b01 : n441;
  /*# top_asic.vhd:1350:21 */
  assign n444 = n439 ? n443 : active_tx;
  /*# top_asic.vhd:1358:34 */
  assign n446 = active_tx == 2'b01;
  /*# top_asic.vhd:1358:60 */
  assign n447 = ~arp_tx_req_int;
  /*# top_asic.vhd:1358:41 */
  assign n448 = n447 & n446;
  /*# top_asic.vhd:1360:37 */
  assign n450 = active_tx == 2'b10;
  /*# top_asic.vhd:1360:65 */
  assign n451 = ~udp_tx_start_int;
  /*# top_asic.vhd:1360:44 */
  assign n452 = n451 & n450;
  /*# top_asic.vhd:1360:21 */
  assign n454 = n452 ? 2'b00 : active_tx;
  /*# top_asic.vhd:1358:21 */
  assign n456 = n448 ? 2'b00 : n454;
  /*# top_asic.vhd:1344:17 */
  assign n457 = n438 ? n444 : n456;
  /*# top_asic.vhd:1341:13 */
  assign n459 = sys_rst_r ? 2'b00 : n457;
  /*# top_asic.vhd:1368:52 */
  assign n463 = active_tx == 2'b01;
  /*# top_asic.vhd:1368:37 */
  assign n464 = n463 ? arp_tx_req_int : n467;
  /*# top_asic.vhd:1369:54 */
  assign n466 = active_tx == 2'b10;
  /*# top_asic.vhd:1368:59 */
  assign n467 = n466 ? udp_tx_start_int : 1'b0;
  /*# top_asic.vhd:1372:54 */
  assign n470 = active_tx == 2'b01;
  /*# top_asic.vhd:1372:39 */
  assign n471 = n470 ? arp_tx_data_int : n474;
  /*# top_asic.vhd:1373:54 */
  assign n473 = active_tx == 2'b10;
  /*# top_asic.vhd:1372:61 */
  assign n474 = n473 ? udp_tx_data_int : 8'b00000000;
  /*# top_asic.vhd:1376:53 */
  assign n477 = active_tx == 2'b01;
  /*# top_asic.vhd:1376:38 */
  assign n478 = n477 ? tx_ready_int : 1'b0;
  /*# top_asic.vhd:1377:53 */
  assign n481 = active_tx == 2'b10;
  /*# top_asic.vhd:1377:38 */
  assign n482 = n481 ? tx_ready_int : 1'b0;
  /*# top_asic.vhd:1391:5 */
  tdm8_master u_master (
    .rst(sys_rst_a),
    .clk_in(clk_18m),
    .bclk_out(),
    .lrclk_out(u_master_n485));
  /*# top_asic.vhd:1412:31 */
  assign n490 = 1'b0 ? sdata_in_A : sdata_in_B;
  /*# top_asic.vhd:1414:5 */
  tdm8_rx u_rx_a (
    .rst(sys_rst_a),
    .bclk_in(clk_18m),
    .lrclk_in(lrclk_int),
    .sdata_in(sdata_in_A),
    .ch_data_out(u_rx_a_n491));
  /*# top_asic.vhd:1422:5 */
  tdm8_rx u_rx_b (
    .rst(sys_rst_a),
    .bclk_in(clk_18m),
    .lrclk_in(lrclk_int),
    .sdata_in(sdata_b_sel),
    .ch_data_out(u_rx_b_n494));
  /*# top_asic.vhd:1443:5 */
  tdm16_merge u_merge (
    .clk(clk_18m),
    .rst(sys_rst_a),
    .lrclk_pulse(lrclk_int),
    .ch_data_a(ch_data_a_int),
    .ch_data_b(ch_data_b_int),
    .tdm16_out(u_merge_n497),
    .tdm16_valid(u_merge_n498));
  /*# top_asic.vhd:1462:5 */
  decimator u_decim (
    .clk(clk_18m),
    .rst(sys_rst_a),
    .data_in(tdm16_out_int),
    .valid_in(tdm16_val_int),
    .data_out(u_decim_n503),
    .valid_out(u_decim_n504),
    .saturated());
  /*# top_asic.vhd:1472:30 */
  assign n513 = 1'b1 ? decim_data : tdm16_out_int;
  /*# top_asic.vhd:1473:30 */
  assign n514 = 1'b1 ? decim_valid : tdm16_val_int;
  /*# top_asic.vhd:1476:5 */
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
    .fifo_wr_en(u_fmt_n515),
    .fifo_wr_data(u_fmt_n516),
    .packet_ready(u_fmt_n517));
  /*# top_asic.vhd:1514:5 */
  async_fifo u_fifo (
    .rst_n(sys_rst_n),
    .data(fifo_wr_data_int),
    .rdclk(rmii_ref_clk),
    .rdreq(fifo_rd_en_int),
    .wrclk(clk_18m),
    .wrreq(fifo_wr_en_int),
    .q(fifo_rd_data_int),
    .rdempty(),
    .wrfull());
  /*# top_asic.vhd:1526:5 */
  rmii_rx u_rmii_rx (
    .clk_50m(rmii_ref_clk),
    .rst(sys_rst_r),
    .rmii_crs_dv(rmii_crs_dv),
    .rmii_rxd(rmii_rxd),
    .rx_data(u_rmii_rx_n525),
    .rx_valid(u_rmii_rx_n526),
    .rx_end(u_rmii_rx_n527),
    .rx_error(u_rmii_rx_n528));
  /*# top_asic.vhd:1545:5 */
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
    .fifo_rd_en(u_udp_n541),
    .tx_start(u_udp_n542),
    .tx_data(u_udp_n543));
  /*# top_asic.vhd:1609:13 */
  assign n558 = arp_learn_val ? arp_learn_mac : pc_mac_r;
  /*# top_asic.vhd:1607:13 */
  assign n560 = sys_rst_r ? 48'b101000001010110110011111001000100100101101101110 : n558;
  /*# top_asic.vhd:1615:5 */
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
    .learn_mac(u_arp_n563),
    .learn_valid(u_arp_n564),
    .arp_tx_req(u_arp_n565),
    .arp_tx_data(u_arp_n566));
  /*# top_asic.vhd:1632:5 */
  rmii_tx u_rmii (
    .clk_50m(rmii_ref_clk),
    .rst(sys_rst_r),
    .tx_start(tx_start_int),
    .tx_data(tx_data_int),
    .tx_ready(u_rmii_n575),
    .tx_busy(u_rmii_n576),
    .rmii_tx_en(u_rmii_n577),
    .rmii_txd(u_rmii_n578));
  /*# top_asic.vhd:1643:5 */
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
    .data_rd(u_i2c_master_n587),
    .busy(u_i2c_master_n588),
    .ack_error(u_i2c_master_n589),
    .addr_nack(u_i2c_master_n590),
    .bus_stuck(u_i2c_master_n591),
    .scl_stuck(u_i2c_master_n592),
    .sda_stuck(u_i2c_master_n593),
    .scl_drv_ok(u_i2c_master_n594),
    .sda_drv_ok(u_i2c_master_n595),
    .selftest_done(u_i2c_master_n596),
    .recovered(u_i2c_master_n597),
    .scl_o(u_i2c_master_n598),
    .sda_o(u_i2c_master_n599));
  /*# top_asic.vhd:1682:5 */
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
    .boot_done(u_adau_sequencer_n626),
    .udp_ack(u_adau_sequencer_n627),
    .i2c_ena(u_adau_sequencer_n628),
    .i2c_addr(u_adau_sequencer_n629),
    .i2c_reg_addr(u_adau_sequencer_n630),
    .i2c_data_wr(u_adau_sequencer_n631),
    .i2c_rd_mode(u_adau_sequencer_n632),
    .i2c_probe(u_adau_sequencer_n633),
    .i2c_fault(u_adau_sequencer_n634),
    .adc_pll_lock(u_adau_sequencer_n635),
    .adc_cfg_ok(u_adau_sequencer_n636),
    .dbg_rd_pll(),
    .dbg_rd_sai(),
    .dbg_scan_cnt(u_adau_sequencer_n639),
    .dbg_scan_addr(u_adau_sequencer_n640),
    .dbg_scan_mask(u_adau_sequencer_n641),
    .dbg_ot(u_adau_sequencer_n642),
    .dbg_health(u_adau_sequencer_n643),
    .dbg_vfy_mask(u_adau_sequencer_n644));
  /*# top_asic.vhd:1731:40 */
  assign n686 = dbg_status_int[7]; // extract
  /*# top_asic.vhd:1731:44 */
  assign n687 = {n686, rst_sync};
  /*# top_asic.vhd:1731:55 */
  assign n688 = {n687, pll_lost_sync};
  /*# top_asic.vhd:1732:40 */
  assign n689 = dbg_status_int[4:0]; // extract
  /*# top_asic.vhd:1732:24 */
  assign n690 = {n688, n689};
  /*# top_asic.vhd:1741:42 */
  assign n691 = dbg_vfy_mask_int[7]; // extract
  /*# top_asic.vhd:1741:46 */
  assign n692 = {n691, i2c_recovered};
  /*# top_asic.vhd:1742:42 */
  assign n693 = dbg_vfy_mask_int[5:0]; // extract
  /*# top_asic.vhd:1742:24 */
  assign n694 = {n692, n693};
  /*# top_asic.vhd:1747:5 */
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
    .udp_req(u_udp_rx_n720),
    .udp_adc_sel(u_udp_rx_n721),
    .udp_ch_sel(u_udp_rx_n722),
    .udp_gain(u_udp_rx_n723),
    .udp_flags(u_udp_rx_n724),
    .udp_flags_wr());
  /*# top_asic.vhd:1095:9 */
  always @(posedge clk_18m or posedge sys_rst)
    if (sys_rst)
      n738 <= 2'b00;
    else
      n738 <= n251;
  /*# top_asic.vhd:1104:9 */
  always @(posedge rmii_ref_clk or posedge sys_rst)
    if (sys_rst)
      n739 <= 2'b00;
    else
      n739 <= n261;
  /*# top_asic.vhd:1113:9 */
  always @(posedge clk_50m_board or posedge sys_rst)
    if (sys_rst)
      n740 <= 2'b00;
    else
      n740 <= n271;
  /*# top_asic.vhd:829:9 */
  always @(posedge clk_50m_board)
    n741 <= n96;
  initial
    n741 = 26'b00000000000000000000000000;
  /*# top_asic.vhd:1128:9 */
  always @(posedge clk_50m_board)
    n742 <= n295;
  initial
    n742 = 22'b0000000000000000000000;
  /*# top_asic.vhd:1128:9 */
  always @(posedge clk_50m_board)
    n743 <= n297;
  initial
    n743 = 1'b0;
  /*# top_asic.vhd:1164:9 */
  always @(posedge clk_50m_board)
    n744 <= n313;
  initial
    n744 = 27'b000000000000000000000000000;
  /*# top_asic.vhd:1164:9 */
  always @(posedge clk_50m_board)
    n745 <= n315;
  initial
    n745 = 1'b0;
  /*# top_asic.vhd:1242:9 */
  always @(posedge clk_50m_board)
    n746 <= n372;
  initial
    n746 = 27'b000000000000000000000000000;
  /*# top_asic.vhd:1242:9 */
  always @(posedge clk_50m_board)
    n747 <= n374;
  initial
    n747 = 1'b0;
  /*# top_asic.vhd:1242:9 */
  always @(posedge clk_50m_board)
    n748 <= n376;
  initial
    n748 = 1'b0;
  /*# top_asic.vhd:1340:9 */
  always @(posedge rmii_ref_clk)
    n749 <= n459;
  initial
    n749 = 2'b00;
  /*# top_asic.vhd:908:9 */
  always @(posedge rmii_ref_clk or posedge sys_rst)
    if (sys_rst)
      n750 <= 1'b1;
    else
      n750 <= i2c_scl_i;
  /*# top_asic.vhd:908:9 */
  always @(posedge rmii_ref_clk or posedge sys_rst)
    if (sys_rst)
      n751 <= 1'b1;
    else
      n751 <= scl_i_meta;
  /*# top_asic.vhd:908:9 */
  always @(posedge rmii_ref_clk or posedge sys_rst)
    if (sys_rst)
      n752 <= 1'b1;
    else
      n752 <= i2c_sda_i;
  /*# top_asic.vhd:908:9 */
  always @(posedge rmii_ref_clk or posedge sys_rst)
    if (sys_rst)
      n753 <= 1'b1;
    else
      n753 <= sda_i_meta;
  /*# top_asic.vhd:1723:9 */
  always @(posedge clk_18m)
    n754 <= dbg_status2_int;
  initial
    n754 = 8'b00000000;
  /*# top_asic.vhd:1723:9 */
  always @(posedge clk_18m)
    n755 <= dbgt_meta;
  initial
    n755 = 8'b00000000;
  /*# top_asic.vhd:1723:9 */
  always @(posedge clk_18m)
    n756 <= dbg_scan_cnt_int;
  initial
    n756 = 8'b00000000;
  /*# top_asic.vhd:1723:9 */
  always @(posedge clk_18m)
    n757 <= dbgu_meta;
  initial
    n757 = 8'b00000000;
  /*# top_asic.vhd:1723:9 */
  always @(posedge clk_18m)
    n758 <= dbg_scan_addr_int;
  initial
    n758 = 8'b00000000;
  /*# top_asic.vhd:1723:9 */
  always @(posedge clk_18m)
    n759 <= dbgv_meta;
  initial
    n759 = 8'b00000000;
  /*# top_asic.vhd:1723:9 */
  always @(posedge clk_18m)
    n760 <= n694;
  initial
    n760 = 8'b00000000;
  /*# top_asic.vhd:1723:9 */
  always @(posedge clk_18m)
    n761 <= dbgx_meta;
  initial
    n761 = 8'b00000000;
  /*# top_asic.vhd:1723:9 */
  always @(posedge clk_18m)
    n762 <= dbg_scan_mask_int;
  initial
    n762 = 8'b00000000;
  /*# top_asic.vhd:1723:9 */
  always @(posedge clk_18m)
    n763 <= dbgw_meta;
  initial
    n763 = 8'b00000000;
  /*# top_asic.vhd:976:9 */
  always @(negedge clk_18m)
    n764 <= sdata_in_A;
  initial
    n764 = 1'b0;
  /*# top_asic.vhd:976:9 */
  always @(negedge clk_18m)
    n765 <= sdata_in_B;
  initial
    n765 = 1'b0;
  /*# top_asic.vhd:984:9 */
  always @(posedge clk_18m)
    n766 <= sd_a_f;
  initial
    n766 = 1'b0;
  /*# top_asic.vhd:984:9 */
  always @(posedge clk_18m)
    n767 <= sd_b_f;
  initial
    n767 = 1'b0;
  /*# top_asic.vhd:984:9 */
  always @(posedge clk_18m)
    n768 <= n210;
  initial
    n768 = 8'b00000000;
  /*# top_asic.vhd:984:9 */
  always @(posedge clk_18m)
    n769 <= n212;
  initial
    n769 = 8'b00000000;
  /*# top_asic.vhd:984:9 */
  assign n770 = n192 ? act_a : act_a_l;
  /*# top_asic.vhd:984:9 */
  always @(posedge clk_18m)
    n771 <= n770;
  initial
    n771 = 8'b00000000;
  /*# top_asic.vhd:984:9 */
  assign n772 = n192 ? act_b : act_b_l;
  /*# top_asic.vhd:984:9 */
  always @(posedge clk_18m)
    n773 <= n772;
  initial
    n773 = 8'b00000000;
  /*# top_asic.vhd:984:9 */
  always @(posedge clk_18m)
    n774 <= n190;
  initial
    n774 = 8'b00000000;
  /*# top_asic.vhd:984:9 */
  always @(posedge clk_18m)
    n775 <= lrclk_int;
  initial
    n775 = 1'b0;
  /*# top_asic.vhd:1191:9 */
  always @(posedge clk_50m_board)
    n776 <= pll_locked;
  initial
    n776 = 1'b0;
  /*# top_asic.vhd:1191:9 */
  always @(posedge clk_50m_board)
    n777 <= pll_lock_s1;
  initial
    n777 = 1'b0;
  /*# top_asic.vhd:1191:9 */
  always @(posedge clk_50m_board)
    n778 <= pll_lock_s2;
  initial
    n778 = 1'b0;
  /*# top_asic.vhd:1191:9 */
  assign n779 = n326 ? n328 : pll_drop;
  /*# top_asic.vhd:1191:9 */
  always @(posedge clk_50m_board)
    n780 <= n779;
  initial
    n780 = 8'b00000000;
  /*# top_asic.vhd:1191:9 */
  assign n781 = n326 ? 1'b1 : pll_ever_lost;
  /*# top_asic.vhd:1191:9 */
  always @(posedge clk_50m_board)
    n782 <= n781;
  initial
    n782 = 1'b0;
  /*# top_asic.vhd:1191:9 */
  always @(posedge clk_50m_board)
    n783 <= n341;
  initial
    n783 = 1'b0;
  /*# top_asic.vhd:1723:9 */
  always @(posedge clk_18m)
    n784 <= rst_ever;
  initial
    n784 = 1'b0;
  /*# top_asic.vhd:1723:9 */
  always @(posedge clk_18m)
    n785 <= rst_meta;
  initial
    n785 = 1'b0;
  /*# top_asic.vhd:1723:9 */
  always @(posedge clk_18m)
    n786 <= pll_ever_lost;
  initial
    n786 = 1'b0;
  /*# top_asic.vhd:1723:9 */
  always @(posedge clk_18m)
    n787 <= pll_lost_meta;
  initial
    n787 = 1'b0;
  /*# top_asic.vhd:1723:9 */
  always @(posedge clk_18m)
    n788 <= dbg_health_int;
  initial
    n788 = 8'b00000000;
  /*# top_asic.vhd:1723:9 */
  always @(posedge clk_18m)
    n789 <= dbgy_meta;
  initial
    n789 = 8'b00000000;
  /*# top_asic.vhd:1723:9 */
  always @(posedge clk_18m)
    n790 <= dbg_ot_int;
  initial
    n790 = 8'b00000000;
  /*# top_asic.vhd:1723:9 */
  always @(posedge clk_18m)
    n791 <= dbgz_meta;
  initial
    n791 = 8'b00000000;
  /*# top_asic.vhd:1191:9 */
  always @(posedge clk_50m_board)
    n792 <= adc_rst_n_int;
  initial
    n792 = 1'b0;
  /*# top_asic.vhd:1191:9 */
  assign n793 = adc_rst_n_int ? 1'b1 : rst_seen;
  /*# top_asic.vhd:1191:9 */
  always @(posedge clk_50m_board)
    n794 <= n793;
  initial
    n794 = 1'b0;
  /*# top_asic.vhd:1191:9 */
  always @(posedge clk_50m_board)
    n795 <= n344;
  initial
    n795 = 8'b00000000;
  /*# top_asic.vhd:984:9 */
  always @(posedge clk_18m)
    n796 <= n216;
  initial
    n796 = 16'b0000000000000000;
  /*# top_asic.vhd:1723:9 */
  always @(posedge clk_18m)
    n797 <= n690;
  initial
    n797 = 8'b00000000;
  /*# top_asic.vhd:1723:9 */
  always @(posedge clk_18m)
    n798 <= dbgs_meta;
  initial
    n798 = 8'b00000000;
  /*# top_asic.vhd:1606:9 */
  always @(posedge rmii_ref_clk)
    n799 <= n560;
  initial
    n799 = 48'b101000001010110110011111001000100100101101101110;
  /*# top_asic.vhd:1323:9 */
  always @(posedge clk_18m)
    n800 <= n428;
  initial
    n800 = 26'b00000000000000000000000000;
  /*# top_asic.vhd:1014:21 */
  assign n801 = n196[2]; // extract
  /*# top_asic.vhd:1014:21 */
  assign n802 = ~n801;
  /*# top_asic.vhd:1014:21 */
  assign n803 = n196[1]; // extract
  /*# top_asic.vhd:1014:21 */
  assign n804 = ~n803;
  /*# top_asic.vhd:1014:21 */
  assign n805 = n802 & n804;
  /*# top_asic.vhd:1014:21 */
  assign n806 = n802 & n803;
  /*# top_asic.vhd:1014:21 */
  assign n807 = n801 & n804;
  /*# top_asic.vhd:1014:21 */
  assign n808 = n801 & n803;
  /*# top_asic.vhd:1014:21 */
  assign n809 = n196[0]; // extract
  /*# top_asic.vhd:1014:21 */
  assign n810 = ~n809;
  /*# top_asic.vhd:1014:21 */
  assign n811 = n805 & n810;
  /*# top_asic.vhd:1014:21 */
  assign n812 = n805 & n809;
  /*# top_asic.vhd:1014:21 */
  assign n813 = n806 & n810;
  /*# top_asic.vhd:1014:21 */
  assign n814 = n806 & n809;
  /*# top_asic.vhd:1014:21 */
  assign n815 = n807 & n810;
  /*# top_asic.vhd:1014:21 */
  assign n816 = n807 & n809;
  /*# top_asic.vhd:1014:21 */
  assign n817 = n808 & n810;
  /*# top_asic.vhd:1014:21 */
  assign n818 = n808 & n809;
  /*# top_asic.vhd:1014:21 */
  assign n819 = act_a[0]; // extract
  /*# top_asic.vhd:1014:21 */
  assign n820 = n811 ? 1'b1 : n819;
  /*# top_asic.vhd:1014:21 */
  assign n821 = act_a[1]; // extract
  /*# top_asic.vhd:1014:21 */
  assign n822 = n812 ? 1'b1 : n821;
  /*# top_asic.vhd:1014:21 */
  assign n823 = act_a[2]; // extract
  /*# top_asic.vhd:1014:21 */
  assign n824 = n813 ? 1'b1 : n823;
  /*# top_asic.vhd:1014:21 */
  assign n825 = act_a[3]; // extract
  /*# top_asic.vhd:1014:21 */
  assign n826 = n814 ? 1'b1 : n825;
  /*# top_asic.vhd:1014:21 */
  assign n827 = act_a[4]; // extract
  /*# top_asic.vhd:1014:21 */
  assign n828 = n815 ? 1'b1 : n827;
  /*# top_asic.vhd:1014:21 */
  assign n829 = act_a[5]; // extract
  /*# top_asic.vhd:1014:21 */
  assign n830 = n816 ? 1'b1 : n829;
  /*# top_asic.vhd:1014:21 */
  assign n831 = act_a[6]; // extract
  /*# top_asic.vhd:1014:21 */
  assign n832 = n817 ? 1'b1 : n831;
  /*# top_asic.vhd:1014:21 */
  assign n833 = act_a[7]; // extract
  /*# top_asic.vhd:1014:21 */
  assign n834 = n818 ? 1'b1 : n833;
  /*# top_asic.vhd:1014:21 */
  assign n835 = {n834, n832, n830, n828, n826, n824, n822, n820};
  /*# top_asic.vhd:1017:21 */
  assign n836 = n203[2]; // extract
  /*# top_asic.vhd:1017:21 */
  assign n837 = ~n836;
  /*# top_asic.vhd:1017:21 */
  assign n838 = n203[1]; // extract
  /*# top_asic.vhd:1017:21 */
  assign n839 = ~n838;
  /*# top_asic.vhd:1017:21 */
  assign n840 = n837 & n839;
  /*# top_asic.vhd:1017:21 */
  assign n841 = n837 & n838;
  /*# top_asic.vhd:1017:21 */
  assign n842 = n836 & n839;
  /*# top_asic.vhd:1017:21 */
  assign n843 = n836 & n838;
  /*# top_asic.vhd:1017:21 */
  assign n844 = n203[0]; // extract
  /*# top_asic.vhd:1017:21 */
  assign n845 = ~n844;
  /*# top_asic.vhd:1017:21 */
  assign n846 = n840 & n845;
  /*# top_asic.vhd:1017:21 */
  assign n847 = n840 & n844;
  /*# top_asic.vhd:1017:21 */
  assign n848 = n841 & n845;
  /*# top_asic.vhd:1017:21 */
  assign n849 = n841 & n844;
  /*# top_asic.vhd:1017:21 */
  assign n850 = n842 & n845;
  /*# top_asic.vhd:1017:21 */
  assign n851 = n842 & n844;
  /*# top_asic.vhd:1017:21 */
  assign n852 = n843 & n845;
  /*# top_asic.vhd:1017:21 */
  assign n853 = n843 & n844;
  /*# top_asic.vhd:1017:21 */
  assign n854 = act_b[0]; // extract
  /*# top_asic.vhd:1017:21 */
  assign n855 = n846 ? 1'b1 : n854;
  /*# top_asic.vhd:1017:21 */
  assign n856 = act_b[1]; // extract
  /*# top_asic.vhd:1017:21 */
  assign n857 = n847 ? 1'b1 : n856;
  /*# top_asic.vhd:1017:21 */
  assign n858 = act_b[2]; // extract
  /*# top_asic.vhd:1017:21 */
  assign n859 = n848 ? 1'b1 : n858;
  /*# top_asic.vhd:1017:21 */
  assign n860 = act_b[3]; // extract
  /*# top_asic.vhd:1017:21 */
  assign n861 = n849 ? 1'b1 : n860;
  /*# top_asic.vhd:1017:21 */
  assign n862 = act_b[4]; // extract
  /*# top_asic.vhd:1017:21 */
  assign n863 = n850 ? 1'b1 : n862;
  /*# top_asic.vhd:1017:21 */
  assign n864 = act_b[5]; // extract
  /*# top_asic.vhd:1017:21 */
  assign n865 = n851 ? 1'b1 : n864;
  /*# top_asic.vhd:1017:21 */
  assign n866 = act_b[6]; // extract
  /*# top_asic.vhd:1017:21 */
  assign n867 = n852 ? 1'b1 : n866;
  /*# top_asic.vhd:1017:21 */
  assign n868 = act_b[7]; // extract
  /*# top_asic.vhd:1017:21 */
  assign n869 = n853 ? 1'b1 : n868;
  /*# top_asic.vhd:1017:21 */
  assign n870 = {n869, n867, n865, n863, n861, n859, n857, n855};
endmodule
