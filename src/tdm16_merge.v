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
  wire n960;
  wire n961;
  wire [383:0] n962;
  wire n966;
  wire [383:0] n981;
  reg [383:0] n982;
  reg n983;
  reg n984;
  reg n985;
  assign tdm16_out = n982; //(module output)
  assign tdm16_valid = n983; //(module output)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm16_merge.vhd:41:12 */
  always @*
    lrclk_d1 = n984; // (isignal)
  initial
    lrclk_d1 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm16_merge.vhd:42:12 */
  always @*
    lrclk_d2 = n985; // (isignal)
  initial
    lrclk_d2 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm16_merge.vhd:60:44 */
  assign n960 = ~lrclk_d2;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm16_merge.vhd:60:31 */
  assign n961 = n960 & lrclk_d1;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm16_merge.vhd:65:42 */
  assign n962 = {ch_data_a, ch_data_b};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm16_merge.vhd:60:13 */
  assign n966 = n961 ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm16_merge.vhd:51:9 */
  assign n981 = n961 ? n962 : n982;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm16_merge.vhd:51:9 */
  always @(posedge clk or posedge rst)
    if (rst)
      n982 <= 384'b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    else
      n982 <= n981;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm16_merge.vhd:51:9 */
  always @(posedge clk or posedge rst)
    if (rst)
      n983 <= 1'b0;
    else
      n983 <= n966;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm16_merge.vhd:51:9 */
  always @(posedge clk or posedge rst)
    if (rst)
      n984 <= 1'b0;
    else
      n984 <= lrclk_pulse;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm16_merge.vhd:51:9 */
  always @(posedge clk or posedge rst)
    if (rst)
      n985 <= 1'b0;
    else
      n985 <= lrclk_d1;
endmodule
