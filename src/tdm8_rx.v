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
  wire [262:0] n1031;
  wire [263:0] n1032;
  wire n1035;
  wire n1036;
  wire [23:0] n1037;
  wire [23:0] n1038;
  wire [23:0] n1039;
  wire [23:0] n1040;
  wire [23:0] n1041;
  wire [23:0] n1042;
  wire [23:0] n1043;
  wire [23:0] n1044;
  wire [191:0] n1045;
  wire [191:0] n1060;
  reg [191:0] n1061;
  reg [263:0] n1062;
  reg n1063;
  reg n1064;
  reg n1065;
  assign ch_data_out = n1061; //(module output)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:77:12 */
  always @*
    shift_reg = n1062; // (isignal)
  initial
    shift_reg = 264'b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:84:12 */
  always @*
    lrclk_d = n1063; // (isignal)
  initial
    lrclk_d = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:98:12 */
  always @*
    lrclk_d2 = n1064; // (isignal)
  initial
    lrclk_d2 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:114:12 */
  always @*
    sdata_f = n1065; // (isignal)
  initial
    sdata_f = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:138:35 */
  assign n1031 = shift_reg[262:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:138:50 */
  assign n1032 = {n1031, sdata_f};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:147:46 */
  assign n1035 = ~lrclk_d2;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:147:33 */
  assign n1036 = n1035 & lrclk_d;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:150:37 */
  assign n1037 = shift_reg[254:231]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:150:37 */
  assign n1038 = shift_reg[222:199]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:150:37 */
  assign n1039 = shift_reg[190:167]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:150:37 */
  assign n1040 = shift_reg[158:135]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:150:37 */
  assign n1041 = shift_reg[126:103]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:150:37 */
  assign n1042 = shift_reg[94:71]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:150:37 */
  assign n1043 = shift_reg[62:39]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:150:37 */
  assign n1044 = shift_reg[30:7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:147:13 */
  assign n1045 = {n1037, n1038, n1039, n1040, n1041, n1042, n1043, n1044};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:132:9 */
  assign n1060 = n1036 ? n1045 : n1061;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:132:9 */
  always @(posedge bclk_in or posedge rst)
    if (rst)
      n1061 <= 192'b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    else
      n1061 <= n1060;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:132:9 */
  always @(posedge bclk_in or posedge rst)
    if (rst)
      n1062 <= 264'b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    else
      n1062 <= n1032;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:132:9 */
  always @(posedge bclk_in or posedge rst)
    if (rst)
      n1063 <= 1'b0;
    else
      n1063 <= lrclk_in;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:132:9 */
  always @(posedge bclk_in or posedge rst)
    if (rst)
      n1064 <= 1'b0;
    else
      n1064 <= lrclk_d;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/tdm8_rx.vhd:120:9 */
  always @(negedge bclk_in)
    n1065 <= sdata_in;
  initial
    n1065 = 1'b0;
endmodule
