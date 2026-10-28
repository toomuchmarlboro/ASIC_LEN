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
  wire [7:0] n5588;
  wire n5589;
  wire n5591;
  wire n5592;
  wire n5595;
  wire [1:0] n5597;
  wire [6:0] n5600;
  wire n5603;
  wire n5606;
  wire n5608;
  wire [31:0] n5609;
  wire n5611;
  wire [7:0] n5612;
  wire n5613;
  wire n5614;
  wire n5616;
  wire n5617;
  wire [31:0] n5618;
  wire n5620;
  wire [7:0] n5621;
  wire n5622;
  wire n5623;
  wire n5625;
  wire n5626;
  wire [31:0] n5627;
  wire n5629;
  wire [7:0] n5630;
  wire n5631;
  wire n5632;
  wire n5634;
  wire n5635;
  wire [31:0] n5636;
  wire n5638;
  wire [7:0] n5639;
  wire n5640;
  wire n5641;
  wire n5643;
  wire n5644;
  wire [31:0] n5645;
  wire n5647;
  wire [7:0] n5648;
  wire n5649;
  wire n5650;
  wire n5652;
  wire n5653;
  wire [31:0] n5654;
  wire n5656;
  wire n5658;
  wire n5659;
  wire [31:0] n5660;
  wire n5662;
  wire n5664;
  wire n5665;
  wire [31:0] n5666;
  wire n5668;
  wire n5670;
  wire n5671;
  wire [31:0] n5672;
  wire n5674;
  wire [7:0] n5675;
  wire n5676;
  wire n5677;
  wire [31:0] n5678;
  wire n5680;
  wire [7:0] n5681;
  wire n5682;
  wire n5683;
  wire [31:0] n5684;
  wire n5686;
  wire [7:0] n5687;
  wire n5688;
  wire n5689;
  wire [31:0] n5690;
  wire n5692;
  wire [7:0] n5693;
  wire n5694;
  wire n5695;
  wire [31:0] n5696;
  wire n5698;
  wire [1:0] n5699;
  wire [1:0] n5700;
  wire [31:0] n5701;
  wire n5703;
  wire [31:0] n5704;
  wire n5706;
  wire [7:0] n5707;
  wire n5709;
  wire [7:0] n5710;
  wire [7:0] n5711;
  wire n5712;
  wire [1:0] n5713;
  wire [1:0] n5714;
  wire [7:0] n5715;
  wire [7:0] n5716;
  wire n5717;
  wire n5719;
  wire [1:0] n5720;
  wire [1:0] n5721;
  wire [7:0] n5722;
  wire [7:0] n5723;
  wire n5724;
  wire n5726;
  wire [1:0] n5727;
  wire [1:0] n5728;
  wire [7:0] n5729;
  wire [7:0] n5730;
  wire n5731;
  wire n5733;
  wire [1:0] n5734;
  wire [1:0] n5735;
  wire [7:0] n5736;
  wire [7:0] n5737;
  wire n5738;
  wire n5740;
  wire [1:0] n5741;
  wire [1:0] n5742;
  wire [7:0] n5743;
  wire [7:0] n5744;
  wire n5745;
  wire n5747;
  wire [1:0] n5748;
  wire [1:0] n5749;
  wire [7:0] n5750;
  wire [7:0] n5751;
  wire n5752;
  wire n5754;
  wire [1:0] n5755;
  wire [1:0] n5756;
  wire [7:0] n5757;
  wire [7:0] n5758;
  wire n5759;
  wire n5761;
  wire [1:0] n5762;
  wire [1:0] n5763;
  wire [7:0] n5764;
  wire [7:0] n5765;
  wire n5766;
  wire n5768;
  wire [1:0] n5769;
  wire [1:0] n5770;
  wire [7:0] n5771;
  wire [7:0] n5772;
  wire n5773;
  wire n5775;
  wire [1:0] n5776;
  wire [1:0] n5777;
  wire [7:0] n5778;
  wire [7:0] n5779;
  wire n5780;
  wire n5782;
  wire [1:0] n5783;
  wire [1:0] n5784;
  wire [7:0] n5785;
  wire [7:0] n5786;
  wire n5787;
  wire n5789;
  wire [1:0] n5790;
  wire [1:0] n5791;
  wire [7:0] n5792;
  wire [7:0] n5793;
  wire n5794;
  wire n5796;
  wire [1:0] n5797;
  wire [1:0] n5798;
  wire [7:0] n5799;
  wire [7:0] n5800;
  wire n5801;
  wire [31:0] n5802;
  wire n5804;
  wire [31:0] n5805;
  wire [31:0] n5807;
  wire [6:0] n5808;
  wire [1:0] n5810;
  wire [6:0] n5811;
  wire n5812;
  wire [6:0] n5813;
  wire n5814;
  wire [1:0] n5815;
  wire [1:0] n5816;
  wire [7:0] n5817;
  wire [7:0] n5818;
  wire n5819;
  wire [1:0] n5821;
  wire [6:0] n5822;
  wire n5823;
  wire [1:0] n5824;
  wire [1:0] n5825;
  wire [7:0] n5826;
  wire [7:0] n5827;
  wire n5828;
  wire [1:0] n5830;
  wire n5832;
  wire n5833;
  wire n5834;
  wire [1:0] n5837;
  wire [1:0] n5838;
  wire n5840;
  wire [7:0] n5841;
  wire n5843;
  wire n5845;
  wire [3:0] n5846;
  reg n5849;
  reg [1:0] n5851;
  reg [1:0] n5853;
  reg [7:0] n5855;
  reg [7:0] n5857;
  reg n5860;
  reg [1:0] n5863;
  reg [6:0] n5865;
  reg n5867;
  reg [1:0] n5869;
  reg [1:0] n5871;
  reg [7:0] n5873;
  reg [7:0] n5875;
  reg n5878;
  wire n5880;
  wire [1:0] n5882;
  wire [1:0] n5884;
  wire [7:0] n5886;
  wire [7:0] n5888;
  wire n5890;
  wire [1:0] n5892;
  wire [6:0] n5894;
  wire n5896;
  wire [1:0] n5897;
  wire [1:0] n5898;
  wire [7:0] n5899;
  wire [7:0] n5900;
  wire n5902;
  reg n5918;
  reg [1:0] n5919;
  reg [1:0] n5920;
  reg [7:0] n5921;
  reg [7:0] n5922;
  reg n5923;
  reg [1:0] n5924;
  reg [6:0] n5925;
  reg n5926;
  reg [1:0] n5927;
  reg [1:0] n5928;
  reg [7:0] n5929;
  reg [7:0] n5930;
  reg n5931;
  assign udp_req = n5918; //(module output)
  assign udp_adc_sel = n5919; //(module output)
  assign udp_ch_sel = n5920; //(module output)
  assign udp_gain = n5921; //(module output)
  assign udp_flags = n5922; //(module output)
  assign udp_flags_wr = n5923; //(module output)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:41:12 */
  always @*
    state = n5924; // (isignal)
  initial
    state = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:43:12 */
  always @*
    byte_cnt = n5925; // (isignal)
  initial
    byte_cnt = 7'b0000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:44:12 */
  always @*
    is_valid_pkt = n5926; // (isignal)
  initial
    is_valid_pkt = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:47:12 */
  always @*
    int_adc_sel = n5927; // (isignal)
  initial
    int_adc_sel = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:48:12 */
  always @*
    int_ch_sel = n5928; // (isignal)
  initial
    int_ch_sel = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:49:12 */
  always @*
    int_gain = n5929; // (isignal)
  initial
    int_gain = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:50:12 */
  always @*
    int_flags = n5930; // (isignal)
  initial
    int_flags = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:51:12 */
  always @*
    have_flags = n5931; // (isignal)
  initial
    have_flags = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:80:51 */
  assign n5588 = fpga_mac[47:40]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:80:40 */
  assign n5589 = rx_data != n5588;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:80:78 */
  assign n5591 = rx_data != 8'b11111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:80:66 */
  assign n5592 = n5591 & n5589;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:80:29 */
  assign n5595 = n5592 ? 1'b0 : 1'b1;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:76:25 */
  assign n5597 = rx_valid ? 2'b01 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:76:25 */
  assign n5600 = rx_valid ? 7'b0000001 : 7'b0000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:76:25 */
  assign n5603 = rx_valid ? n5595 : 1'b1;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:88:25 */
  assign n5606 = udp_ack ? 1'b0 : n5918;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:72:21 */
  assign n5608 = state == 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:41 */
  assign n5609 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:41 */
  assign n5611 = n5609 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:68 */
  assign n5612 = fpga_mac[39:32]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:57 */
  assign n5613 = rx_data != n5612;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:45 */
  assign n5614 = n5613 & n5611;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:95 */
  assign n5616 = rx_data != 8'b11111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:83 */
  assign n5617 = n5616 & n5614;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:44 */
  assign n5618 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:44 */
  assign n5620 = n5618 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:71 */
  assign n5621 = fpga_mac[31:24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:60 */
  assign n5622 = rx_data != n5621;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:48 */
  assign n5623 = n5622 & n5620;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:98 */
  assign n5625 = rx_data != 8'b11111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:86 */
  assign n5626 = n5625 & n5623;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:44 */
  assign n5627 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:44 */
  assign n5629 = n5627 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:71 */
  assign n5630 = fpga_mac[23:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:60 */
  assign n5631 = rx_data != n5630;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:48 */
  assign n5632 = n5631 & n5629;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:98 */
  assign n5634 = rx_data != 8'b11111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:86 */
  assign n5635 = n5634 & n5632;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:44 */
  assign n5636 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:44 */
  assign n5638 = n5636 == 32'b00000000000000000000000000000100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:71 */
  assign n5639 = fpga_mac[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:60 */
  assign n5640 = rx_data != n5639;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:48 */
  assign n5641 = n5640 & n5638;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:98 */
  assign n5643 = rx_data != 8'b11111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:86 */
  assign n5644 = n5643 & n5641;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:44 */
  assign n5645 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:44 */
  assign n5647 = n5645 == 32'b00000000000000000000000000000101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:71 */
  assign n5648 = fpga_mac[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:60 */
  assign n5649 = rx_data != n5648;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:48 */
  assign n5650 = n5649 & n5647;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:98 */
  assign n5652 = rx_data != 8'b11111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:86 */
  assign n5653 = n5652 & n5650;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:105:44 */
  assign n5654 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:105:44 */
  assign n5656 = n5654 == 32'b00000000000000000000000000001100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:105:61 */
  assign n5658 = rx_data != 8'b00001000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:105:49 */
  assign n5659 = n5658 & n5656;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:106:44 */
  assign n5660 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:106:44 */
  assign n5662 = n5660 == 32'b00000000000000000000000000001101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:106:61 */
  assign n5664 = rx_data != 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:106:49 */
  assign n5665 = n5664 & n5662;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:109:44 */
  assign n5666 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:109:44 */
  assign n5668 = n5666 == 32'b00000000000000000000000000010111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:109:61 */
  assign n5670 = rx_data != 8'b00010001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:109:49 */
  assign n5671 = n5670 & n5668;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:44 */
  assign n5672 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:44 */
  assign n5674 = n5672 == 32'b00000000000000000000000000011110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:71 */
  assign n5675 = fpga_ip[31:24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:61 */
  assign n5676 = rx_data != n5675;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:49 */
  assign n5677 = n5676 & n5674;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:44 */
  assign n5678 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:44 */
  assign n5680 = n5678 == 32'b00000000000000000000000000011111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:71 */
  assign n5681 = fpga_ip[23:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:61 */
  assign n5682 = rx_data != n5681;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:49 */
  assign n5683 = n5682 & n5680;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:44 */
  assign n5684 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:44 */
  assign n5686 = n5684 == 32'b00000000000000000000000000100000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:71 */
  assign n5687 = fpga_ip[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:61 */
  assign n5688 = rx_data != n5687;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:49 */
  assign n5689 = n5688 & n5686;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:44 */
  assign n5690 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:44 */
  assign n5692 = n5690 == 32'b00000000000000000000000000100001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:71 */
  assign n5693 = fpga_ip[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:61 */
  assign n5694 = rx_data != n5693;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:49 */
  assign n5695 = n5694 & n5692;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:119:44 */
  assign n5696 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:119:44 */
  assign n5698 = n5696 == 32'b00000000000000000000000000101010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:120:55 */
  assign n5699 = rx_data[3:2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:121:55 */
  assign n5700 = rx_data[1:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:123:44 */
  assign n5701 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:123:44 */
  assign n5703 = n5701 == 32'b00000000000000000000000000101011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:126:44 */
  assign n5704 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:126:44 */
  assign n5706 = n5704 == 32'b00000000000000000000000000101100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:126:29 */
  assign n5707 = n5706 ? rx_data : int_flags;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:126:29 */
  assign n5709 = n5706 ? 1'b1 : have_flags;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:123:29 */
  assign n5710 = n5703 ? rx_data : int_gain;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:123:29 */
  assign n5711 = n5703 ? int_flags : n5707;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:123:29 */
  assign n5712 = n5703 ? have_flags : n5709;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:119:29 */
  assign n5713 = n5698 ? n5699 : int_adc_sel;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:119:29 */
  assign n5714 = n5698 ? n5700 : int_ch_sel;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:119:29 */
  assign n5715 = n5698 ? int_gain : n5710;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:119:29 */
  assign n5716 = n5698 ? int_flags : n5711;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:119:29 */
  assign n5717 = n5698 ? have_flags : n5712;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:29 */
  assign n5719 = n5695 ? 1'b0 : is_valid_pkt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:29 */
  assign n5720 = n5695 ? int_adc_sel : n5713;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:29 */
  assign n5721 = n5695 ? int_ch_sel : n5714;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:29 */
  assign n5722 = n5695 ? int_gain : n5715;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:29 */
  assign n5723 = n5695 ? int_flags : n5716;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:29 */
  assign n5724 = n5695 ? have_flags : n5717;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:29 */
  assign n5726 = n5689 ? 1'b0 : n5719;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:29 */
  assign n5727 = n5689 ? int_adc_sel : n5720;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:29 */
  assign n5728 = n5689 ? int_ch_sel : n5721;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:29 */
  assign n5729 = n5689 ? int_gain : n5722;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:29 */
  assign n5730 = n5689 ? int_flags : n5723;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:29 */
  assign n5731 = n5689 ? have_flags : n5724;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:29 */
  assign n5733 = n5683 ? 1'b0 : n5726;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:29 */
  assign n5734 = n5683 ? int_adc_sel : n5727;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:29 */
  assign n5735 = n5683 ? int_ch_sel : n5728;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:29 */
  assign n5736 = n5683 ? int_gain : n5729;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:29 */
  assign n5737 = n5683 ? int_flags : n5730;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:29 */
  assign n5738 = n5683 ? have_flags : n5731;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:29 */
  assign n5740 = n5677 ? 1'b0 : n5733;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:29 */
  assign n5741 = n5677 ? int_adc_sel : n5734;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:29 */
  assign n5742 = n5677 ? int_ch_sel : n5735;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:29 */
  assign n5743 = n5677 ? int_gain : n5736;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:29 */
  assign n5744 = n5677 ? int_flags : n5737;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:29 */
  assign n5745 = n5677 ? have_flags : n5738;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:109:29 */
  assign n5747 = n5671 ? 1'b0 : n5740;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:109:29 */
  assign n5748 = n5671 ? int_adc_sel : n5741;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:109:29 */
  assign n5749 = n5671 ? int_ch_sel : n5742;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:109:29 */
  assign n5750 = n5671 ? int_gain : n5743;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:109:29 */
  assign n5751 = n5671 ? int_flags : n5744;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:109:29 */
  assign n5752 = n5671 ? have_flags : n5745;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:106:29 */
  assign n5754 = n5665 ? 1'b0 : n5747;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:106:29 */
  assign n5755 = n5665 ? int_adc_sel : n5748;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:106:29 */
  assign n5756 = n5665 ? int_ch_sel : n5749;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:106:29 */
  assign n5757 = n5665 ? int_gain : n5750;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:106:29 */
  assign n5758 = n5665 ? int_flags : n5751;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:106:29 */
  assign n5759 = n5665 ? have_flags : n5752;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:105:29 */
  assign n5761 = n5659 ? 1'b0 : n5754;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:105:29 */
  assign n5762 = n5659 ? int_adc_sel : n5755;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:105:29 */
  assign n5763 = n5659 ? int_ch_sel : n5756;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:105:29 */
  assign n5764 = n5659 ? int_gain : n5757;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:105:29 */
  assign n5765 = n5659 ? int_flags : n5758;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:105:29 */
  assign n5766 = n5659 ? have_flags : n5759;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:29 */
  assign n5768 = n5653 ? 1'b0 : n5761;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:29 */
  assign n5769 = n5653 ? int_adc_sel : n5762;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:29 */
  assign n5770 = n5653 ? int_ch_sel : n5763;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:29 */
  assign n5771 = n5653 ? int_gain : n5764;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:29 */
  assign n5772 = n5653 ? int_flags : n5765;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:29 */
  assign n5773 = n5653 ? have_flags : n5766;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:29 */
  assign n5775 = n5644 ? 1'b0 : n5768;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:29 */
  assign n5776 = n5644 ? int_adc_sel : n5769;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:29 */
  assign n5777 = n5644 ? int_ch_sel : n5770;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:29 */
  assign n5778 = n5644 ? int_gain : n5771;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:29 */
  assign n5779 = n5644 ? int_flags : n5772;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:29 */
  assign n5780 = n5644 ? have_flags : n5773;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:29 */
  assign n5782 = n5635 ? 1'b0 : n5775;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:29 */
  assign n5783 = n5635 ? int_adc_sel : n5776;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:29 */
  assign n5784 = n5635 ? int_ch_sel : n5777;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:29 */
  assign n5785 = n5635 ? int_gain : n5778;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:29 */
  assign n5786 = n5635 ? int_flags : n5779;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:29 */
  assign n5787 = n5635 ? have_flags : n5780;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:29 */
  assign n5789 = n5626 ? 1'b0 : n5782;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:29 */
  assign n5790 = n5626 ? int_adc_sel : n5783;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:29 */
  assign n5791 = n5626 ? int_ch_sel : n5784;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:29 */
  assign n5792 = n5626 ? int_gain : n5785;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:29 */
  assign n5793 = n5626 ? int_flags : n5786;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:29 */
  assign n5794 = n5626 ? have_flags : n5787;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:29 */
  assign n5796 = n5617 ? 1'b0 : n5789;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:29 */
  assign n5797 = n5617 ? int_adc_sel : n5790;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:29 */
  assign n5798 = n5617 ? int_ch_sel : n5791;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:29 */
  assign n5799 = n5617 ? int_gain : n5792;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:29 */
  assign n5800 = n5617 ? int_flags : n5793;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:29 */
  assign n5801 = n5617 ? have_flags : n5794;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:136:41 */
  assign n5802 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:136:41 */
  assign n5804 = n5802 == 32'b00000000000000000000000000101100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:139:54 */
  assign n5805 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:139:54 */
  assign n5807 = n5805 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:139:45 */
  assign n5808 = n5807[6:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:95:25 */
  assign n5810 = n5812 ? 2'b10 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:136:29 */
  assign n5811 = n5804 ? byte_cnt : n5808;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:95:25 */
  assign n5812 = n5804 & rx_valid;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:95:25 */
  assign n5813 = rx_valid ? n5811 : byte_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:95:25 */
  assign n5814 = rx_valid ? n5796 : is_valid_pkt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:95:25 */
  assign n5815 = rx_valid ? n5797 : int_adc_sel;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:95:25 */
  assign n5816 = rx_valid ? n5798 : int_ch_sel;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:95:25 */
  assign n5817 = rx_valid ? n5799 : int_gain;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:95:25 */
  assign n5818 = rx_valid ? n5800 : int_flags;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:95:25 */
  assign n5819 = rx_valid ? n5801 : have_flags;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:93:25 */
  assign n5821 = rx_end ? 2'b00 : n5810;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:93:25 */
  assign n5822 = rx_end ? byte_cnt : n5813;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:93:25 */
  assign n5823 = rx_end ? is_valid_pkt : n5814;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:93:25 */
  assign n5824 = rx_end ? int_adc_sel : n5815;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:93:25 */
  assign n5825 = rx_end ? int_ch_sel : n5816;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:93:25 */
  assign n5826 = rx_end ? int_gain : n5817;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:93:25 */
  assign n5827 = rx_end ? int_flags : n5818;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:93:25 */
  assign n5828 = rx_end ? have_flags : n5819;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:144:25 */
  assign n5830 = rx_end ? 2'b10 : n5821;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:92:21 */
  assign n5832 = state == 2'b01;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:151:64 */
  assign n5833 = ~rx_error;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:151:51 */
  assign n5834 = n5833 & is_valid_pkt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:151:29 */
  assign n5837 = n5834 ? 2'b11 : 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:150:25 */
  assign n5838 = rx_end ? n5837 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:148:21 */
  assign n5840 = state == 2'b10;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:163:25 */
  assign n5841 = have_flags ? int_flags : n5922;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:163:25 */
  assign n5843 = have_flags ? 1'b1 : n5923;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:158:21 */
  assign n5845 = state == 2'b11;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  assign n5846 = {n5845, n5840, n5832, n5608};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n5846)
      4'b1000: n5849 = 1'b1;
      4'b0100: n5849 = n5918;
      4'b0010: n5849 = n5918;
      4'b0001: n5849 = n5606;
      default: n5849 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n5846)
      4'b1000: n5851 = int_adc_sel;
      4'b0100: n5851 = n5919;
      4'b0010: n5851 = n5919;
      4'b0001: n5851 = n5919;
      default: n5851 = 2'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n5846)
      4'b1000: n5853 = int_ch_sel;
      4'b0100: n5853 = n5920;
      4'b0010: n5853 = n5920;
      4'b0001: n5853 = n5920;
      default: n5853 = 2'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n5846)
      4'b1000: n5855 = int_gain;
      4'b0100: n5855 = n5921;
      4'b0010: n5855 = n5921;
      4'b0001: n5855 = n5921;
      default: n5855 = 8'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n5846)
      4'b1000: n5857 = n5841;
      4'b0100: n5857 = n5922;
      4'b0010: n5857 = n5922;
      4'b0001: n5857 = n5922;
      default: n5857 = 8'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n5846)
      4'b1000: n5860 = n5843;
      4'b0100: n5860 = n5923;
      4'b0010: n5860 = n5923;
      4'b0001: n5860 = 1'b0;
      default: n5860 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n5846)
      4'b1000: n5863 = 2'b00;
      4'b0100: n5863 = n5838;
      4'b0010: n5863 = n5830;
      4'b0001: n5863 = n5597;
      default: n5863 = 2'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n5846)
      4'b1000: n5865 = byte_cnt;
      4'b0100: n5865 = byte_cnt;
      4'b0010: n5865 = n5822;
      4'b0001: n5865 = n5600;
      default: n5865 = 7'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n5846)
      4'b1000: n5867 = is_valid_pkt;
      4'b0100: n5867 = is_valid_pkt;
      4'b0010: n5867 = n5823;
      4'b0001: n5867 = n5603;
      default: n5867 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n5846)
      4'b1000: n5869 = int_adc_sel;
      4'b0100: n5869 = int_adc_sel;
      4'b0010: n5869 = n5824;
      4'b0001: n5869 = int_adc_sel;
      default: n5869 = 2'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n5846)
      4'b1000: n5871 = int_ch_sel;
      4'b0100: n5871 = int_ch_sel;
      4'b0010: n5871 = n5825;
      4'b0001: n5871 = int_ch_sel;
      default: n5871 = 2'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n5846)
      4'b1000: n5873 = int_gain;
      4'b0100: n5873 = int_gain;
      4'b0010: n5873 = n5826;
      4'b0001: n5873 = int_gain;
      default: n5873 = 8'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n5846)
      4'b1000: n5875 = int_flags;
      4'b0100: n5875 = int_flags;
      4'b0010: n5875 = n5827;
      4'b0001: n5875 = int_flags;
      default: n5875 = 8'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n5846)
      4'b1000: n5878 = 1'b0;
      4'b0100: n5878 = have_flags;
      4'b0010: n5878 = n5828;
      4'b0001: n5878 = have_flags;
      default: n5878 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n5880 = rst ? 1'b0 : n5849;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n5882 = rst ? 2'b00 : n5851;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n5884 = rst ? 2'b00 : n5853;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n5886 = rst ? 8'b10100000 : n5855;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n5888 = rst ? 8'b00000000 : n5857;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n5890 = rst ? 1'b0 : n5860;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n5892 = rst ? 2'b00 : n5863;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n5894 = rst ? 7'b0000000 : n5865;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n5896 = rst ? 1'b0 : n5867;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n5897 = rst ? int_adc_sel : n5869;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n5898 = rst ? int_ch_sel : n5871;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n5899 = rst ? int_gain : n5873;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n5900 = rst ? int_flags : n5875;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n5902 = rst ? 1'b0 : n5878;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n5918 <= n5880;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n5919 <= n5882;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n5920 <= n5884;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n5921 <= n5886;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n5922 <= n5888;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n5923 <= n5890;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n5924 <= n5892;
  initial
    n5924 = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n5925 <= n5894;
  initial
    n5925 = 7'b0000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n5926 <= n5896;
  initial
    n5926 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n5927 <= n5897;
  initial
    n5927 = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n5928 <= n5898;
  initial
    n5928 = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n5929 <= n5899;
  initial
    n5929 = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n5930 <= n5900;
  initial
    n5930 = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n5931 <= n5902;
  initial
    n5931 = 1'b0;
endmodule
