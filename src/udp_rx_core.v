// DO NOT EDIT. Regenerate with synth/convert_vhdl.sh; see notes/conversion.md.
// Generated from legacy/rtl/udp_rx_core.vhd,
// by `ghdl --synth --std=08 --latches --out=verilog top_system`, which converts
// the whole hierarchy in one pass so the top's generic values are applied.
// Source: UATR_TDM commit c1fc108c68fad7cef11b884a3e889c5dd4281cc6, vendored in legacy/rtl.
// GHDL 6.0.0 (mcode). Module names are the VHDL entity names; GHDL's
// architecture/generic suffixes are stripped.

module udp_rx_core
  (input  clk_50m,
   input  rst,
   input  [47:0] fpga_mac,
   input  [31:0] fpga_ip,
   input  [7:0] rx_data,
   input  rx_valid,
   input  rx_end,
   input  rx_error,
   output udp_req,
   input  udp_ack,
   output [1:0] udp_adc_sel,
   output [1:0] udp_ch_sel,
   output [7:0] udp_gain,
   output [7:0] udp_flags,
   output udp_flags_wr);
  reg [1:0] state;
  reg [6:0] byte_cnt;
  reg is_valid_pkt;
  reg [1:0] int_adc_sel;
  reg [1:0] int_ch_sel;
  reg [7:0] int_gain;
  reg [7:0] int_flags;
  reg have_flags;
  wire [7:0] n5438;
  wire n5439;
  wire n5441;
  wire n5442;
  wire n5445;
  wire [1:0] n5447;
  wire [6:0] n5450;
  wire n5453;
  wire n5456;
  wire n5458;
  wire [31:0] n5459;
  wire n5461;
  wire [7:0] n5462;
  wire n5463;
  wire n5464;
  wire n5466;
  wire n5467;
  wire [31:0] n5468;
  wire n5470;
  wire [7:0] n5471;
  wire n5472;
  wire n5473;
  wire n5475;
  wire n5476;
  wire [31:0] n5477;
  wire n5479;
  wire [7:0] n5480;
  wire n5481;
  wire n5482;
  wire n5484;
  wire n5485;
  wire [31:0] n5486;
  wire n5488;
  wire [7:0] n5489;
  wire n5490;
  wire n5491;
  wire n5493;
  wire n5494;
  wire [31:0] n5495;
  wire n5497;
  wire [7:0] n5498;
  wire n5499;
  wire n5500;
  wire n5502;
  wire n5503;
  wire [31:0] n5504;
  wire n5506;
  wire n5508;
  wire n5509;
  wire [31:0] n5510;
  wire n5512;
  wire n5514;
  wire n5515;
  wire [31:0] n5516;
  wire n5518;
  wire n5520;
  wire n5521;
  wire [31:0] n5522;
  wire n5524;
  wire [7:0] n5525;
  wire n5526;
  wire n5527;
  wire [31:0] n5528;
  wire n5530;
  wire [7:0] n5531;
  wire n5532;
  wire n5533;
  wire [31:0] n5534;
  wire n5536;
  wire [7:0] n5537;
  wire n5538;
  wire n5539;
  wire [31:0] n5540;
  wire n5542;
  wire [7:0] n5543;
  wire n5544;
  wire n5545;
  wire [31:0] n5546;
  wire n5548;
  wire [1:0] n5549;
  wire [1:0] n5550;
  wire [31:0] n5551;
  wire n5553;
  wire [31:0] n5554;
  wire n5556;
  wire [7:0] n5557;
  wire n5559;
  wire [7:0] n5560;
  wire [7:0] n5561;
  wire n5562;
  wire [1:0] n5563;
  wire [1:0] n5564;
  wire [7:0] n5565;
  wire [7:0] n5566;
  wire n5567;
  wire n5569;
  wire [1:0] n5570;
  wire [1:0] n5571;
  wire [7:0] n5572;
  wire [7:0] n5573;
  wire n5574;
  wire n5576;
  wire [1:0] n5577;
  wire [1:0] n5578;
  wire [7:0] n5579;
  wire [7:0] n5580;
  wire n5581;
  wire n5583;
  wire [1:0] n5584;
  wire [1:0] n5585;
  wire [7:0] n5586;
  wire [7:0] n5587;
  wire n5588;
  wire n5590;
  wire [1:0] n5591;
  wire [1:0] n5592;
  wire [7:0] n5593;
  wire [7:0] n5594;
  wire n5595;
  wire n5597;
  wire [1:0] n5598;
  wire [1:0] n5599;
  wire [7:0] n5600;
  wire [7:0] n5601;
  wire n5602;
  wire n5604;
  wire [1:0] n5605;
  wire [1:0] n5606;
  wire [7:0] n5607;
  wire [7:0] n5608;
  wire n5609;
  wire n5611;
  wire [1:0] n5612;
  wire [1:0] n5613;
  wire [7:0] n5614;
  wire [7:0] n5615;
  wire n5616;
  wire n5618;
  wire [1:0] n5619;
  wire [1:0] n5620;
  wire [7:0] n5621;
  wire [7:0] n5622;
  wire n5623;
  wire n5625;
  wire [1:0] n5626;
  wire [1:0] n5627;
  wire [7:0] n5628;
  wire [7:0] n5629;
  wire n5630;
  wire n5632;
  wire [1:0] n5633;
  wire [1:0] n5634;
  wire [7:0] n5635;
  wire [7:0] n5636;
  wire n5637;
  wire n5639;
  wire [1:0] n5640;
  wire [1:0] n5641;
  wire [7:0] n5642;
  wire [7:0] n5643;
  wire n5644;
  wire n5646;
  wire [1:0] n5647;
  wire [1:0] n5648;
  wire [7:0] n5649;
  wire [7:0] n5650;
  wire n5651;
  wire [31:0] n5652;
  wire n5654;
  wire [31:0] n5655;
  wire [31:0] n5657;
  wire [6:0] n5658;
  wire [1:0] n5660;
  wire [6:0] n5661;
  wire n5662;
  wire [6:0] n5663;
  wire n5664;
  wire [1:0] n5665;
  wire [1:0] n5666;
  wire [7:0] n5667;
  wire [7:0] n5668;
  wire n5669;
  wire [1:0] n5671;
  wire [6:0] n5672;
  wire n5673;
  wire [1:0] n5674;
  wire [1:0] n5675;
  wire [7:0] n5676;
  wire [7:0] n5677;
  wire n5678;
  wire [1:0] n5680;
  wire n5682;
  wire n5683;
  wire n5684;
  wire [1:0] n5687;
  wire [1:0] n5688;
  wire n5690;
  wire [7:0] n5691;
  wire n5693;
  wire n5695;
  wire [3:0] n5696;
  reg n5699;
  reg [1:0] n5701;
  reg [1:0] n5703;
  reg [7:0] n5705;
  reg [7:0] n5707;
  reg n5710;
  reg [1:0] n5713;
  reg [6:0] n5715;
  reg n5717;
  reg [1:0] n5719;
  reg [1:0] n5721;
  reg [7:0] n5723;
  reg [7:0] n5725;
  reg n5728;
  wire n5730;
  wire [1:0] n5732;
  wire [1:0] n5734;
  wire [7:0] n5736;
  wire [7:0] n5738;
  wire n5740;
  wire [1:0] n5742;
  wire [6:0] n5744;
  wire n5746;
  wire [1:0] n5747;
  wire [1:0] n5748;
  wire [7:0] n5749;
  wire [7:0] n5750;
  wire n5752;
  reg n5768;
  reg [1:0] n5769;
  reg [1:0] n5770;
  reg [7:0] n5771;
  reg [7:0] n5772;
  reg n5773;
  reg [1:0] n5774;
  reg [6:0] n5775;
  reg n5776;
  reg [1:0] n5777;
  reg [1:0] n5778;
  reg [7:0] n5779;
  reg [7:0] n5780;
  reg n5781;
  assign udp_req = n5768; //(module output)
  assign udp_adc_sel = n5769; //(module output)
  assign udp_ch_sel = n5770; //(module output)
  assign udp_gain = n5771; //(module output)
  assign udp_flags = n5772; //(module output)
  assign udp_flags_wr = n5773; //(module output)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:41:12 */
  always @*
    state = n5774; // (isignal)
  initial
    state = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:43:12 */
  always @*
    byte_cnt = n5775; // (isignal)
  initial
    byte_cnt = 7'b0000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:44:12 */
  always @*
    is_valid_pkt = n5776; // (isignal)
  initial
    is_valid_pkt = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:47:12 */
  always @*
    int_adc_sel = n5777; // (isignal)
  initial
    int_adc_sel = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:48:12 */
  always @*
    int_ch_sel = n5778; // (isignal)
  initial
    int_ch_sel = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:49:12 */
  always @*
    int_gain = n5779; // (isignal)
  initial
    int_gain = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:50:12 */
  always @*
    int_flags = n5780; // (isignal)
  initial
    int_flags = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:51:12 */
  always @*
    have_flags = n5781; // (isignal)
  initial
    have_flags = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:80:51 */
  assign n5438 = fpga_mac[47:40]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:80:40 */
  assign n5439 = rx_data != n5438;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:80:78 */
  assign n5441 = rx_data != 8'b11111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:80:66 */
  assign n5442 = n5441 & n5439;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:80:29 */
  assign n5445 = n5442 ? 1'b0 : 1'b1;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:76:25 */
  assign n5447 = rx_valid ? 2'b01 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:76:25 */
  assign n5450 = rx_valid ? 7'b0000001 : 7'b0000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:76:25 */
  assign n5453 = rx_valid ? n5445 : 1'b1;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:88:25 */
  assign n5456 = udp_ack ? 1'b0 : n5768;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:72:21 */
  assign n5458 = state == 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:41 */
  assign n5459 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:41 */
  assign n5461 = n5459 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:68 */
  assign n5462 = fpga_mac[39:32]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:57 */
  assign n5463 = rx_data != n5462;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:45 */
  assign n5464 = n5463 & n5461;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:95 */
  assign n5466 = rx_data != 8'b11111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:83 */
  assign n5467 = n5466 & n5464;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:44 */
  assign n5468 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:44 */
  assign n5470 = n5468 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:71 */
  assign n5471 = fpga_mac[31:24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:60 */
  assign n5472 = rx_data != n5471;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:48 */
  assign n5473 = n5472 & n5470;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:98 */
  assign n5475 = rx_data != 8'b11111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:86 */
  assign n5476 = n5475 & n5473;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:44 */
  assign n5477 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:44 */
  assign n5479 = n5477 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:71 */
  assign n5480 = fpga_mac[23:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:60 */
  assign n5481 = rx_data != n5480;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:48 */
  assign n5482 = n5481 & n5479;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:98 */
  assign n5484 = rx_data != 8'b11111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:86 */
  assign n5485 = n5484 & n5482;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:44 */
  assign n5486 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:44 */
  assign n5488 = n5486 == 32'b00000000000000000000000000000100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:71 */
  assign n5489 = fpga_mac[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:60 */
  assign n5490 = rx_data != n5489;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:48 */
  assign n5491 = n5490 & n5488;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:98 */
  assign n5493 = rx_data != 8'b11111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:86 */
  assign n5494 = n5493 & n5491;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:44 */
  assign n5495 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:44 */
  assign n5497 = n5495 == 32'b00000000000000000000000000000101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:71 */
  assign n5498 = fpga_mac[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:60 */
  assign n5499 = rx_data != n5498;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:48 */
  assign n5500 = n5499 & n5497;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:98 */
  assign n5502 = rx_data != 8'b11111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:86 */
  assign n5503 = n5502 & n5500;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:105:44 */
  assign n5504 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:105:44 */
  assign n5506 = n5504 == 32'b00000000000000000000000000001100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:105:61 */
  assign n5508 = rx_data != 8'b00001000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:105:49 */
  assign n5509 = n5508 & n5506;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:106:44 */
  assign n5510 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:106:44 */
  assign n5512 = n5510 == 32'b00000000000000000000000000001101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:106:61 */
  assign n5514 = rx_data != 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:106:49 */
  assign n5515 = n5514 & n5512;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:109:44 */
  assign n5516 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:109:44 */
  assign n5518 = n5516 == 32'b00000000000000000000000000010111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:109:61 */
  assign n5520 = rx_data != 8'b00010001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:109:49 */
  assign n5521 = n5520 & n5518;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:44 */
  assign n5522 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:44 */
  assign n5524 = n5522 == 32'b00000000000000000000000000011110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:71 */
  assign n5525 = fpga_ip[31:24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:61 */
  assign n5526 = rx_data != n5525;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:49 */
  assign n5527 = n5526 & n5524;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:44 */
  assign n5528 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:44 */
  assign n5530 = n5528 == 32'b00000000000000000000000000011111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:71 */
  assign n5531 = fpga_ip[23:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:61 */
  assign n5532 = rx_data != n5531;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:49 */
  assign n5533 = n5532 & n5530;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:44 */
  assign n5534 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:44 */
  assign n5536 = n5534 == 32'b00000000000000000000000000100000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:71 */
  assign n5537 = fpga_ip[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:61 */
  assign n5538 = rx_data != n5537;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:49 */
  assign n5539 = n5538 & n5536;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:44 */
  assign n5540 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:44 */
  assign n5542 = n5540 == 32'b00000000000000000000000000100001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:71 */
  assign n5543 = fpga_ip[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:61 */
  assign n5544 = rx_data != n5543;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:49 */
  assign n5545 = n5544 & n5542;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:119:44 */
  assign n5546 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:119:44 */
  assign n5548 = n5546 == 32'b00000000000000000000000000101010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:120:55 */
  assign n5549 = rx_data[3:2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:121:55 */
  assign n5550 = rx_data[1:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:123:44 */
  assign n5551 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:123:44 */
  assign n5553 = n5551 == 32'b00000000000000000000000000101011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:126:44 */
  assign n5554 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:126:44 */
  assign n5556 = n5554 == 32'b00000000000000000000000000101100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:126:29 */
  assign n5557 = n5556 ? rx_data : int_flags;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:126:29 */
  assign n5559 = n5556 ? 1'b1 : have_flags;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:123:29 */
  assign n5560 = n5553 ? rx_data : int_gain;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:123:29 */
  assign n5561 = n5553 ? int_flags : n5557;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:123:29 */
  assign n5562 = n5553 ? have_flags : n5559;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:119:29 */
  assign n5563 = n5548 ? n5549 : int_adc_sel;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:119:29 */
  assign n5564 = n5548 ? n5550 : int_ch_sel;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:119:29 */
  assign n5565 = n5548 ? int_gain : n5560;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:119:29 */
  assign n5566 = n5548 ? int_flags : n5561;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:119:29 */
  assign n5567 = n5548 ? have_flags : n5562;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:29 */
  assign n5569 = n5545 ? 1'b0 : is_valid_pkt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:29 */
  assign n5570 = n5545 ? int_adc_sel : n5563;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:29 */
  assign n5571 = n5545 ? int_ch_sel : n5564;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:29 */
  assign n5572 = n5545 ? int_gain : n5565;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:29 */
  assign n5573 = n5545 ? int_flags : n5566;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:29 */
  assign n5574 = n5545 ? have_flags : n5567;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:29 */
  assign n5576 = n5539 ? 1'b0 : n5569;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:29 */
  assign n5577 = n5539 ? int_adc_sel : n5570;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:29 */
  assign n5578 = n5539 ? int_ch_sel : n5571;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:29 */
  assign n5579 = n5539 ? int_gain : n5572;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:29 */
  assign n5580 = n5539 ? int_flags : n5573;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:29 */
  assign n5581 = n5539 ? have_flags : n5574;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:29 */
  assign n5583 = n5533 ? 1'b0 : n5576;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:29 */
  assign n5584 = n5533 ? int_adc_sel : n5577;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:29 */
  assign n5585 = n5533 ? int_ch_sel : n5578;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:29 */
  assign n5586 = n5533 ? int_gain : n5579;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:29 */
  assign n5587 = n5533 ? int_flags : n5580;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:29 */
  assign n5588 = n5533 ? have_flags : n5581;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:29 */
  assign n5590 = n5527 ? 1'b0 : n5583;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:29 */
  assign n5591 = n5527 ? int_adc_sel : n5584;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:29 */
  assign n5592 = n5527 ? int_ch_sel : n5585;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:29 */
  assign n5593 = n5527 ? int_gain : n5586;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:29 */
  assign n5594 = n5527 ? int_flags : n5587;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:29 */
  assign n5595 = n5527 ? have_flags : n5588;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:109:29 */
  assign n5597 = n5521 ? 1'b0 : n5590;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:109:29 */
  assign n5598 = n5521 ? int_adc_sel : n5591;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:109:29 */
  assign n5599 = n5521 ? int_ch_sel : n5592;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:109:29 */
  assign n5600 = n5521 ? int_gain : n5593;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:109:29 */
  assign n5601 = n5521 ? int_flags : n5594;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:109:29 */
  assign n5602 = n5521 ? have_flags : n5595;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:106:29 */
  assign n5604 = n5515 ? 1'b0 : n5597;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:106:29 */
  assign n5605 = n5515 ? int_adc_sel : n5598;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:106:29 */
  assign n5606 = n5515 ? int_ch_sel : n5599;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:106:29 */
  assign n5607 = n5515 ? int_gain : n5600;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:106:29 */
  assign n5608 = n5515 ? int_flags : n5601;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:106:29 */
  assign n5609 = n5515 ? have_flags : n5602;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:105:29 */
  assign n5611 = n5509 ? 1'b0 : n5604;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:105:29 */
  assign n5612 = n5509 ? int_adc_sel : n5605;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:105:29 */
  assign n5613 = n5509 ? int_ch_sel : n5606;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:105:29 */
  assign n5614 = n5509 ? int_gain : n5607;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:105:29 */
  assign n5615 = n5509 ? int_flags : n5608;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:105:29 */
  assign n5616 = n5509 ? have_flags : n5609;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:29 */
  assign n5618 = n5503 ? 1'b0 : n5611;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:29 */
  assign n5619 = n5503 ? int_adc_sel : n5612;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:29 */
  assign n5620 = n5503 ? int_ch_sel : n5613;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:29 */
  assign n5621 = n5503 ? int_gain : n5614;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:29 */
  assign n5622 = n5503 ? int_flags : n5615;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:29 */
  assign n5623 = n5503 ? have_flags : n5616;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:29 */
  assign n5625 = n5494 ? 1'b0 : n5618;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:29 */
  assign n5626 = n5494 ? int_adc_sel : n5619;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:29 */
  assign n5627 = n5494 ? int_ch_sel : n5620;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:29 */
  assign n5628 = n5494 ? int_gain : n5621;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:29 */
  assign n5629 = n5494 ? int_flags : n5622;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:29 */
  assign n5630 = n5494 ? have_flags : n5623;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:29 */
  assign n5632 = n5485 ? 1'b0 : n5625;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:29 */
  assign n5633 = n5485 ? int_adc_sel : n5626;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:29 */
  assign n5634 = n5485 ? int_ch_sel : n5627;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:29 */
  assign n5635 = n5485 ? int_gain : n5628;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:29 */
  assign n5636 = n5485 ? int_flags : n5629;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:29 */
  assign n5637 = n5485 ? have_flags : n5630;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:29 */
  assign n5639 = n5476 ? 1'b0 : n5632;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:29 */
  assign n5640 = n5476 ? int_adc_sel : n5633;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:29 */
  assign n5641 = n5476 ? int_ch_sel : n5634;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:29 */
  assign n5642 = n5476 ? int_gain : n5635;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:29 */
  assign n5643 = n5476 ? int_flags : n5636;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:29 */
  assign n5644 = n5476 ? have_flags : n5637;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:29 */
  assign n5646 = n5467 ? 1'b0 : n5639;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:29 */
  assign n5647 = n5467 ? int_adc_sel : n5640;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:29 */
  assign n5648 = n5467 ? int_ch_sel : n5641;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:29 */
  assign n5649 = n5467 ? int_gain : n5642;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:29 */
  assign n5650 = n5467 ? int_flags : n5643;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:29 */
  assign n5651 = n5467 ? have_flags : n5644;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:136:41 */
  assign n5652 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:136:41 */
  assign n5654 = n5652 == 32'b00000000000000000000000000101100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:139:54 */
  assign n5655 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:139:54 */
  assign n5657 = n5655 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:139:45 */
  assign n5658 = n5657[6:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:95:25 */
  assign n5660 = n5662 ? 2'b10 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:136:29 */
  assign n5661 = n5654 ? byte_cnt : n5658;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:95:25 */
  assign n5662 = n5654 & rx_valid;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:95:25 */
  assign n5663 = rx_valid ? n5661 : byte_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:95:25 */
  assign n5664 = rx_valid ? n5646 : is_valid_pkt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:95:25 */
  assign n5665 = rx_valid ? n5647 : int_adc_sel;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:95:25 */
  assign n5666 = rx_valid ? n5648 : int_ch_sel;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:95:25 */
  assign n5667 = rx_valid ? n5649 : int_gain;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:95:25 */
  assign n5668 = rx_valid ? n5650 : int_flags;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:95:25 */
  assign n5669 = rx_valid ? n5651 : have_flags;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:93:25 */
  assign n5671 = rx_end ? 2'b00 : n5660;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:93:25 */
  assign n5672 = rx_end ? byte_cnt : n5663;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:93:25 */
  assign n5673 = rx_end ? is_valid_pkt : n5664;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:93:25 */
  assign n5674 = rx_end ? int_adc_sel : n5665;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:93:25 */
  assign n5675 = rx_end ? int_ch_sel : n5666;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:93:25 */
  assign n5676 = rx_end ? int_gain : n5667;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:93:25 */
  assign n5677 = rx_end ? int_flags : n5668;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:93:25 */
  assign n5678 = rx_end ? have_flags : n5669;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:144:25 */
  assign n5680 = rx_end ? 2'b10 : n5671;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:92:21 */
  assign n5682 = state == 2'b01;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:151:64 */
  assign n5683 = ~rx_error;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:151:51 */
  assign n5684 = n5683 & is_valid_pkt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:151:29 */
  assign n5687 = n5684 ? 2'b11 : 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:150:25 */
  assign n5688 = rx_end ? n5687 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:148:21 */
  assign n5690 = state == 2'b10;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:163:25 */
  assign n5691 = have_flags ? int_flags : n5772;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:163:25 */
  assign n5693 = have_flags ? 1'b1 : n5773;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:158:21 */
  assign n5695 = state == 2'b11;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  assign n5696 = {n5695, n5690, n5682, n5458};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n5696)
      4'b1000: n5699 = 1'b1;
      4'b0100: n5699 = n5768;
      4'b0010: n5699 = n5768;
      4'b0001: n5699 = n5456;
      default: n5699 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n5696)
      4'b1000: n5701 = int_adc_sel;
      4'b0100: n5701 = n5769;
      4'b0010: n5701 = n5769;
      4'b0001: n5701 = n5769;
      default: n5701 = 2'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n5696)
      4'b1000: n5703 = int_ch_sel;
      4'b0100: n5703 = n5770;
      4'b0010: n5703 = n5770;
      4'b0001: n5703 = n5770;
      default: n5703 = 2'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n5696)
      4'b1000: n5705 = int_gain;
      4'b0100: n5705 = n5771;
      4'b0010: n5705 = n5771;
      4'b0001: n5705 = n5771;
      default: n5705 = 8'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n5696)
      4'b1000: n5707 = n5691;
      4'b0100: n5707 = n5772;
      4'b0010: n5707 = n5772;
      4'b0001: n5707 = n5772;
      default: n5707 = 8'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n5696)
      4'b1000: n5710 = n5693;
      4'b0100: n5710 = n5773;
      4'b0010: n5710 = n5773;
      4'b0001: n5710 = 1'b0;
      default: n5710 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n5696)
      4'b1000: n5713 = 2'b00;
      4'b0100: n5713 = n5688;
      4'b0010: n5713 = n5680;
      4'b0001: n5713 = n5447;
      default: n5713 = 2'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n5696)
      4'b1000: n5715 = byte_cnt;
      4'b0100: n5715 = byte_cnt;
      4'b0010: n5715 = n5672;
      4'b0001: n5715 = n5450;
      default: n5715 = 7'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n5696)
      4'b1000: n5717 = is_valid_pkt;
      4'b0100: n5717 = is_valid_pkt;
      4'b0010: n5717 = n5673;
      4'b0001: n5717 = n5453;
      default: n5717 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n5696)
      4'b1000: n5719 = int_adc_sel;
      4'b0100: n5719 = int_adc_sel;
      4'b0010: n5719 = n5674;
      4'b0001: n5719 = int_adc_sel;
      default: n5719 = 2'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n5696)
      4'b1000: n5721 = int_ch_sel;
      4'b0100: n5721 = int_ch_sel;
      4'b0010: n5721 = n5675;
      4'b0001: n5721 = int_ch_sel;
      default: n5721 = 2'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n5696)
      4'b1000: n5723 = int_gain;
      4'b0100: n5723 = int_gain;
      4'b0010: n5723 = n5676;
      4'b0001: n5723 = int_gain;
      default: n5723 = 8'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n5696)
      4'b1000: n5725 = int_flags;
      4'b0100: n5725 = int_flags;
      4'b0010: n5725 = n5677;
      4'b0001: n5725 = int_flags;
      default: n5725 = 8'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n5696)
      4'b1000: n5728 = 1'b0;
      4'b0100: n5728 = have_flags;
      4'b0010: n5728 = n5678;
      4'b0001: n5728 = have_flags;
      default: n5728 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n5730 = rst ? 1'b0 : n5699;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n5732 = rst ? 2'b00 : n5701;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n5734 = rst ? 2'b00 : n5703;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n5736 = rst ? 8'b10100000 : n5705;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n5738 = rst ? 8'b00000000 : n5707;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n5740 = rst ? 1'b0 : n5710;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n5742 = rst ? 2'b00 : n5713;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n5744 = rst ? 7'b0000000 : n5715;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n5746 = rst ? 1'b0 : n5717;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n5747 = rst ? int_adc_sel : n5719;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n5748 = rst ? int_ch_sel : n5721;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n5749 = rst ? int_gain : n5723;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n5750 = rst ? int_flags : n5725;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n5752 = rst ? 1'b0 : n5728;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n5768 <= n5730;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n5769 <= n5732;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n5770 <= n5734;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n5771 <= n5736;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n5772 <= n5738;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n5773 <= n5740;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n5774 <= n5742;
  initial
    n5774 = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n5775 <= n5744;
  initial
    n5775 = 7'b0000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n5776 <= n5746;
  initial
    n5776 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n5777 <= n5747;
  initial
    n5777 = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n5778 <= n5748;
  initial
    n5778 = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n5779 <= n5749;
  initial
    n5779 = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n5780 <= n5750;
  initial
    n5780 = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n5781 <= n5752;
  initial
    n5781 = 1'b0;
endmodule
