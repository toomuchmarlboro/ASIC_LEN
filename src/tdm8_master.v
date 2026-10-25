// DO NOT EDIT. Regenerate with synth/convert_vhdl.sh; see notes/conversion.md.
// Generated from legacy/rtl/tdm8_master.vhd,
// by `ghdl --synth --std=08 --latches --out=verilog top_system`, which converts
// the whole hierarchy in one pass so the top's generic values are applied.
// Source: UATR_TDM commit c1fc108c68fad7cef11b884a3e889c5dd4281cc6, vendored in legacy/rtl.
// GHDL 6.0.0 (mcode). Module names are the VHDL entity names; GHDL's
// architecture/generic suffixes are stripped.

module tdm8_master
  (input  rst,
   input  clk_in,
   output bclk_out,
   output lrclk_out);
  reg [7:0] bit_cnt;
  wire [31:0] n877;
  wire n879;
  wire [31:0] n880;
  wire [31:0] n882;
  wire [7:0] n883;
  wire [7:0] n885;
  wire [31:0] n886;
  wire n888;
  wire [31:0] n889;
  wire n891;
  wire n893;
  wire n895;
  reg n903;
  reg [7:0] n904;
  assign bclk_out = clk_in; //(module output)
  assign lrclk_out = n903; //(module output)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:89:12 */
  always @*
    bit_cnt = n904; // (isignal)
  initial
    bit_cnt = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:152:24 */
  assign n877 = {24'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:152:24 */
  assign n879 = n877 == 32'b00000000000000000000000011111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:155:36 */
  assign n880 = {24'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:155:36 */
  assign n882 = n880 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:155:28 */
  assign n883 = n882[7:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:152:13 */
  assign n885 = n879 ? 8'b00000000 : n883;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:161:24 */
  assign n886 = {24'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:161:24 */
  assign n888 = n886 == 32'b00000000000000000000000011111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:167:28 */
  assign n889 = {24'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:167:28 */
  assign n891 = n889 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:167:17 */
  assign n893 = n891 ? 1'b0 : n903;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:161:13 */
  assign n895 = n888 ? 1'b1 : n893;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:150:9 */
  always @(negedge clk_in or posedge rst)
    if (rst)
      n903 <= 1'b0;
    else
      n903 <= n895;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:150:9 */
  always @(negedge clk_in or posedge rst)
    if (rst)
      n904 <= 8'b00000000;
    else
      n904 <= n885;
endmodule
