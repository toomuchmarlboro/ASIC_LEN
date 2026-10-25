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
  wire [262:0] n918;
  wire [263:0] n919;
  wire n922;
  wire n923;
  wire [23:0] n924;
  wire [23:0] n925;
  wire [23:0] n926;
  wire [23:0] n927;
  wire [23:0] n928;
  wire [23:0] n929;
  wire [23:0] n930;
  wire [23:0] n931;
  wire [191:0] n932;
  wire [191:0] n947;
  reg [191:0] n948;
  reg [263:0] n949;
  reg n950;
  reg n951;
  reg n952;
  assign ch_data_out = n948; //(module output)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:77:12 */
  always @*
    shift_reg = n949; // (isignal)
  initial
    shift_reg = 264'b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:84:12 */
  always @*
    lrclk_d = n950; // (isignal)
  initial
    lrclk_d = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:98:12 */
  always @*
    lrclk_d2 = n951; // (isignal)
  initial
    lrclk_d2 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:114:12 */
  always @*
    sdata_f = n952; // (isignal)
  initial
    sdata_f = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:138:35 */
  assign n918 = shift_reg[262:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:138:50 */
  assign n919 = {n918, sdata_f};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:147:46 */
  assign n922 = ~lrclk_d2;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:147:33 */
  assign n923 = n922 & lrclk_d;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:150:37 */
  assign n924 = shift_reg[254:231]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:150:37 */
  assign n925 = shift_reg[222:199]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:150:37 */
  assign n926 = shift_reg[190:167]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:150:37 */
  assign n927 = shift_reg[158:135]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:150:37 */
  assign n928 = shift_reg[126:103]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:150:37 */
  assign n929 = shift_reg[94:71]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:150:37 */
  assign n930 = shift_reg[62:39]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:150:37 */
  assign n931 = shift_reg[30:7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:147:13 */
  assign n932 = {n924, n925, n926, n927, n928, n929, n930, n931};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:132:9 */
  assign n947 = n923 ? n932 : n948;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:132:9 */
  always @(posedge bclk_in or posedge rst)
    if (rst)
      n948 <= 192'b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    else
      n948 <= n947;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:132:9 */
  always @(posedge bclk_in or posedge rst)
    if (rst)
      n949 <= 264'b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    else
      n949 <= n919;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:132:9 */
  always @(posedge bclk_in or posedge rst)
    if (rst)
      n950 <= 1'b0;
    else
      n950 <= lrclk_in;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:132:9 */
  always @(posedge bclk_in or posedge rst)
    if (rst)
      n951 <= 1'b0;
    else
      n951 <= lrclk_d;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:120:9 */
  always @(negedge bclk_in)
    n952 <= sdata_in;
  initial
    n952 = 1'b0;
endmodule
