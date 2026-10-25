// DO NOT EDIT. Regenerate with synth/convert_vhdl.sh; see notes/conversion.md.
// Generated from legacy/rtl/top_system.vhd with patches/0001..0006 applied,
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
  wire u_fmt_n503;
  wire [7:0] u_fmt_n504;
  wire u_fmt_n505;
  wire \u_fifo.rdempty ;
  wire \u_fifo.wrfull ;
  wire [7:0] u_rmii_rx_n513;
  wire u_rmii_rx_n514;
  wire u_rmii_rx_n515;
  wire u_rmii_rx_n516;
  localparam [47:0] n525 = 48'b110111101010110110111110111011110000000000000001;
  localparam [31:0] n526 = 32'b11000000101010000000001101100101;
  localparam [31:0] n527 = 32'b11000000101010000000001100001010;
  localparam [15:0] n528 = 16'b0001001110001101;
  wire u_udp_n529;
  wire u_udp_n530;
  wire [7:0] u_udp_n531;
  wire [47:0] n546;
  wire [47:0] n548;
  wire [47:0] u_arp_n551;
  wire u_arp_n552;
  wire u_arp_n553;
  wire [7:0] u_arp_n554;
  wire u_rmii_n563;
  wire u_rmii_n564;
  wire u_rmii_n565;
  wire [1:0] u_rmii_n566;
  wire [7:0] u_i2c_master_n575;
  wire u_i2c_master_n576;
  wire u_i2c_master_n577;
  wire u_i2c_master_n578;
  wire u_i2c_master_n579;
  wire u_i2c_master_n580;
  wire u_i2c_master_n581;
  wire u_i2c_master_n582;
  wire u_i2c_master_n583;
  wire u_i2c_master_n584;
  wire u_i2c_master_n585;
  wire u_i2c_master_n586;
  wire u_i2c_master_n587;
  wire u_adau_sequencer_n614;
  wire u_adau_sequencer_n615;
  wire u_adau_sequencer_n616;
  wire [6:0] u_adau_sequencer_n617;
  wire [7:0] u_adau_sequencer_n618;
  wire [7:0] u_adau_sequencer_n619;
  wire u_adau_sequencer_n620;
  wire u_adau_sequencer_n621;
  wire u_adau_sequencer_n622;
  wire u_adau_sequencer_n623;
  wire u_adau_sequencer_n624;
  wire [7:0] u_adau_sequencer_n627;
  wire [7:0] u_adau_sequencer_n628;
  wire [7:0] u_adau_sequencer_n629;
  wire [7:0] u_adau_sequencer_n630;
  wire [7:0] u_adau_sequencer_n631;
  wire [7:0] u_adau_sequencer_n632;
  wire [7:0] \u_adau_sequencer.dbg_rd_pll ;
  wire [7:0] \u_adau_sequencer.dbg_rd_sai ;
  wire n674;
  wire [1:0] n675;
  wire [2:0] n676;
  wire [4:0] n677;
  wire [7:0] n678;
  wire n679;
  wire [1:0] n680;
  wire [5:0] n681;
  wire [7:0] n682;
  wire u_udp_rx_n708;
  wire [1:0] u_udp_rx_n709;
  wire [1:0] u_udp_rx_n710;
  wire [7:0] u_udp_rx_n711;
  wire [7:0] u_udp_rx_n712;
  wire \u_udp_rx.udp_flags_wr ;
  reg [1:0] n726;
  reg [1:0] n727;
  reg [1:0] n728;
  reg [25:0] n729;
  reg [21:0] n730;
  reg n731;
  reg [26:0] n732;
  reg n733;
  reg [26:0] n734;
  reg n735;
  reg n736;
  reg [1:0] n737;
  reg n738;
  reg n739;
  reg n740;
  reg n741;
  reg [7:0] n742;
  reg [7:0] n743;
  reg [7:0] n744;
  reg [7:0] n745;
  reg [7:0] n746;
  reg [7:0] n747;
  reg [7:0] n748;
  reg [7:0] n749;
  reg [7:0] n750;
  reg [7:0] n751;
  reg n752;
  reg n753;
  reg n754;
  reg n755;
  reg [7:0] n756;
  reg [7:0] n757;
  wire [7:0] n758;
  reg [7:0] n759;
  wire [7:0] n760;
  reg [7:0] n761;
  reg [7:0] n762;
  reg n763;
  reg n764;
  reg n765;
  reg n766;
  wire [7:0] n767;
  reg [7:0] n768;
  wire n769;
  reg n770;
  reg n771;
  reg n772;
  reg n773;
  reg n774;
  reg n775;
  reg [7:0] n776;
  reg [7:0] n777;
  reg [7:0] n778;
  reg [7:0] n779;
  reg n780;
  wire n781;
  reg n782;
  reg [7:0] n783;
  reg [15:0] n784;
  reg [7:0] n785;
  reg [7:0] n786;
  reg [47:0] n787;
  reg [25:0] n788;
  wire n789;
  wire n790;
  wire n791;
  wire n792;
  wire n793;
  wire n794;
  wire n795;
  wire n796;
  wire n797;
  wire n798;
  wire n799;
  wire n800;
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
  wire [7:0] n823;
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
  wire n835;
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
  wire [7:0] n858;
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
  assign rmii_tx_en = u_rmii_n565; //(module output)
  assign rmii_txd = u_rmii_n566; //(module output)
  assign eth_mdc = n86; //(module output)
  assign eth_mdio_o = n87; //(module output)
  assign eth_mdio_oe = n88; //(module output)
  assign buffer_state = n90; //(module output)
  /*# top_asic.vhd:346:12 */
  assign clk_18m = clk_24m576; // (signal)
  /*# top_asic.vhd:347:12 */
  assign pll_locked = rst_n; // (signal)
  /*# top_asic.vhd:348:12 */
  assign sys_rst = n244; // (signal)
  /*# top_asic.vhd:349:12 */
  assign sys_rst_n = n245; // (signal)
  /*# top_asic.vhd:356:12 */
  assign rst_sync_a = n726; // (signal)
  /*# top_asic.vhd:357:12 */
  assign rst_sync_r = n727; // (signal)
  /*# top_asic.vhd:358:12 */
  assign rst_sync_b = n728; // (signal)
  /*# top_asic.vhd:359:12 */
  assign sys_rst_a = n277; // (signal)
  /*# top_asic.vhd:360:12 */
  assign sys_rst_r = n279; // (signal)
  /*# top_asic.vhd:361:12 */
  assign sys_rst_b = n281; // (signal)
  /*# top_asic.vhd:362:12 */
  assign sys_rst_r_n = n282; // (signal)
  /*# top_asic.vhd:365:12 */
  always @*
    clk_div = n729; // (isignal)
  initial
    clk_div = 26'b00000000000000000000000000;
  /*# top_asic.vhd:370:12 */
  always @*
    phy_rst_cnt = n730; // (isignal)
  initial
    phy_rst_cnt = 22'b0000000000000000000000;
  /*# top_asic.vhd:371:12 */
  always @*
    phy_rst_n_int = n731; // (isignal)
  initial
    phy_rst_n_int = 1'b0;
  /*# top_asic.vhd:374:12 */
  always @*
    adc_rst_cnt = n732; // (isignal)
  initial
    adc_rst_cnt = 27'b000000000000000000000000000;
  /*# top_asic.vhd:375:12 */
  always @*
    adc_rst_n_int = n733; // (isignal)
  initial
    adc_rst_n_int = 1'b0;
  /*# top_asic.vhd:378:12 */
  always @*
    pwr_cnt = n734; // (isignal)
  initial
    pwr_cnt = 27'b000000000000000000000000000;
  /*# top_asic.vhd:379:12 */
  always @*
    en_15v_int = n735; // (isignal)
  initial
    en_15v_int = 1'b0;
  /*# top_asic.vhd:380:12 */
  always @*
    en_48v_int = n736; // (isignal)
  initial
    en_48v_int = 1'b0;
  /*# top_asic.vhd:381:12 */
  always @*
    udp_flags_int = u_udp_rx_n712; // (isignal)
  initial
    udp_flags_int = 8'b00000000;
  /*# top_asic.vhd:385:12 */
  always @*
    en_48v_drv = n421; // (isignal)
  initial
    en_48v_drv = 1'b0;
  /*# top_asic.vhd:386:12 */
  assign en48_permit = n383; // (signal)
  /*# top_asic.vhd:393:12 */
  assign ph_wd_gate = n416; // (signal)
  /*# top_asic.vhd:396:12 */
  always @*
    active_tx = n737; // (isignal)
  initial
    active_tx = 2'b00;
  /*# top_asic.vhd:410:12 */
  assign lrclk_int = u_master_n485; // (signal)
  /*# top_asic.vhd:411:12 */
  assign ch_data_a_int = u_rx_a_n491; // (signal)
  /*# top_asic.vhd:412:12 */
  assign ch_data_b_int = u_rx_b_n494; // (signal)
  /*# top_asic.vhd:413:12 */
  assign tdm16_out_int = u_merge_n497; // (signal)
  /*# top_asic.vhd:414:12 */
  assign tdm16_val_int = u_merge_n498; // (signal)
  /*# top_asic.vhd:417:12 */
  assign fmt_data = tdm16_out_int; // (signal)
  /*# top_asic.vhd:418:12 */
  assign fmt_valid = tdm16_val_int; // (signal)
  /*# top_asic.vhd:421:12 */
  assign packet_ready_int = u_fmt_n505; // (signal)
  /*# top_asic.vhd:422:12 */
  assign fifo_wr_en_int = u_fmt_n503; // (signal)
  /*# top_asic.vhd:423:12 */
  assign fifo_wr_data_int = u_fmt_n504; // (signal)
  /*# top_asic.vhd:424:12 */
  assign fifo_rd_en_int = u_udp_n529; // (signal)
  /*# top_asic.vhd:428:12 */
  assign rx_data_int = u_rmii_rx_n513; // (signal)
  /*# top_asic.vhd:429:12 */
  assign rx_valid_int = u_rmii_rx_n514; // (signal)
  /*# top_asic.vhd:430:12 */
  assign rx_end_int = u_rmii_rx_n515; // (signal)
  /*# top_asic.vhd:431:12 */
  assign rx_error_int = u_rmii_rx_n516; // (signal)
  /*# top_asic.vhd:434:12 */
  assign udp_tx_start_int = u_udp_n530; // (signal)
  /*# top_asic.vhd:435:12 */
  assign udp_tx_data_int = u_udp_n531; // (signal)
  /*# top_asic.vhd:436:12 */
  assign udp_tx_ready_int = n482; // (signal)
  /*# top_asic.vhd:439:12 */
  assign arp_tx_req_int = u_arp_n553; // (signal)
  /*# top_asic.vhd:440:12 */
  assign arp_tx_data_int = u_arp_n554; // (signal)
  /*# top_asic.vhd:441:12 */
  assign arp_tx_ready_int = n478; // (signal)
  /*# top_asic.vhd:444:12 */
  assign tx_start_int = n464; // (signal)
  /*# top_asic.vhd:445:12 */
  assign tx_data_int = n471; // (signal)
  /*# top_asic.vhd:446:12 */
  assign tx_ready_int = u_rmii_n563; // (signal)
  /*# top_asic.vhd:447:12 */
  assign tx_busy_int = u_rmii_n564; // (signal)
  /*# top_asic.vhd:450:12 */
  assign i2c_ena_int = u_adau_sequencer_n616; // (signal)
  /*# top_asic.vhd:451:12 */
  assign i2c_addr_int = u_adau_sequencer_n617; // (signal)
  /*# top_asic.vhd:452:12 */
  assign i2c_reg_addr_int = u_adau_sequencer_n618; // (signal)
  /*# top_asic.vhd:453:12 */
  assign i2c_data_wr_int = u_adau_sequencer_n619; // (signal)
  /*# top_asic.vhd:454:12 */
  assign i2c_busy_int = u_i2c_master_n576; // (signal)
  /*# top_asic.vhd:455:12 */
  assign i2c_ack_err_int = u_i2c_master_n577; // (signal)
  /*# top_asic.vhd:456:12 */
  assign i2c_stuck_int = u_i2c_master_n579; // (signal)
  /*# top_asic.vhd:457:12 */
  assign i2c_scl_stuck = u_i2c_master_n580; // (signal)
  /*# top_asic.vhd:458:12 */
  assign i2c_sda_stuck = u_i2c_master_n581; // (signal)
  /*# top_asic.vhd:459:12 */
  assign i2c_rd_mode_int = u_adau_sequencer_n620; // (signal)
  /*# top_asic.vhd:460:12 */
  assign m_scl_o = u_i2c_master_n586; // (signal)
  /*# top_asic.vhd:460:21 */
  assign m_sda_o = u_i2c_master_n587; // (signal)
  /*# top_asic.vhd:460:30 */
  assign m_scl_i = n174; // (signal)
  /*# top_asic.vhd:460:39 */
  assign m_sda_i = n175; // (signal)
  /*# top_asic.vhd:467:12 */
  assign scl_i_meta = n738; // (signal)
  /*# top_asic.vhd:467:24 */
  assign scl_i_sync = n739; // (signal)
  /*# top_asic.vhd:468:12 */
  assign sda_i_meta = n740; // (signal)
  /*# top_asic.vhd:468:24 */
  assign sda_i_sync = n741; // (signal)
  /*# top_asic.vhd:469:12 */
  assign i2c_scl_drv_ok = u_i2c_master_n582; // (signal)
  /*# top_asic.vhd:469:28 */
  assign i2c_sda_drv_ok = u_i2c_master_n583; // (signal)
  /*# top_asic.vhd:469:44 */
  assign i2c_st_done = u_i2c_master_n584; // (signal)
  /*# top_asic.vhd:470:12 */
  assign i2c_recovered = u_i2c_master_n585; // (signal)
  /*# top_asic.vhd:471:12 */
  assign dbg_status2_int = n235; // (signal)
  /*# top_asic.vhd:472:12 */
  always @*
    dbgt_meta = n742; // (isignal)
  initial
    dbgt_meta = 8'b00000000;
  /*# top_asic.vhd:472:23 */
  always @*
    dbgt_sync = n743; // (isignal)
  initial
    dbgt_sync = 8'b00000000;
  /*# top_asic.vhd:473:12 */
  always @*
    dbgu_meta = n744; // (isignal)
  initial
    dbgu_meta = 8'b00000000;
  /*# top_asic.vhd:473:23 */
  always @*
    dbgu_sync = n745; // (isignal)
  initial
    dbgu_sync = 8'b00000000;
  /*# top_asic.vhd:474:12 */
  always @*
    dbgv_meta = n746; // (isignal)
  initial
    dbgv_meta = 8'b00000000;
  /*# top_asic.vhd:474:23 */
  always @*
    dbgv_sync = n747; // (isignal)
  initial
    dbgv_sync = 8'b00000000;
  /*# top_asic.vhd:475:12 */
  assign i2c_probe_int = u_adau_sequencer_n621; // (signal)
  /*# top_asic.vhd:475:27 */
  assign i2c_addr_nack_int = u_i2c_master_n578; // (signal)
  /*# top_asic.vhd:476:12 */
  assign dbg_scan_cnt_int = u_adau_sequencer_n627; // (signal)
  /*# top_asic.vhd:476:30 */
  assign dbg_scan_addr_int = u_adau_sequencer_n628; // (signal)
  /*# top_asic.vhd:477:12 */
  assign dbg_scan_mask_int = u_adau_sequencer_n629; // (signal)
  /*# top_asic.vhd:478:12 */
  assign dbg_vfy_mask_int = u_adau_sequencer_n632; // (signal)
  /*# top_asic.vhd:479:12 */
  always @*
    dbgx_meta = n748; // (isignal)
  initial
    dbgx_meta = 8'b00000000;
  /*# top_asic.vhd:479:23 */
  always @*
    dbgx_sync = n749; // (isignal)
  initial
    dbgx_sync = 8'b00000000;
  /*# top_asic.vhd:480:12 */
  always @*
    dbgw_meta = n750; // (isignal)
  initial
    dbgw_meta = 8'b00000000;
  /*# top_asic.vhd:480:23 */
  always @*
    dbgw_sync = n751; // (isignal)
  initial
    dbgw_sync = 8'b00000000;
  /*# top_asic.vhd:495:12 */
  always @*
    sd_a_f = n752; // (isignal)
  initial
    sd_a_f = 1'b0;
  /*# top_asic.vhd:495:20 */
  always @*
    sd_b_f = n753; // (isignal)
  initial
    sd_b_f = 1'b0;
  /*# top_asic.vhd:496:12 */
  always @*
    sd_a_d = n754; // (isignal)
  initial
    sd_a_d = 1'b0;
  /*# top_asic.vhd:496:20 */
  always @*
    sd_b_d = n755; // (isignal)
  initial
    sd_b_d = 1'b0;
  /*# top_asic.vhd:499:12 */
  always @*
    act_a = n756; // (isignal)
  initial
    act_a = 8'b00000000;
  /*# top_asic.vhd:499:19 */
  always @*
    act_b = n757; // (isignal)
  initial
    act_b = 8'b00000000;
  /*# top_asic.vhd:500:12 */
  always @*
    act_a_l = n759; // (isignal)
  initial
    act_a_l = 8'b00000000;
  /*# top_asic.vhd:500:21 */
  always @*
    act_b_l = n761; // (isignal)
  initial
    act_b_l = 8'b00000000;
  /*# top_asic.vhd:502:12 */
  always @*
    slot_cnt = n762; // (isignal)
  initial
    slot_cnt = 8'b00000000;
  /*# top_asic.vhd:503:12 */
  always @*
    lr_d = n763; // (isignal)
  initial
    lr_d = 1'b0;
  /*# top_asic.vhd:519:12 */
  always @*
    pll_lock_s1 = n764; // (isignal)
  initial
    pll_lock_s1 = 1'b0;
  /*# top_asic.vhd:520:12 */
  always @*
    pll_lock_s2 = n765; // (isignal)
  initial
    pll_lock_s2 = 1'b0;
  /*# top_asic.vhd:521:12 */
  always @*
    pll_lock_d = n766; // (isignal)
  initial
    pll_lock_d = 1'b0;
  /*# top_asic.vhd:522:12 */
  always @*
    pll_drop = n768; // (isignal)
  initial
    pll_drop = 8'b00000000;
  /*# top_asic.vhd:527:12 */
  always @*
    pll_ever_lost = n770; // (isignal)
  initial
    pll_ever_lost = 1'b0;
  /*# top_asic.vhd:533:12 */
  always @*
    rst_ever = n771; // (isignal)
  initial
    rst_ever = 1'b0;
  /*# top_asic.vhd:534:12 */
  always @*
    rst_meta = n772; // (isignal)
  initial
    rst_meta = 1'b0;
  /*# top_asic.vhd:534:22 */
  always @*
    rst_sync = n773; // (isignal)
  initial
    rst_sync = 1'b0;
  /*# top_asic.vhd:535:12 */
  always @*
    pll_lost_meta = n774; // (isignal)
  initial
    pll_lost_meta = 1'b0;
  /*# top_asic.vhd:535:27 */
  always @*
    pll_lost_sync = n775; // (isignal)
  initial
    pll_lost_sync = 1'b0;
  /*# top_asic.vhd:540:12 */
  always @*
    dbgy_meta = n776; // (isignal)
  initial
    dbgy_meta = 8'b00000000;
  /*# top_asic.vhd:540:23 */
  always @*
    dbgy_sync = n777; // (isignal)
  initial
    dbgy_sync = 8'b00000000;
  /*# top_asic.vhd:541:12 */
  always @*
    dbgz_meta = n778; // (isignal)
  initial
    dbgz_meta = 8'b00000000;
  /*# top_asic.vhd:541:23 */
  always @*
    dbgz_sync = n779; // (isignal)
  initial
    dbgz_sync = 8'b00000000;
  /*# top_asic.vhd:542:12 */
  always @*
    rst_n_d = n780; // (isignal)
  initial
    rst_n_d = 1'b0;
  /*# top_asic.vhd:543:12 */
  always @*
    rst_seen = n782; // (isignal)
  initial
    rst_seen = 1'b0;
  /*# top_asic.vhd:544:12 */
  always @*
    rst_drop = n783; // (isignal)
  initial
    rst_drop = 8'b00000000;
  /*# top_asic.vhd:545:12 */
  assign dbg_ot_int = u_adau_sequencer_n630; // (signal)
  /*# top_asic.vhd:546:12 */
  assign dbg_health_int = u_adau_sequencer_n631; // (signal)
  /*# top_asic.vhd:547:12 */
  always @*
    act_win = n784; // (isignal)
  initial
    act_win = 16'b0000000000000000;
  /*# top_asic.vhd:548:12 */
  assign i2c_data_rd_int = u_i2c_master_n575; // (signal)
  /*# top_asic.vhd:549:12 */
  assign adc_pll_lock_int = u_adau_sequencer_n623; // (signal)
  /*# top_asic.vhd:550:12 */
  assign adc_cfg_ok_int = u_adau_sequencer_n624; // (signal)
  /*# top_asic.vhd:557:12 */
  always @*
    dbgs_meta = n785; // (isignal)
  initial
    dbgs_meta = 8'b00000000;
  /*# top_asic.vhd:557:23 */
  always @*
    dbgs_sync = n786; // (isignal)
  initial
    dbgs_sync = 8'b00000000;
  /*# top_asic.vhd:558:12 */
  assign boot_done_int = u_adau_sequencer_n614; // (signal)
  /*# top_asic.vhd:559:12 */
  assign dbg_status_int = n243; // (signal)
  /*# top_asic.vhd:560:12 */
  assign i2c_fault_int = u_adau_sequencer_n622; // (signal)
  /*# top_asic.vhd:563:12 */
  always @*
    udp_rx_req_int = u_udp_rx_n708; // (isignal)
  initial
    udp_rx_req_int = 1'b0;
  /*# top_asic.vhd:564:12 */
  assign udp_rx_ack_int = u_adau_sequencer_n615; // (signal)
  /*# top_asic.vhd:565:12 */
  always @*
    udp_adc_sel_int = u_udp_rx_n709; // (isignal)
  initial
    udp_adc_sel_int = 2'b00;
  /*# top_asic.vhd:566:12 */
  always @*
    udp_ch_sel_int = u_udp_rx_n710; // (isignal)
  initial
    udp_ch_sel_int = 2'b00;
  /*# top_asic.vhd:567:12 */
  always @*
    udp_gain_int = u_udp_rx_n711; // (isignal)
  initial
    udp_gain_int = 8'b10100000;
  /*# top_asic.vhd:640:12 */
  always @*
    pc_mac_r = n787; // (isignal)
  initial
    pc_mac_r = 48'b101000001010110110011111001000100100101101101110;
  /*# top_asic.vhd:641:12 */
  assign arp_learn_mac = u_arp_n551; // (signal)
  /*# top_asic.vhd:642:12 */
  assign arp_learn_val = u_arp_n552; // (signal)
  /*# top_asic.vhd:747:14 */
  assign sdata_b_sel = n490; // (signal)
  /*# top_asic.vhd:748:14 */
  always @*
    lrclk_test = n431; // (isignal)
  initial
    lrclk_test = 1'b0;
  /*# top_asic.vhd:749:14 */
  always @*
    lrclk_div = n788; // (isignal)
  initial
    lrclk_div = 26'b00000000000000000000000000;
  /*# top_asic.vhd:773:32 */
  assign n90 = 1'b1 ? pll_locked : n91;
  /*# top_asic.vhd:773:66 */
  assign n91 = ~pll_locked;
  /*# top_asic.vhd:781:32 */
  assign n96 = clk_div + 26'b00000000000000000000000001;
  /*# top_asic.vhd:793:34 */
  assign n99 = clk_div[21]; // extract
  /*# top_asic.vhd:793:40 */
  assign n100 = i2c_stuck_int ? n99 : n102;
  /*# top_asic.vhd:794:34 */
  assign n101 = clk_div[23]; // extract
  /*# top_asic.vhd:794:12 */
  assign n102 = i2c_fault_int ? n101 : n103;
  /*# top_asic.vhd:795:34 */
  assign n103 = clk_div[25]; // extract
  /*# top_asic.vhd:829:25 */
  assign n134 = i2c_scl_stuck ? 1'b0 : 1'b1;
  /*# top_asic.vhd:830:25 */
  assign n137 = i2c_sda_stuck ? 1'b0 : 1'b1;
  /*# top_asic.vhd:845:52 */
  assign n141 = ~m_sda_o;
  /*# top_asic.vhd:845:40 */
  assign n143 = n141 & 1'b1;
  /*# top_asic.vhd:845:25 */
  assign n145 = 1'b0 | n143;
  /*# top_asic.vhd:844:23 */
  assign n146 = n145 ? 1'b1 : 1'b0;
  /*# top_asic.vhd:848:52 */
  assign n150 = ~m_scl_o;
  /*# top_asic.vhd:848:40 */
  assign n152 = n150 & 1'b1;
  /*# top_asic.vhd:848:25 */
  assign n154 = 1'b0 | n152;
  /*# top_asic.vhd:847:23 */
  assign n155 = n154 ? 1'b1 : 1'b0;
  /*# top_asic.vhd:867:27 */
  assign n174 = 1'b1 ? sda_i_sync : scl_i_sync;
  /*# top_asic.vhd:868:27 */
  assign n175 = 1'b1 ? scl_i_sync : sda_i_sync;
  /*# top_asic.vhd:949:41 */
  assign n185 = ~lr_d;
  /*# top_asic.vhd:949:32 */
  assign n186 = n185 & lrclk_int;
  /*# top_asic.vhd:952:38 */
  assign n188 = slot_cnt + 8'b00000001;
  /*# top_asic.vhd:949:13 */
  assign n190 = n186 ? 8'b00000001 : n188;
  /*# top_asic.vhd:955:24 */
  assign n192 = act_win == 16'b1111111111111111;
  /*# top_asic.vhd:962:36 */
  assign n194 = act_win + 16'b0000000000000001;
  /*# top_asic.vhd:964:27 */
  assign n195 = sd_a_f != sd_a_d;
  /*# top_asic.vhd:965:46 */
  assign n196 = slot_cnt[7:5]; // extract
  /*# top_asic.vhd:964:17 */
  assign n201 = n195 ? n823 : act_a;
  /*# top_asic.vhd:967:27 */
  assign n202 = sd_b_f != sd_b_d;
  /*# top_asic.vhd:968:46 */
  assign n203 = slot_cnt[7:5]; // extract
  /*# top_asic.vhd:967:17 */
  assign n208 = n202 ? n858 : act_b;
  /*# top_asic.vhd:955:13 */
  assign n210 = n192 ? 8'b00000000 : n201;
  /*# top_asic.vhd:955:13 */
  assign n212 = n192 ? 8'b00000000 : n208;
  /*# top_asic.vhd:955:13 */
  assign n216 = n192 ? 16'b0000000000000000 : n194;
  /*# top_asic.vhd:1006:22 */
  assign n228 = {1'b1, en_48v_drv};
  /*# top_asic.vhd:1007:37 */
  assign n229 = udp_flags_int[0]; // extract
  /*# top_asic.vhd:1007:22 */
  assign n230 = {n228, n229};
  /*# top_asic.vhd:1008:22 */
  assign n231 = {n230, en_48v_int};
  /*# top_asic.vhd:1009:22 */
  assign n232 = {n231, en48_permit};
  /*# top_asic.vhd:1010:22 */
  assign n233 = {n232, i2c_st_done};
  /*# top_asic.vhd:1011:22 */
  assign n234 = {n233, i2c_sda_drv_ok};
  /*# top_asic.vhd:1012:22 */
  assign n235 = {n234, i2c_scl_drv_ok};
  /*# top_asic.vhd:1025:21 */
  assign n237 = {1'b1, adc_cfg_ok_int};
  /*# top_asic.vhd:1026:21 */
  assign n238 = {n237, adc_pll_lock_int};
  /*# top_asic.vhd:1027:21 */
  assign n239 = {n238, boot_done_int};
  /*# top_asic.vhd:1028:21 */
  assign n240 = {n239, i2c_sda_stuck};
  /*# top_asic.vhd:1029:21 */
  assign n241 = {n240, i2c_scl_stuck};
  /*# top_asic.vhd:1030:21 */
  assign n242 = {n241, i2c_stuck_int};
  /*# top_asic.vhd:1031:21 */
  assign n243 = {n242, i2c_fault_int};
  /*# top_asic.vhd:1037:18 */
  assign n244 = ~pll_locked;
  /*# top_asic.vhd:1038:18 */
  assign n245 = ~sys_rst;
  /*# top_asic.vhd:1047:37 */
  assign n249 = rst_sync_a[0]; // extract
  /*# top_asic.vhd:1047:41 */
  assign n251 = {n249, 1'b1};
  /*# top_asic.vhd:1056:37 */
  assign n259 = rst_sync_r[0]; // extract
  /*# top_asic.vhd:1056:41 */
  assign n261 = {n259, 1'b1};
  /*# top_asic.vhd:1065:37 */
  assign n269 = rst_sync_b[0]; // extract
  /*# top_asic.vhd:1065:41 */
  assign n271 = {n269, 1'b1};
  /*# top_asic.vhd:1069:34 */
  assign n276 = rst_sync_a[1]; // extract
  /*# top_asic.vhd:1069:20 */
  assign n277 = ~n276;
  /*# top_asic.vhd:1070:34 */
  assign n278 = rst_sync_r[1]; // extract
  /*# top_asic.vhd:1070:20 */
  assign n279 = ~n278;
  /*# top_asic.vhd:1071:34 */
  assign n280 = rst_sync_b[1]; // extract
  /*# top_asic.vhd:1071:20 */
  assign n281 = ~n280;
  /*# top_asic.vhd:1072:30 */
  assign n282 = rst_sync_r[1]; // extract
  /*# top_asic.vhd:1088:32 */
  assign n287 = $unsigned(phy_rst_cnt) < $unsigned(22'b0001111010000100100000);
  /*# top_asic.vhd:1089:48 */
  assign n289 = phy_rst_cnt + 22'b0000000000000000000001;
  /*# top_asic.vhd:1088:17 */
  assign n290 = n287 ? n289 : phy_rst_cnt;
  /*# top_asic.vhd:1088:17 */
  assign n293 = n287 ? 1'b0 : 1'b1;
  /*# top_asic.vhd:1080:13 */
  assign n295 = sys_rst_b ? 22'b0000000000000000000000 : n290;
  /*# top_asic.vhd:1080:13 */
  assign n297 = sys_rst_b ? 1'b0 : n293;
  /*# top_asic.vhd:1129:32 */
  assign n305 = $unsigned(adc_rst_cnt) < $unsigned(27'b000010011000100101101000000);
  /*# top_asic.vhd:1130:50 */
  assign n307 = adc_rst_cnt + 27'b000000000000000000000000001;
  /*# top_asic.vhd:1129:17 */
  assign n308 = n305 ? n307 : adc_rst_cnt;
  /*# top_asic.vhd:1129:17 */
  assign n311 = n305 ? 1'b0 : 1'b1;
  /*# top_asic.vhd:1116:13 */
  assign n313 = sys_rst_b ? 27'b000000000000000000000000000 : n308;
  /*# top_asic.vhd:1116:13 */
  assign n315 = sys_rst_b ? 1'b0 : n311;
  /*# top_asic.vhd:1147:49 */
  assign n322 = ~pll_lock_s2;
  /*# top_asic.vhd:1147:33 */
  assign n323 = n322 & pll_lock_d;
  /*# top_asic.vhd:1147:68 */
  assign n325 = pll_drop != 8'b11111111;
  /*# top_asic.vhd:1147:55 */
  assign n326 = n325 & n323;
  /*# top_asic.vhd:1148:38 */
  assign n328 = pll_drop + 8'b00000001;
  /*# top_asic.vhd:1161:34 */
  assign n332 = rst_n_d & rst_seen;
  /*# top_asic.vhd:1161:65 */
  assign n334 = rst_drop != 8'b11111111;
  /*# top_asic.vhd:1161:52 */
  assign n335 = n334 & n332;
  /*# top_asic.vhd:1162:38 */
  assign n337 = rst_drop + 8'b00000001;
  /*# top_asic.vhd:1161:13 */
  assign n339 = n335 ? 1'b1 : rst_ever;
  /*# top_asic.vhd:1161:13 */
  assign n340 = n335 ? n337 : rst_drop;
  /*# top_asic.vhd:1159:13 */
  assign n341 = adc_rst_n_int ? rst_ever : n339;
  /*# top_asic.vhd:1159:13 */
  assign n344 = adc_rst_n_int ? rst_drop : n340;
  /*# top_asic.vhd:1199:28 */
  assign n359 = $unsigned(pwr_cnt) < $unsigned(27'b010111110101111000010000000);
  /*# top_asic.vhd:1200:40 */
  assign n361 = pwr_cnt + 27'b000000000000000000000000001;
  /*# top_asic.vhd:1199:17 */
  assign n362 = n359 ? n361 : pwr_cnt;
  /*# top_asic.vhd:1202:28 */
  assign n364 = $unsigned(pwr_cnt) >= $unsigned(27'b001011111010111100001000000);
  /*# top_asic.vhd:1202:17 */
  assign n366 = n364 ? 1'b1 : en_15v_int;
  /*# top_asic.vhd:1205:28 */
  assign n368 = $unsigned(pwr_cnt) >= $unsigned(27'b010111110101111000010000000);
  /*# top_asic.vhd:1205:17 */
  assign n370 = n368 ? 1'b1 : en_48v_int;
  /*# top_asic.vhd:1194:13 */
  assign n372 = sys_rst_b ? 27'b000000000000000000000000000 : n362;
  /*# top_asic.vhd:1194:13 */
  assign n374 = sys_rst_b ? 1'b0 : n366;
  /*# top_asic.vhd:1194:13 */
  assign n376 = sys_rst_b ? 1'b0 : n370;
  /*# top_asic.vhd:1217:24 */
  assign n383 = 1'b1 ? 1'b1 : 1'b0;
  /*# top_asic.vhd:1253:23 */
  assign n416 = 1'b0 ? 1'b0 : 1'b1;
  /*# top_asic.vhd:1255:48 */
  assign n418 = udp_flags_int[0]; // extract
  /*# top_asic.vhd:1255:31 */
  assign n419 = en_48v_int & n418;
  /*# top_asic.vhd:1255:52 */
  assign n420 = n419 & en48_permit;
  /*# top_asic.vhd:1255:68 */
  assign n421 = n420 & ph_wd_gate;
  /*# top_asic.vhd:1259:32 */
  assign n423 = 1'b0 ? lrclk_test : clk_18m;
  /*# top_asic.vhd:1275:36 */
  assign n428 = lrclk_div + 26'b00000000000000000000000001;
  /*# top_asic.vhd:1278:38 */
  assign n431 = lrclk_div[25]; // extract
  /*# top_asic.vhd:1283:33 */
  assign n433 = 1'b0 ? lrclk_test : lrclk_int;
  /*# top_asic.vhd:1295:30 */
  assign n438 = active_tx == 2'b00;
  /*# top_asic.vhd:1301:36 */
  assign n439 = ~tx_busy_int;
  /*# top_asic.vhd:1304:25 */
  assign n441 = udp_tx_start_int ? 2'b10 : active_tx;
  /*# top_asic.vhd:1302:25 */
  assign n443 = arp_tx_req_int ? 2'b01 : n441;
  /*# top_asic.vhd:1301:21 */
  assign n444 = n439 ? n443 : active_tx;
  /*# top_asic.vhd:1309:34 */
  assign n446 = active_tx == 2'b01;
  /*# top_asic.vhd:1309:60 */
  assign n447 = ~arp_tx_req_int;
  /*# top_asic.vhd:1309:41 */
  assign n448 = n447 & n446;
  /*# top_asic.vhd:1311:37 */
  assign n450 = active_tx == 2'b10;
  /*# top_asic.vhd:1311:65 */
  assign n451 = ~udp_tx_start_int;
  /*# top_asic.vhd:1311:44 */
  assign n452 = n451 & n450;
  /*# top_asic.vhd:1311:21 */
  assign n454 = n452 ? 2'b00 : active_tx;
  /*# top_asic.vhd:1309:21 */
  assign n456 = n448 ? 2'b00 : n454;
  /*# top_asic.vhd:1295:17 */
  assign n457 = n438 ? n444 : n456;
  /*# top_asic.vhd:1292:13 */
  assign n459 = sys_rst_r ? 2'b00 : n457;
  /*# top_asic.vhd:1319:52 */
  assign n463 = active_tx == 2'b01;
  /*# top_asic.vhd:1319:37 */
  assign n464 = n463 ? arp_tx_req_int : n467;
  /*# top_asic.vhd:1320:54 */
  assign n466 = active_tx == 2'b10;
  /*# top_asic.vhd:1319:59 */
  assign n467 = n466 ? udp_tx_start_int : 1'b0;
  /*# top_asic.vhd:1323:54 */
  assign n470 = active_tx == 2'b01;
  /*# top_asic.vhd:1323:39 */
  assign n471 = n470 ? arp_tx_data_int : n474;
  /*# top_asic.vhd:1324:54 */
  assign n473 = active_tx == 2'b10;
  /*# top_asic.vhd:1323:61 */
  assign n474 = n473 ? udp_tx_data_int : 8'b00000000;
  /*# top_asic.vhd:1327:53 */
  assign n477 = active_tx == 2'b01;
  /*# top_asic.vhd:1327:38 */
  assign n478 = n477 ? tx_ready_int : 1'b0;
  /*# top_asic.vhd:1328:53 */
  assign n481 = active_tx == 2'b10;
  /*# top_asic.vhd:1328:38 */
  assign n482 = n481 ? tx_ready_int : 1'b0;
  /*# top_asic.vhd:1342:5 */
  tdm8_master u_master (
    .rst(sys_rst_a),
    .clk_in(clk_18m),
    .bclk_out(),
    .lrclk_out(u_master_n485));
  /*# top_asic.vhd:1363:31 */
  assign n490 = 1'b0 ? sdata_in_A : sdata_in_B;
  /*# top_asic.vhd:1365:5 */
  tdm8_rx u_rx_a (
    .rst(sys_rst_a),
    .bclk_in(clk_18m),
    .lrclk_in(lrclk_int),
    .sdata_in(sdata_in_A),
    .ch_data_out(u_rx_a_n491));
  /*# top_asic.vhd:1373:5 */
  tdm8_rx u_rx_b (
    .rst(sys_rst_a),
    .bclk_in(clk_18m),
    .lrclk_in(lrclk_int),
    .sdata_in(sdata_b_sel),
    .ch_data_out(u_rx_b_n494));
  /*# top_asic.vhd:1394:5 */
  tdm16_merge u_merge (
    .clk(clk_18m),
    .rst(sys_rst_a),
    .lrclk_pulse(lrclk_int),
    .ch_data_a(ch_data_a_int),
    .ch_data_b(ch_data_b_int),
    .tdm16_out(u_merge_n497),
    .tdm16_valid(u_merge_n498));
  /*# top_asic.vhd:1409:5 */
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
    .fifo_wr_en(u_fmt_n503),
    .fifo_wr_data(u_fmt_n504),
    .packet_ready(u_fmt_n505));
  /*# top_asic.vhd:1447:5 */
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
  /*# top_asic.vhd:1459:5 */
  rmii_rx u_rmii_rx (
    .clk_50m(rmii_ref_clk),
    .rst(sys_rst_r),
    .rmii_crs_dv(rmii_crs_dv),
    .rmii_rxd(rmii_rxd),
    .rx_data(u_rmii_rx_n513),
    .rx_valid(u_rmii_rx_n514),
    .rx_end(u_rmii_rx_n515),
    .rx_error(u_rmii_rx_n516));
  /*# top_asic.vhd:1478:5 */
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
    .fifo_rd_en(u_udp_n529),
    .tx_start(u_udp_n530),
    .tx_data(u_udp_n531));
  /*# top_asic.vhd:1542:13 */
  assign n546 = arp_learn_val ? arp_learn_mac : pc_mac_r;
  /*# top_asic.vhd:1540:13 */
  assign n548 = sys_rst_r ? 48'b101000001010110110011111001000100100101101101110 : n546;
  /*# top_asic.vhd:1548:5 */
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
    .learn_mac(u_arp_n551),
    .learn_valid(u_arp_n552),
    .arp_tx_req(u_arp_n553),
    .arp_tx_data(u_arp_n554));
  /*# top_asic.vhd:1565:5 */
  rmii_tx u_rmii (
    .clk_50m(rmii_ref_clk),
    .rst(sys_rst_r),
    .tx_start(tx_start_int),
    .tx_data(tx_data_int),
    .tx_ready(u_rmii_n563),
    .tx_busy(u_rmii_n564),
    .rmii_tx_en(u_rmii_n565),
    .rmii_txd(u_rmii_n566));
  /*# top_asic.vhd:1576:5 */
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
    .data_rd(u_i2c_master_n575),
    .busy(u_i2c_master_n576),
    .ack_error(u_i2c_master_n577),
    .addr_nack(u_i2c_master_n578),
    .bus_stuck(u_i2c_master_n579),
    .scl_stuck(u_i2c_master_n580),
    .sda_stuck(u_i2c_master_n581),
    .scl_drv_ok(u_i2c_master_n582),
    .sda_drv_ok(u_i2c_master_n583),
    .selftest_done(u_i2c_master_n584),
    .recovered(u_i2c_master_n585),
    .scl_o(u_i2c_master_n586),
    .sda_o(u_i2c_master_n587));
  /*# top_asic.vhd:1615:5 */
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
    .boot_done(u_adau_sequencer_n614),
    .udp_ack(u_adau_sequencer_n615),
    .i2c_ena(u_adau_sequencer_n616),
    .i2c_addr(u_adau_sequencer_n617),
    .i2c_reg_addr(u_adau_sequencer_n618),
    .i2c_data_wr(u_adau_sequencer_n619),
    .i2c_rd_mode(u_adau_sequencer_n620),
    .i2c_probe(u_adau_sequencer_n621),
    .i2c_fault(u_adau_sequencer_n622),
    .adc_pll_lock(u_adau_sequencer_n623),
    .adc_cfg_ok(u_adau_sequencer_n624),
    .dbg_rd_pll(),
    .dbg_rd_sai(),
    .dbg_scan_cnt(u_adau_sequencer_n627),
    .dbg_scan_addr(u_adau_sequencer_n628),
    .dbg_scan_mask(u_adau_sequencer_n629),
    .dbg_ot(u_adau_sequencer_n630),
    .dbg_health(u_adau_sequencer_n631),
    .dbg_vfy_mask(u_adau_sequencer_n632));
  /*# top_asic.vhd:1664:40 */
  assign n674 = dbg_status_int[7]; // extract
  /*# top_asic.vhd:1664:44 */
  assign n675 = {n674, rst_sync};
  /*# top_asic.vhd:1664:55 */
  assign n676 = {n675, pll_lost_sync};
  /*# top_asic.vhd:1665:40 */
  assign n677 = dbg_status_int[4:0]; // extract
  /*# top_asic.vhd:1665:24 */
  assign n678 = {n676, n677};
  /*# top_asic.vhd:1674:42 */
  assign n679 = dbg_vfy_mask_int[7]; // extract
  /*# top_asic.vhd:1674:46 */
  assign n680 = {n679, i2c_recovered};
  /*# top_asic.vhd:1675:42 */
  assign n681 = dbg_vfy_mask_int[5:0]; // extract
  /*# top_asic.vhd:1675:24 */
  assign n682 = {n680, n681};
  /*# top_asic.vhd:1680:5 */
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
    .udp_req(u_udp_rx_n708),
    .udp_adc_sel(u_udp_rx_n709),
    .udp_ch_sel(u_udp_rx_n710),
    .udp_gain(u_udp_rx_n711),
    .udp_flags(u_udp_rx_n712),
    .udp_flags_wr());
  /*# top_asic.vhd:1046:9 */
  always @(posedge clk_18m or posedge sys_rst)
    if (sys_rst)
      n726 <= 2'b00;
    else
      n726 <= n251;
  /*# top_asic.vhd:1055:9 */
  always @(posedge rmii_ref_clk or posedge sys_rst)
    if (sys_rst)
      n727 <= 2'b00;
    else
      n727 <= n261;
  /*# top_asic.vhd:1064:9 */
  always @(posedge clk_50m_board or posedge sys_rst)
    if (sys_rst)
      n728 <= 2'b00;
    else
      n728 <= n271;
  /*# top_asic.vhd:780:9 */
  always @(posedge clk_50m_board)
    n729 <= n96;
  initial
    n729 = 26'b00000000000000000000000000;
  /*# top_asic.vhd:1079:9 */
  always @(posedge clk_50m_board)
    n730 <= n295;
  initial
    n730 = 22'b0000000000000000000000;
  /*# top_asic.vhd:1079:9 */
  always @(posedge clk_50m_board)
    n731 <= n297;
  initial
    n731 = 1'b0;
  /*# top_asic.vhd:1115:9 */
  always @(posedge clk_50m_board)
    n732 <= n313;
  initial
    n732 = 27'b000000000000000000000000000;
  /*# top_asic.vhd:1115:9 */
  always @(posedge clk_50m_board)
    n733 <= n315;
  initial
    n733 = 1'b0;
  /*# top_asic.vhd:1193:9 */
  always @(posedge clk_50m_board)
    n734 <= n372;
  initial
    n734 = 27'b000000000000000000000000000;
  /*# top_asic.vhd:1193:9 */
  always @(posedge clk_50m_board)
    n735 <= n374;
  initial
    n735 = 1'b0;
  /*# top_asic.vhd:1193:9 */
  always @(posedge clk_50m_board)
    n736 <= n376;
  initial
    n736 = 1'b0;
  /*# top_asic.vhd:1291:9 */
  always @(posedge rmii_ref_clk)
    n737 <= n459;
  initial
    n737 = 2'b00;
  /*# top_asic.vhd:859:9 */
  always @(posedge rmii_ref_clk or posedge sys_rst)
    if (sys_rst)
      n738 <= 1'b1;
    else
      n738 <= i2c_scl_i;
  /*# top_asic.vhd:859:9 */
  always @(posedge rmii_ref_clk or posedge sys_rst)
    if (sys_rst)
      n739 <= 1'b1;
    else
      n739 <= scl_i_meta;
  /*# top_asic.vhd:859:9 */
  always @(posedge rmii_ref_clk or posedge sys_rst)
    if (sys_rst)
      n740 <= 1'b1;
    else
      n740 <= i2c_sda_i;
  /*# top_asic.vhd:859:9 */
  always @(posedge rmii_ref_clk or posedge sys_rst)
    if (sys_rst)
      n741 <= 1'b1;
    else
      n741 <= sda_i_meta;
  /*# top_asic.vhd:1656:9 */
  always @(posedge clk_18m)
    n742 <= dbg_status2_int;
  initial
    n742 = 8'b00000000;
  /*# top_asic.vhd:1656:9 */
  always @(posedge clk_18m)
    n743 <= dbgt_meta;
  initial
    n743 = 8'b00000000;
  /*# top_asic.vhd:1656:9 */
  always @(posedge clk_18m)
    n744 <= dbg_scan_cnt_int;
  initial
    n744 = 8'b00000000;
  /*# top_asic.vhd:1656:9 */
  always @(posedge clk_18m)
    n745 <= dbgu_meta;
  initial
    n745 = 8'b00000000;
  /*# top_asic.vhd:1656:9 */
  always @(posedge clk_18m)
    n746 <= dbg_scan_addr_int;
  initial
    n746 = 8'b00000000;
  /*# top_asic.vhd:1656:9 */
  always @(posedge clk_18m)
    n747 <= dbgv_meta;
  initial
    n747 = 8'b00000000;
  /*# top_asic.vhd:1656:9 */
  always @(posedge clk_18m)
    n748 <= n682;
  initial
    n748 = 8'b00000000;
  /*# top_asic.vhd:1656:9 */
  always @(posedge clk_18m)
    n749 <= dbgx_meta;
  initial
    n749 = 8'b00000000;
  /*# top_asic.vhd:1656:9 */
  always @(posedge clk_18m)
    n750 <= dbg_scan_mask_int;
  initial
    n750 = 8'b00000000;
  /*# top_asic.vhd:1656:9 */
  always @(posedge clk_18m)
    n751 <= dbgw_meta;
  initial
    n751 = 8'b00000000;
  /*# top_asic.vhd:927:9 */
  always @(negedge clk_18m)
    n752 <= sdata_in_A;
  initial
    n752 = 1'b0;
  /*# top_asic.vhd:927:9 */
  always @(negedge clk_18m)
    n753 <= sdata_in_B;
  initial
    n753 = 1'b0;
  /*# top_asic.vhd:935:9 */
  always @(posedge clk_18m)
    n754 <= sd_a_f;
  initial
    n754 = 1'b0;
  /*# top_asic.vhd:935:9 */
  always @(posedge clk_18m)
    n755 <= sd_b_f;
  initial
    n755 = 1'b0;
  /*# top_asic.vhd:935:9 */
  always @(posedge clk_18m)
    n756 <= n210;
  initial
    n756 = 8'b00000000;
  /*# top_asic.vhd:935:9 */
  always @(posedge clk_18m)
    n757 <= n212;
  initial
    n757 = 8'b00000000;
  /*# top_asic.vhd:935:9 */
  assign n758 = n192 ? act_a : act_a_l;
  /*# top_asic.vhd:935:9 */
  always @(posedge clk_18m)
    n759 <= n758;
  initial
    n759 = 8'b00000000;
  /*# top_asic.vhd:935:9 */
  assign n760 = n192 ? act_b : act_b_l;
  /*# top_asic.vhd:935:9 */
  always @(posedge clk_18m)
    n761 <= n760;
  initial
    n761 = 8'b00000000;
  /*# top_asic.vhd:935:9 */
  always @(posedge clk_18m)
    n762 <= n190;
  initial
    n762 = 8'b00000000;
  /*# top_asic.vhd:935:9 */
  always @(posedge clk_18m)
    n763 <= lrclk_int;
  initial
    n763 = 1'b0;
  /*# top_asic.vhd:1142:9 */
  always @(posedge clk_50m_board)
    n764 <= pll_locked;
  initial
    n764 = 1'b0;
  /*# top_asic.vhd:1142:9 */
  always @(posedge clk_50m_board)
    n765 <= pll_lock_s1;
  initial
    n765 = 1'b0;
  /*# top_asic.vhd:1142:9 */
  always @(posedge clk_50m_board)
    n766 <= pll_lock_s2;
  initial
    n766 = 1'b0;
  /*# top_asic.vhd:1142:9 */
  assign n767 = n326 ? n328 : pll_drop;
  /*# top_asic.vhd:1142:9 */
  always @(posedge clk_50m_board)
    n768 <= n767;
  initial
    n768 = 8'b00000000;
  /*# top_asic.vhd:1142:9 */
  assign n769 = n326 ? 1'b1 : pll_ever_lost;
  /*# top_asic.vhd:1142:9 */
  always @(posedge clk_50m_board)
    n770 <= n769;
  initial
    n770 = 1'b0;
  /*# top_asic.vhd:1142:9 */
  always @(posedge clk_50m_board)
    n771 <= n341;
  initial
    n771 = 1'b0;
  /*# top_asic.vhd:1656:9 */
  always @(posedge clk_18m)
    n772 <= rst_ever;
  initial
    n772 = 1'b0;
  /*# top_asic.vhd:1656:9 */
  always @(posedge clk_18m)
    n773 <= rst_meta;
  initial
    n773 = 1'b0;
  /*# top_asic.vhd:1656:9 */
  always @(posedge clk_18m)
    n774 <= pll_ever_lost;
  initial
    n774 = 1'b0;
  /*# top_asic.vhd:1656:9 */
  always @(posedge clk_18m)
    n775 <= pll_lost_meta;
  initial
    n775 = 1'b0;
  /*# top_asic.vhd:1656:9 */
  always @(posedge clk_18m)
    n776 <= dbg_health_int;
  initial
    n776 = 8'b00000000;
  /*# top_asic.vhd:1656:9 */
  always @(posedge clk_18m)
    n777 <= dbgy_meta;
  initial
    n777 = 8'b00000000;
  /*# top_asic.vhd:1656:9 */
  always @(posedge clk_18m)
    n778 <= dbg_ot_int;
  initial
    n778 = 8'b00000000;
  /*# top_asic.vhd:1656:9 */
  always @(posedge clk_18m)
    n779 <= dbgz_meta;
  initial
    n779 = 8'b00000000;
  /*# top_asic.vhd:1142:9 */
  always @(posedge clk_50m_board)
    n780 <= adc_rst_n_int;
  initial
    n780 = 1'b0;
  /*# top_asic.vhd:1142:9 */
  assign n781 = adc_rst_n_int ? 1'b1 : rst_seen;
  /*# top_asic.vhd:1142:9 */
  always @(posedge clk_50m_board)
    n782 <= n781;
  initial
    n782 = 1'b0;
  /*# top_asic.vhd:1142:9 */
  always @(posedge clk_50m_board)
    n783 <= n344;
  initial
    n783 = 8'b00000000;
  /*# top_asic.vhd:935:9 */
  always @(posedge clk_18m)
    n784 <= n216;
  initial
    n784 = 16'b0000000000000000;
  /*# top_asic.vhd:1656:9 */
  always @(posedge clk_18m)
    n785 <= n678;
  initial
    n785 = 8'b00000000;
  /*# top_asic.vhd:1656:9 */
  always @(posedge clk_18m)
    n786 <= dbgs_meta;
  initial
    n786 = 8'b00000000;
  /*# top_asic.vhd:1539:9 */
  always @(posedge rmii_ref_clk)
    n787 <= n548;
  initial
    n787 = 48'b101000001010110110011111001000100100101101101110;
  /*# top_asic.vhd:1274:9 */
  always @(posedge clk_18m)
    n788 <= n428;
  initial
    n788 = 26'b00000000000000000000000000;
  /*# top_asic.vhd:965:21 */
  assign n789 = n196[2]; // extract
  /*# top_asic.vhd:965:21 */
  assign n790 = ~n789;
  /*# top_asic.vhd:965:21 */
  assign n791 = n196[1]; // extract
  /*# top_asic.vhd:965:21 */
  assign n792 = ~n791;
  /*# top_asic.vhd:965:21 */
  assign n793 = n790 & n792;
  /*# top_asic.vhd:965:21 */
  assign n794 = n790 & n791;
  /*# top_asic.vhd:965:21 */
  assign n795 = n789 & n792;
  /*# top_asic.vhd:965:21 */
  assign n796 = n789 & n791;
  /*# top_asic.vhd:965:21 */
  assign n797 = n196[0]; // extract
  /*# top_asic.vhd:965:21 */
  assign n798 = ~n797;
  /*# top_asic.vhd:965:21 */
  assign n799 = n793 & n798;
  /*# top_asic.vhd:965:21 */
  assign n800 = n793 & n797;
  /*# top_asic.vhd:965:21 */
  assign n801 = n794 & n798;
  /*# top_asic.vhd:965:21 */
  assign n802 = n794 & n797;
  /*# top_asic.vhd:965:21 */
  assign n803 = n795 & n798;
  /*# top_asic.vhd:965:21 */
  assign n804 = n795 & n797;
  /*# top_asic.vhd:965:21 */
  assign n805 = n796 & n798;
  /*# top_asic.vhd:965:21 */
  assign n806 = n796 & n797;
  /*# top_asic.vhd:965:21 */
  assign n807 = act_a[0]; // extract
  /*# top_asic.vhd:965:21 */
  assign n808 = n799 ? 1'b1 : n807;
  /*# top_asic.vhd:965:21 */
  assign n809 = act_a[1]; // extract
  /*# top_asic.vhd:965:21 */
  assign n810 = n800 ? 1'b1 : n809;
  /*# top_asic.vhd:965:21 */
  assign n811 = act_a[2]; // extract
  /*# top_asic.vhd:965:21 */
  assign n812 = n801 ? 1'b1 : n811;
  /*# top_asic.vhd:965:21 */
  assign n813 = act_a[3]; // extract
  /*# top_asic.vhd:965:21 */
  assign n814 = n802 ? 1'b1 : n813;
  /*# top_asic.vhd:965:21 */
  assign n815 = act_a[4]; // extract
  /*# top_asic.vhd:965:21 */
  assign n816 = n803 ? 1'b1 : n815;
  /*# top_asic.vhd:965:21 */
  assign n817 = act_a[5]; // extract
  /*# top_asic.vhd:965:21 */
  assign n818 = n804 ? 1'b1 : n817;
  /*# top_asic.vhd:965:21 */
  assign n819 = act_a[6]; // extract
  /*# top_asic.vhd:965:21 */
  assign n820 = n805 ? 1'b1 : n819;
  /*# top_asic.vhd:965:21 */
  assign n821 = act_a[7]; // extract
  /*# top_asic.vhd:965:21 */
  assign n822 = n806 ? 1'b1 : n821;
  /*# top_asic.vhd:965:21 */
  assign n823 = {n822, n820, n818, n816, n814, n812, n810, n808};
  /*# top_asic.vhd:968:21 */
  assign n824 = n203[2]; // extract
  /*# top_asic.vhd:968:21 */
  assign n825 = ~n824;
  /*# top_asic.vhd:968:21 */
  assign n826 = n203[1]; // extract
  /*# top_asic.vhd:968:21 */
  assign n827 = ~n826;
  /*# top_asic.vhd:968:21 */
  assign n828 = n825 & n827;
  /*# top_asic.vhd:968:21 */
  assign n829 = n825 & n826;
  /*# top_asic.vhd:968:21 */
  assign n830 = n824 & n827;
  /*# top_asic.vhd:968:21 */
  assign n831 = n824 & n826;
  /*# top_asic.vhd:968:21 */
  assign n832 = n203[0]; // extract
  /*# top_asic.vhd:968:21 */
  assign n833 = ~n832;
  /*# top_asic.vhd:968:21 */
  assign n834 = n828 & n833;
  /*# top_asic.vhd:968:21 */
  assign n835 = n828 & n832;
  /*# top_asic.vhd:968:21 */
  assign n836 = n829 & n833;
  /*# top_asic.vhd:968:21 */
  assign n837 = n829 & n832;
  /*# top_asic.vhd:968:21 */
  assign n838 = n830 & n833;
  /*# top_asic.vhd:968:21 */
  assign n839 = n830 & n832;
  /*# top_asic.vhd:968:21 */
  assign n840 = n831 & n833;
  /*# top_asic.vhd:968:21 */
  assign n841 = n831 & n832;
  /*# top_asic.vhd:968:21 */
  assign n842 = act_b[0]; // extract
  /*# top_asic.vhd:968:21 */
  assign n843 = n834 ? 1'b1 : n842;
  /*# top_asic.vhd:968:21 */
  assign n844 = act_b[1]; // extract
  /*# top_asic.vhd:968:21 */
  assign n845 = n835 ? 1'b1 : n844;
  /*# top_asic.vhd:968:21 */
  assign n846 = act_b[2]; // extract
  /*# top_asic.vhd:968:21 */
  assign n847 = n836 ? 1'b1 : n846;
  /*# top_asic.vhd:968:21 */
  assign n848 = act_b[3]; // extract
  /*# top_asic.vhd:968:21 */
  assign n849 = n837 ? 1'b1 : n848;
  /*# top_asic.vhd:968:21 */
  assign n850 = act_b[4]; // extract
  /*# top_asic.vhd:968:21 */
  assign n851 = n838 ? 1'b1 : n850;
  /*# top_asic.vhd:968:21 */
  assign n852 = act_b[5]; // extract
  /*# top_asic.vhd:968:21 */
  assign n853 = n839 ? 1'b1 : n852;
  /*# top_asic.vhd:968:21 */
  assign n854 = act_b[6]; // extract
  /*# top_asic.vhd:968:21 */
  assign n855 = n840 ? 1'b1 : n854;
  /*# top_asic.vhd:968:21 */
  assign n856 = act_b[7]; // extract
  /*# top_asic.vhd:968:21 */
  assign n857 = n841 ? 1'b1 : n856;
  /*# top_asic.vhd:968:21 */
  assign n858 = {n857, n855, n853, n851, n849, n847, n845, n843};
endmodule
