// DO NOT EDIT. Regenerate with synth/convert_vhdl.sh; see notes/conversion.md.
// Generated from legacy/rtl/packet_formatter.vhd,
// by `ghdl --synth --std=08 --latches --out=verilog top_system`, which converts
// the whole hierarchy in one pass so the top's generic values are applied.
// Source: UATR_TDM commit c1fc108c68fad7cef11b884a3e889c5dd4281cc6, vendored in legacy/rtl.
// GHDL 6.0.0 (mcode). Module names are the VHDL entity names; GHDL's
// architecture/generic suffixes are stripped.

module packet_formatter
  (input  clk_18m,
   input  rst,
   input  tdm16_valid,
   input  [383:0] tdm16_data,
   input  [7:0] dbg_byte0,
   input  [7:0] dbg_byte1,
   input  [7:0] dbg_status,
   input  [7:0] dbg_status2,
   input  [7:0] dbg_status3,
   input  [7:0] dbg_status4,
   input  [7:0] dbg_status5,
   input  [7:0] dbg_status6,
   input  [7:0] dbg_status7,
   input  [7:0] dbg_status8,
   output fifo_wr_en,
   output [7:0] fifo_wr_data,
   output packet_ready);
  reg [1:0] state;
  reg [383:0] latched_tdm;
  reg [5:0] byte_cnt;
  reg [2:0] frame_count;
  reg [31:0] seq_num;
  reg ready_toggle;
  wire [31:0] n986;
  wire n988;
  wire [1:0] n991;
  wire [1:0] n992;
  wire [383:0] n993;
  wire [5:0] n995;
  wire n997;
  wire n999;
  wire n1001;
  wire n1003;
  wire n1005;
  wire [7:0] n1006;
  wire n1008;
  wire [7:0] n1009;
  wire n1011;
  wire [7:0] n1012;
  wire n1014;
  wire [7:0] n1015;
  wire n1017;
  wire n1019;
  wire n1021;
  wire [9:0] n1022;
  reg [7:0] n1028;
  wire [31:0] n1029;
  wire n1031;
  wire [31:0] n1032;
  wire [31:0] n1034;
  wire [5:0] n1035;
  wire [1:0] n1037;
  wire [5:0] n1039;
  wire n1041;
  wire [31:0] n1042;
  wire n1044;
  wire n1046;
  wire n1048;
  wire n1050;
  wire n1052;
  wire n1054;
  wire n1056;
  wire n1058;
  wire [6:0] n1059;
  reg [7:0] n1060;
  wire [31:0] n1061;
  wire n1063;
  wire [7:0] n1065;
  wire [7:0] n1066;
  wire [375:0] n1067;
  wire [383:0] n1069;
  wire [7:0] n1070;
  wire [383:0] n1071;
  wire [7:0] n1072;
  wire [383:0] n1073;
  wire [31:0] n1074;
  wire n1076;
  wire [31:0] n1077;
  wire n1079;
  wire [31:0] n1081;
  wire n1082;
  wire [31:0] n1083;
  wire [31:0] n1085;
  wire [2:0] n1086;
  wire [2:0] n1088;
  wire [31:0] n1089;
  wire n1090;
  wire [31:0] n1091;
  wire [31:0] n1093;
  wire [5:0] n1094;
  wire [1:0] n1096;
  wire [5:0] n1097;
  wire [2:0] n1098;
  wire n1099;
  wire n1100;
  wire n1102;
  wire [2:0] n1103;
  reg n1108;
  reg [7:0] n1111;
  reg [1:0] n1113;
  reg [383:0] n1115;
  reg [5:0] n1117;
  reg [2:0] n1119;
  reg [31:0] n1121;
  reg n1123;
  reg n1148;
  reg [7:0] n1149;
  reg [1:0] n1150;
  wire n1151;
  wire [383:0] n1152;
  reg [383:0] n1153;
  reg [5:0] n1154;
  reg [2:0] n1155;
  reg [31:0] n1156;
  reg n1157;
  assign fifo_wr_en = n1148; //(module output)
  assign fifo_wr_data = n1149; //(module output)
  assign packet_ready = ready_toggle; //(module output)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:39:12 */
  always @*
    state = n1150; // (isignal)
  initial
    state = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:41:12 */
  always @*
    latched_tdm = n1153; // (isignal)
  initial
    latched_tdm = 384'b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:42:12 */
  always @*
    byte_cnt = n1154; // (isignal)
  initial
    byte_cnt = 6'b000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:43:12 */
  always @*
    frame_count = n1155; // (isignal)
  initial
    frame_count = 3'b000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:44:12 */
  always @*
    seq_num = n1156; // (isignal)
  initial
    seq_num = 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:47:12 */
  always @*
    ready_toggle = n1157; // (isignal)
  initial
    ready_toggle = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:73:40 */
  assign n986 = {29'b0, frame_count};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:73:40 */
  assign n988 = n986 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:73:25 */
  assign n991 = n988 ? 2'b01 : 2'b10;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:71:21 */
  assign n992 = tdm16_valid ? n991 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:71:21 */
  assign n993 = tdm16_valid ? tdm16_data : latched_tdm;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:71:21 */
  assign n995 = tdm16_valid ? 6'b000000 : byte_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:70:17 */
  assign n997 = state == 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:86:25 */
  assign n999 = byte_cnt == 6'b000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:87:25 */
  assign n1001 = byte_cnt == 6'b000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:88:25 */
  assign n1003 = byte_cnt == 6'b000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:89:25 */
  assign n1005 = byte_cnt == 6'b000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:90:75 */
  assign n1006 = seq_num[31:24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:90:25 */
  assign n1008 = byte_cnt == 6'b000100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:91:75 */
  assign n1009 = seq_num[23:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:91:25 */
  assign n1011 = byte_cnt == 6'b000101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:92:75 */
  assign n1012 = seq_num[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:92:25 */
  assign n1014 = byte_cnt == 6'b000110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:93:75 */
  assign n1015 = seq_num[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:93:25 */
  assign n1017 = byte_cnt == 6'b000111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:100:25 */
  assign n1019 = byte_cnt == 6'b001000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:101:25 */
  assign n1021 = byte_cnt == 6'b001001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:85:21 */
  assign n1022 = {n1021, n1019, n1017, n1014, n1011, n1008, n1005, n1003, n1001, n999};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:85:21 */
  always @*
    case (n1022)
      10'b1000000000: n1028 = dbg_byte1;
      10'b0100000000: n1028 = dbg_byte0;
      10'b0010000000: n1028 = n1015;
      10'b0001000000: n1028 = n1012;
      10'b0000100000: n1028 = n1009;
      10'b0000010000: n1028 = n1006;
      10'b0000001000: n1028 = 8'b01111000;
      10'b0000000100: n1028 = 8'b10010111;
      10'b0000000010: n1028 = 8'b10100001;
      10'b0000000001: n1028 = 8'b10101101;
      default: n1028 = 8'b00000000;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:105:33 */
  assign n1029 = {26'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:105:33 */
  assign n1031 = n1029 == 32'b00000000000000000000000000001001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:109:46 */
  assign n1032 = {26'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:109:46 */
  assign n1034 = n1032 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:109:37 */
  assign n1035 = n1034[5:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:105:21 */
  assign n1037 = n1031 ? 2'b10 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:105:21 */
  assign n1039 = n1031 ? 6'b000000 : n1035;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:82:17 */
  assign n1041 = state == 2'b01;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:115:33 */
  assign n1042 = {26'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:115:33 */
  assign n1044 = n1042 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:119:29 */
  assign n1046 = frame_count == 3'b001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:120:29 */
  assign n1048 = frame_count == 3'b010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:121:29 */
  assign n1050 = frame_count == 3'b011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:122:29 */
  assign n1052 = frame_count == 3'b100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:123:29 */
  assign n1054 = frame_count == 3'b101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:124:29 */
  assign n1056 = frame_count == 3'b110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:125:29 */
  assign n1058 = frame_count == 3'b111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:118:25 */
  assign n1059 = {n1058, n1056, n1054, n1052, n1050, n1048, n1046};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:118:25 */
  always @*
    case (n1059)
      7'b1000000: n1060 = dbg_status8;
      7'b0100000: n1060 = dbg_status7;
      7'b0010000: n1060 = dbg_status6;
      7'b0001000: n1060 = dbg_status5;
      7'b0000100: n1060 = dbg_status4;
      7'b0000010: n1060 = dbg_status3;
      7'b0000001: n1060 = dbg_status2;
      default: n1060 = dbg_status;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:128:36 */
  assign n1061 = {26'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:128:36 */
  assign n1063 = n1061 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:129:58 */
  assign n1065 = {5'b0, frame_count};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:132:52 */
  assign n1066 = latched_tdm[383:376]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:135:51 */
  assign n1067 = latched_tdm[375:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:135:66 */
  assign n1069 = {n1067, 8'b00000000};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:128:21 */
  assign n1070 = n1063 ? n1065 : n1066;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:128:21 */
  assign n1071 = n1063 ? latched_tdm : n1069;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:115:21 */
  assign n1072 = n1044 ? n1060 : n1070;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:115:21 */
  assign n1073 = n1044 ? latched_tdm : n1071;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:138:33 */
  assign n1074 = {26'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:138:33 */
  assign n1076 = n1074 == 32'b00000000000000000000000000110001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:142:40 */
  assign n1077 = {29'b0, frame_count};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:142:40 */
  assign n1079 = n1077 == 32'b00000000000000000000000000000111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:144:53 */
  assign n1081 = seq_num + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:145:45 */
  assign n1082 = ~ready_toggle;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:147:57 */
  assign n1083 = {29'b0, frame_count};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:147:57 */
  assign n1085 = n1083 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:147:45 */
  assign n1086 = n1085[2:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:142:25 */
  assign n1088 = n1079 ? 3'b000 : n1086;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:138:21 */
  assign n1089 = n1099 ? n1081 : seq_num;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:138:21 */
  assign n1090 = n1100 ? n1082 : ready_toggle;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:150:46 */
  assign n1091 = {26'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:150:46 */
  assign n1093 = n1091 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:150:37 */
  assign n1094 = n1093[5:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:138:21 */
  assign n1096 = n1076 ? 2'b00 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:138:21 */
  assign n1097 = n1076 ? byte_cnt : n1094;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:138:21 */
  assign n1098 = n1076 ? n1088 : frame_count;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:138:21 */
  assign n1099 = n1079 & n1076;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:138:21 */
  assign n1100 = n1079 & n1076;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:112:17 */
  assign n1102 = state == 2'b10;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:69:13 */
  assign n1103 = {n1102, n1041, n997};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:69:13 */
  always @*
    case (n1103)
      3'b100: n1108 = 1'b1;
      3'b010: n1108 = 1'b1;
      3'b001: n1108 = 1'b0;
      default: n1108 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:69:13 */
  always @*
    case (n1103)
      3'b100: n1111 = n1072;
      3'b010: n1111 = n1028;
      3'b001: n1111 = n1149;
      default: n1111 = 8'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:69:13 */
  always @*
    case (n1103)
      3'b100: n1113 = n1096;
      3'b010: n1113 = n1037;
      3'b001: n1113 = n992;
      default: n1113 = 2'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:69:13 */
  always @*
    case (n1103)
      3'b100: n1115 = n1073;
      3'b010: n1115 = latched_tdm;
      3'b001: n1115 = n993;
      default: n1115 = 384'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:69:13 */
  always @*
    case (n1103)
      3'b100: n1117 = n1097;
      3'b010: n1117 = n1039;
      3'b001: n1117 = n995;
      default: n1117 = 6'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:69:13 */
  always @*
    case (n1103)
      3'b100: n1119 = n1098;
      3'b010: n1119 = frame_count;
      3'b001: n1119 = frame_count;
      default: n1119 = 3'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:69:13 */
  always @*
    case (n1103)
      3'b100: n1121 = n1089;
      3'b010: n1121 = seq_num;
      3'b001: n1121 = seq_num;
      default: n1121 = 32'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:69:13 */
  always @*
    case (n1103)
      3'b100: n1123 = n1090;
      3'b010: n1123 = ready_toggle;
      3'b001: n1123 = ready_toggle;
      default: n1123 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:64:9 */
  always @(posedge clk_18m or posedge rst)
    if (rst)
      n1148 <= 1'b0;
    else
      n1148 <= n1108;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:64:9 */
  always @(posedge clk_18m or posedge rst)
    if (rst)
      n1149 <= 8'b00000000;
    else
      n1149 <= n1111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:64:9 */
  always @(posedge clk_18m or posedge rst)
    if (rst)
      n1150 <= 2'b00;
    else
      n1150 <= n1113;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:41:12 */
  assign n1151 = ~rst;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:64:9 */
  assign n1152 = n1151 ? n1115 : latched_tdm;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:64:9 */
  always @(posedge clk_18m)
    n1153 <= n1152;
  initial
    n1153 = 384'b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:64:9 */
  always @(posedge clk_18m or posedge rst)
    if (rst)
      n1154 <= 6'b000000;
    else
      n1154 <= n1117;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:64:9 */
  always @(posedge clk_18m or posedge rst)
    if (rst)
      n1155 <= 3'b000;
    else
      n1155 <= n1119;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:64:9 */
  always @(posedge clk_18m or posedge rst)
    if (rst)
      n1156 <= 32'b00000000000000000000000000000000;
    else
      n1156 <= n1121;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:64:9 */
  always @(posedge clk_18m or posedge rst)
    if (rst)
      n1157 <= 1'b0;
    else
      n1157 <= n1123;
endmodule
