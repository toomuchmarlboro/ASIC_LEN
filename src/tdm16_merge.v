// DO NOT EDIT. Regenerate with synth/convert_vhdl.sh; see notes/conversion.md.
// Generated from legacy/rtl/tdm16_merge.vhd,
// by `ghdl --synth --std=08 --latches --out=verilog top_system`, which converts
// the whole hierarchy in one pass so the top's generic values are applied.
// Source: UATR_TDM commit c1fc108c68fad7cef11b884a3e889c5dd4281cc6, vendored in legacy/rtl.
// GHDL 6.0.0 (mcode). Module names are the VHDL entity names; GHDL's
// architecture/generic suffixes are stripped.

module tdm16_merge
  (input  clk,
   input  rst,
   input  lrclk_pulse,
   input  [191:0] ch_data_a,
   input  [191:0] ch_data_b,
   output [383:0] tdm16_out,
   output tdm16_valid);
  reg lrclk_d1;
  reg lrclk_d2;
  wire n1073;
  wire n1074;
  wire [383:0] n1075;
  wire n1079;
  wire [383:0] n1094;
  reg [383:0] n1095;
  reg n1096;
  reg n1097;
  reg n1098;
  assign tdm16_out = n1095; //(module output)
  assign tdm16_valid = n1096; //(module output)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm16_merge.vhd:41:12 */
  always @*
    lrclk_d1 = n1097; // (isignal)
  initial
    lrclk_d1 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm16_merge.vhd:42:12 */
  always @*
    lrclk_d2 = n1098; // (isignal)
  initial
    lrclk_d2 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm16_merge.vhd:60:44 */
  assign n1073 = ~lrclk_d2;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm16_merge.vhd:60:31 */
  assign n1074 = n1073 & lrclk_d1;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm16_merge.vhd:65:42 */
  assign n1075 = {ch_data_a, ch_data_b};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm16_merge.vhd:60:13 */
  assign n1079 = n1074 ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm16_merge.vhd:51:9 */
  assign n1094 = n1074 ? n1075 : n1095;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm16_merge.vhd:51:9 */
  always @(posedge clk or posedge rst)
    if (rst)
      n1095 <= 384'b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    else
      n1095 <= n1094;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm16_merge.vhd:51:9 */
  always @(posedge clk or posedge rst)
    if (rst)
      n1096 <= 1'b0;
    else
      n1096 <= n1079;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm16_merge.vhd:51:9 */
  always @(posedge clk or posedge rst)
    if (rst)
      n1097 <= 1'b0;
    else
      n1097 <= lrclk_pulse;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm16_merge.vhd:51:9 */
  always @(posedge clk or posedge rst)
    if (rst)
      n1098 <= 1'b0;
    else
      n1098 <= lrclk_d1;
endmodule
