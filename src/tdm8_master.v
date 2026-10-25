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
  wire [31:0] n865;
  wire n867;
  wire [31:0] n868;
  wire [31:0] n870;
  wire [7:0] n871;
  wire [7:0] n873;
  wire [31:0] n874;
  wire n876;
  wire [31:0] n877;
  wire n879;
  wire n881;
  wire n883;
  reg n891;
  reg [7:0] n892;
  assign bclk_out = clk_in; //(module output)
  assign lrclk_out = n891; //(module output)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:89:12 */
  always @*
    bit_cnt = n892; // (isignal)
  initial
    bit_cnt = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:152:24 */
  assign n865 = {24'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:152:24 */
  assign n867 = n865 == 32'b00000000000000000000000011111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:155:36 */
  assign n868 = {24'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:155:36 */
  assign n870 = n868 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:155:28 */
  assign n871 = n870[7:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:152:13 */
  assign n873 = n867 ? 8'b00000000 : n871;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:161:24 */
  assign n874 = {24'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:161:24 */
  assign n876 = n874 == 32'b00000000000000000000000011111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:167:28 */
  assign n877 = {24'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:167:28 */
  assign n879 = n877 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:167:17 */
  assign n881 = n879 ? 1'b0 : n891;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:161:13 */
  assign n883 = n876 ? 1'b1 : n881;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:150:9 */
  always @(negedge clk_in or posedge rst)
    if (rst)
      n891 <= 1'b0;
    else
      n891 <= n883;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_master.vhd:150:9 */
  always @(negedge clk_in or posedge rst)
    if (rst)
      n892 <= 8'b00000000;
    else
      n892 <= n873;
endmodule
