// DO NOT EDIT. Regenerate with synth/convert_vhdl.sh; see notes/conversion.md.
// Generated from legacy/rtl/tdm8_rx.vhd,
// by `ghdl --synth --std=08 --latches --out=verilog top_system`, which converts
// the whole hierarchy in one pass so the top's generic values are applied.
// Source: UATR_TDM commit c1fc108c68fad7cef11b884a3e889c5dd4281cc6, vendored in legacy/rtl.
// GHDL 6.0.0 (mcode). Module names are the VHDL entity names; GHDL's
// architecture/generic suffixes are stripped.

module tdm8_rx
  (input  rst,
   input  bclk_in,
   input  lrclk_in,
   input  sdata_in,
   output [191:0] ch_data_out);
  reg [263:0] shift_reg;
  reg lrclk_d;
  reg lrclk_d2;
  reg sdata_f;
  wire [262:0] n906;
  wire [263:0] n907;
  wire n910;
  wire n911;
  wire [23:0] n912;
  wire [23:0] n913;
  wire [23:0] n914;
  wire [23:0] n915;
  wire [23:0] n916;
  wire [23:0] n917;
  wire [23:0] n918;
  wire [23:0] n919;
  wire [191:0] n920;
  wire [191:0] n935;
  reg [191:0] n936;
  reg [263:0] n937;
  reg n938;
  reg n939;
  reg n940;
  assign ch_data_out = n936; //(module output)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:77:12 */
  always @*
    shift_reg = n937; // (isignal)
  initial
    shift_reg = 264'b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:84:12 */
  always @*
    lrclk_d = n938; // (isignal)
  initial
    lrclk_d = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:98:12 */
  always @*
    lrclk_d2 = n939; // (isignal)
  initial
    lrclk_d2 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:114:12 */
  always @*
    sdata_f = n940; // (isignal)
  initial
    sdata_f = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:138:35 */
  assign n906 = shift_reg[262:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:138:50 */
  assign n907 = {n906, sdata_f};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:147:46 */
  assign n910 = ~lrclk_d2;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:147:33 */
  assign n911 = n910 & lrclk_d;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:150:37 */
  assign n912 = shift_reg[254:231]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:150:37 */
  assign n913 = shift_reg[222:199]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:150:37 */
  assign n914 = shift_reg[190:167]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:150:37 */
  assign n915 = shift_reg[158:135]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:150:37 */
  assign n916 = shift_reg[126:103]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:150:37 */
  assign n917 = shift_reg[94:71]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:150:37 */
  assign n918 = shift_reg[62:39]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:150:37 */
  assign n919 = shift_reg[30:7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:147:13 */
  assign n920 = {n912, n913, n914, n915, n916, n917, n918, n919};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:132:9 */
  assign n935 = n911 ? n920 : n936;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:132:9 */
  always @(posedge bclk_in or posedge rst)
    if (rst)
      n936 <= 192'b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    else
      n936 <= n935;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:132:9 */
  always @(posedge bclk_in or posedge rst)
    if (rst)
      n937 <= 264'b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    else
      n937 <= n907;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:132:9 */
  always @(posedge bclk_in or posedge rst)
    if (rst)
      n938 <= 1'b0;
    else
      n938 <= lrclk_in;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:132:9 */
  always @(posedge bclk_in or posedge rst)
    if (rst)
      n939 <= 1'b0;
    else
      n939 <= lrclk_d;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:120:9 */
  always @(negedge bclk_in)
    n940 <= sdata_in;
  initial
    n940 = 1'b0;
endmodule
