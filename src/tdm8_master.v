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
  wire [31:0] n990;
  wire n992;
  wire [31:0] n993;
  wire [31:0] n995;
  wire [7:0] n996;
  wire [7:0] n998;
  wire [31:0] n999;
  wire n1001;
  wire [31:0] n1002;
  wire n1004;
  wire n1006;
  wire n1008;
  reg n1016;
  reg [7:0] n1017;
  assign bclk_out = clk_in; //(module output)
  assign lrclk_out = n1016; //(module output)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:89:12 */
  always @*
    bit_cnt = n1017; // (isignal)
  initial
    bit_cnt = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:152:24 */
  assign n990 = {24'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:152:24 */
  assign n992 = n990 == 32'b00000000000000000000000011111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:155:36 */
  assign n993 = {24'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:155:36 */
  assign n995 = n993 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:155:28 */
  assign n996 = n995[7:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:152:13 */
  assign n998 = n992 ? 8'b00000000 : n996;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:161:24 */
  assign n999 = {24'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:161:24 */
  assign n1001 = n999 == 32'b00000000000000000000000011111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:167:28 */
  assign n1002 = {24'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:167:28 */
  assign n1004 = n1002 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:167:17 */
  assign n1006 = n1004 ? 1'b0 : n1016;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:161:13 */
  assign n1008 = n1001 ? 1'b1 : n1006;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:150:9 */
  always @(negedge clk_in or posedge rst)
    if (rst)
      n1016 <= 1'b0;
    else
      n1016 <= n1008;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:150:9 */
  always @(negedge clk_in or posedge rst)
    if (rst)
      n1017 <= 8'b00000000;
    else
      n1017 <= n998;
endmodule
