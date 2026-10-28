// DO NOT EDIT. Regenerate with synth/convert_vhdl.sh; see notes/conversion.md.
// Generated from legacy/rtl/packet_formatter.vhd with patches/0007 applied,
// by `ghdl --synth --std=08 --latches --out=verilog top_system`, which converts
// the whole hierarchy in one pass so the top's generic values are applied.
// Source: UATR_TDM commit c1fc108c68fad7cef11b884a3e889c5dd4281cc6, vendored in legacy/rtl.
// GHDL 6.0.0 (mcode). Module names are the VHDL entity names; GHDL's
// architecture/generic suffixes are stripped.

module packet_formatter
  (input  clk_18m,
   input  rst,
   input  tdm16_valid,
   input  [575:0] tdm16_data,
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
  reg [575:0] latched_tdm;
  reg [6:0] byte_cnt;
  reg [2:0] frame_count;
  reg [31:0] seq_num;
  reg ready_toggle;
  wire [31:0] n1111;
  wire n1113;
  wire [1:0] n1116;
  wire [1:0] n1117;
  wire [575:0] n1118;
  wire [6:0] n1120;
  wire n1122;
  wire n1124;
  wire n1126;
  wire n1128;
  wire n1130;
  wire [7:0] n1131;
  wire n1133;
  wire [7:0] n1134;
  wire n1136;
  wire [7:0] n1137;
  wire n1139;
  wire [7:0] n1140;
  wire n1142;
  wire n1144;
  wire n1146;
  wire [9:0] n1147;
  reg [7:0] n1153;
  wire [31:0] n1154;
  wire n1156;
  wire [31:0] n1157;
  wire [31:0] n1159;
  wire [6:0] n1160;
  wire [1:0] n1162;
  wire [6:0] n1164;
  wire n1166;
  wire [31:0] n1167;
  wire n1169;
  wire n1171;
  wire n1173;
  wire n1175;
  wire n1177;
  wire n1179;
  wire n1181;
  wire n1183;
  wire [6:0] n1184;
  reg [7:0] n1185;
  wire [31:0] n1186;
  wire n1188;
  wire [7:0] n1190;
  wire [7:0] n1191;
  wire [567:0] n1192;
  wire [575:0] n1194;
  wire [7:0] n1195;
  wire [575:0] n1196;
  wire [7:0] n1197;
  wire [575:0] n1198;
  wire [31:0] n1199;
  wire n1201;
  wire [31:0] n1202;
  wire n1204;
  wire [31:0] n1206;
  wire n1207;
  wire [31:0] n1208;
  wire [31:0] n1210;
  wire [2:0] n1211;
  wire [2:0] n1213;
  wire [31:0] n1214;
  wire n1215;
  wire [31:0] n1216;
  wire [31:0] n1218;
  wire [6:0] n1219;
  wire [1:0] n1221;
  wire [6:0] n1222;
  wire [2:0] n1223;
  wire n1224;
  wire n1225;
  wire n1227;
  wire [2:0] n1228;
  reg n1233;
  reg [7:0] n1236;
  reg [1:0] n1238;
  reg [575:0] n1240;
  reg [6:0] n1242;
  reg [2:0] n1244;
  reg [31:0] n1246;
  reg n1248;
  reg n1273;
  reg [7:0] n1274;
  reg [1:0] n1275;
  wire n1276;
  wire [575:0] n1277;
  reg [575:0] n1278;
  reg [6:0] n1279;
  reg [2:0] n1280;
  reg [31:0] n1281;
  reg n1282;
  assign fifo_wr_en = n1273; //(module output)
  assign fifo_wr_data = n1274; //(module output)
  assign packet_ready = ready_toggle; //(module output)
  /*# packet_formatter.vhd:45:12 */
  always @*
    state = n1275; // (isignal)
  initial
    state = 2'b00;
  /*# packet_formatter.vhd:47:12 */
  always @*
    latched_tdm = n1278; // (isignal)
  initial
    latched_tdm = 576'b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /*# packet_formatter.vhd:48:12 */
  always @*
    byte_cnt = n1279; // (isignal)
  initial
    byte_cnt = 7'b0000000;
  /*# packet_formatter.vhd:49:12 */
  always @*
    frame_count = n1280; // (isignal)
  initial
    frame_count = 3'b000;
  /*# packet_formatter.vhd:50:12 */
  always @*
    seq_num = n1281; // (isignal)
  initial
    seq_num = 32'b00000000000000000000000000000000;
  /*# packet_formatter.vhd:53:12 */
  always @*
    ready_toggle = n1282; // (isignal)
  initial
    ready_toggle = 1'b0;
  /*# packet_formatter.vhd:79:40 */
  assign n1111 = {29'b0, frame_count};  // uext
  /*# packet_formatter.vhd:79:40 */
  assign n1113 = n1111 == 32'b00000000000000000000000000000000;
  /*# packet_formatter.vhd:79:25 */
  assign n1116 = n1113 ? 2'b01 : 2'b10;
  /*# packet_formatter.vhd:77:21 */
  assign n1117 = tdm16_valid ? n1116 : state;
  /*# packet_formatter.vhd:77:21 */
  assign n1118 = tdm16_valid ? tdm16_data : latched_tdm;
  /*# packet_formatter.vhd:77:21 */
  assign n1120 = tdm16_valid ? 7'b0000000 : byte_cnt;
  /*# packet_formatter.vhd:76:17 */
  assign n1122 = state == 2'b00;
  /*# packet_formatter.vhd:92:25 */
  assign n1124 = byte_cnt == 7'b0000000;
  /*# packet_formatter.vhd:93:25 */
  assign n1126 = byte_cnt == 7'b0000001;
  /*# packet_formatter.vhd:94:25 */
  assign n1128 = byte_cnt == 7'b0000010;
  /*# packet_formatter.vhd:95:25 */
  assign n1130 = byte_cnt == 7'b0000011;
  /*# packet_formatter.vhd:96:75 */
  assign n1131 = seq_num[31:24]; // extract
  /*# packet_formatter.vhd:96:25 */
  assign n1133 = byte_cnt == 7'b0000100;
  /*# packet_formatter.vhd:97:75 */
  assign n1134 = seq_num[23:16]; // extract
  /*# packet_formatter.vhd:97:25 */
  assign n1136 = byte_cnt == 7'b0000101;
  /*# packet_formatter.vhd:98:75 */
  assign n1137 = seq_num[15:8]; // extract
  /*# packet_formatter.vhd:98:25 */
  assign n1139 = byte_cnt == 7'b0000110;
  /*# packet_formatter.vhd:99:75 */
  assign n1140 = seq_num[7:0]; // extract
  /*# packet_formatter.vhd:99:25 */
  assign n1142 = byte_cnt == 7'b0000111;
  /*# packet_formatter.vhd:106:25 */
  assign n1144 = byte_cnt == 7'b0001000;
  /*# packet_formatter.vhd:107:25 */
  assign n1146 = byte_cnt == 7'b0001001;
  /*# packet_formatter.vhd:91:21 */
  assign n1147 = {n1146, n1144, n1142, n1139, n1136, n1133, n1130, n1128, n1126, n1124};
  /*# packet_formatter.vhd:91:21 */
  always @*
    case (n1147)
      10'b1000000000: n1153 = dbg_byte1;
      10'b0100000000: n1153 = dbg_byte0;
      10'b0010000000: n1153 = n1140;
      10'b0001000000: n1153 = n1137;
      10'b0000100000: n1153 = n1134;
      10'b0000010000: n1153 = n1131;
      10'b0000001000: n1153 = 8'b01111000;
      10'b0000000100: n1153 = 8'b10010111;
      10'b0000000010: n1153 = 8'b10100001;
      10'b0000000001: n1153 = 8'b10101101;
      default: n1153 = 8'b00000000;
    endcase
  /*# packet_formatter.vhd:111:33 */
  assign n1154 = {25'b0, byte_cnt};  // uext
  /*# packet_formatter.vhd:111:33 */
  assign n1156 = n1154 == 32'b00000000000000000000000000001001;
  /*# packet_formatter.vhd:115:46 */
  assign n1157 = {25'b0, byte_cnt};  // uext
  /*# packet_formatter.vhd:115:46 */
  assign n1159 = n1157 + 32'b00000000000000000000000000000001;
  /*# packet_formatter.vhd:115:37 */
  assign n1160 = n1159[6:0];  // trunc
  /*# packet_formatter.vhd:111:21 */
  assign n1162 = n1156 ? 2'b10 : state;
  /*# packet_formatter.vhd:111:21 */
  assign n1164 = n1156 ? 7'b0000000 : n1160;
  /*# packet_formatter.vhd:88:17 */
  assign n1166 = state == 2'b01;
  /*# packet_formatter.vhd:121:33 */
  assign n1167 = {25'b0, byte_cnt};  // uext
  /*# packet_formatter.vhd:121:33 */
  assign n1169 = n1167 == 32'b00000000000000000000000000000000;
  /*# packet_formatter.vhd:125:29 */
  assign n1171 = frame_count == 3'b001;
  /*# packet_formatter.vhd:126:29 */
  assign n1173 = frame_count == 3'b010;
  /*# packet_formatter.vhd:127:29 */
  assign n1175 = frame_count == 3'b011;
  /*# packet_formatter.vhd:128:29 */
  assign n1177 = frame_count == 3'b100;
  /*# packet_formatter.vhd:129:29 */
  assign n1179 = frame_count == 3'b101;
  /*# packet_formatter.vhd:130:29 */
  assign n1181 = frame_count == 3'b110;
  /*# packet_formatter.vhd:131:29 */
  assign n1183 = frame_count == 3'b111;
  /*# packet_formatter.vhd:124:25 */
  assign n1184 = {n1183, n1181, n1179, n1177, n1175, n1173, n1171};
  /*# packet_formatter.vhd:124:25 */
  always @*
    case (n1184)
      7'b1000000: n1185 = dbg_status8;
      7'b0100000: n1185 = dbg_status7;
      7'b0010000: n1185 = dbg_status6;
      7'b0001000: n1185 = dbg_status5;
      7'b0000100: n1185 = dbg_status4;
      7'b0000010: n1185 = dbg_status3;
      7'b0000001: n1185 = dbg_status2;
      default: n1185 = dbg_status;
    endcase
  /*# packet_formatter.vhd:134:36 */
  assign n1186 = {25'b0, byte_cnt};  // uext
  /*# packet_formatter.vhd:134:36 */
  assign n1188 = n1186 == 32'b00000000000000000000000000000001;
  /*# packet_formatter.vhd:135:58 */
  assign n1190 = {5'b0, frame_count};  // uext
  /*# packet_formatter.vhd:138:52 */
  assign n1191 = latched_tdm[575:568]; // extract
  /*# packet_formatter.vhd:141:51 */
  assign n1192 = latched_tdm[567:0]; // extract
  /*# packet_formatter.vhd:141:80 */
  assign n1194 = {n1192, 8'b00000000};
  /*# packet_formatter.vhd:134:21 */
  assign n1195 = n1188 ? n1190 : n1191;
  /*# packet_formatter.vhd:134:21 */
  assign n1196 = n1188 ? latched_tdm : n1194;
  /*# packet_formatter.vhd:121:21 */
  assign n1197 = n1169 ? n1185 : n1195;
  /*# packet_formatter.vhd:121:21 */
  assign n1198 = n1169 ? latched_tdm : n1196;
  /*# packet_formatter.vhd:144:33 */
  assign n1199 = {25'b0, byte_cnt};  // uext
  /*# packet_formatter.vhd:144:33 */
  assign n1201 = n1199 == 32'b00000000000000000000000001001001;
  /*# packet_formatter.vhd:148:40 */
  assign n1202 = {29'b0, frame_count};  // uext
  /*# packet_formatter.vhd:148:40 */
  assign n1204 = n1202 == 32'b00000000000000000000000000000111;
  /*# packet_formatter.vhd:150:53 */
  assign n1206 = seq_num + 32'b00000000000000000000000000000001;
  /*# packet_formatter.vhd:151:45 */
  assign n1207 = ~ready_toggle;
  /*# packet_formatter.vhd:153:57 */
  assign n1208 = {29'b0, frame_count};  // uext
  /*# packet_formatter.vhd:153:57 */
  assign n1210 = n1208 + 32'b00000000000000000000000000000001;
  /*# packet_formatter.vhd:153:45 */
  assign n1211 = n1210[2:0];  // trunc
  /*# packet_formatter.vhd:148:25 */
  assign n1213 = n1204 ? 3'b000 : n1211;
  /*# packet_formatter.vhd:144:21 */
  assign n1214 = n1224 ? n1206 : seq_num;
  /*# packet_formatter.vhd:144:21 */
  assign n1215 = n1225 ? n1207 : ready_toggle;
  /*# packet_formatter.vhd:156:46 */
  assign n1216 = {25'b0, byte_cnt};  // uext
  /*# packet_formatter.vhd:156:46 */
  assign n1218 = n1216 + 32'b00000000000000000000000000000001;
  /*# packet_formatter.vhd:156:37 */
  assign n1219 = n1218[6:0];  // trunc
  /*# packet_formatter.vhd:144:21 */
  assign n1221 = n1201 ? 2'b00 : state;
  /*# packet_formatter.vhd:144:21 */
  assign n1222 = n1201 ? byte_cnt : n1219;
  /*# packet_formatter.vhd:144:21 */
  assign n1223 = n1201 ? n1213 : frame_count;
  /*# packet_formatter.vhd:144:21 */
  assign n1224 = n1204 & n1201;
  /*# packet_formatter.vhd:144:21 */
  assign n1225 = n1204 & n1201;
  /*# packet_formatter.vhd:118:17 */
  assign n1227 = state == 2'b10;
  /*# packet_formatter.vhd:75:13 */
  assign n1228 = {n1227, n1166, n1122};
  /*# packet_formatter.vhd:75:13 */
  always @*
    case (n1228)
      3'b100: n1233 = 1'b1;
      3'b010: n1233 = 1'b1;
      3'b001: n1233 = 1'b0;
      default: n1233 = 1'bX;
    endcase
  /*# packet_formatter.vhd:75:13 */
  always @*
    case (n1228)
      3'b100: n1236 = n1197;
      3'b010: n1236 = n1153;
      3'b001: n1236 = n1274;
      default: n1236 = 8'bX;
    endcase
  /*# packet_formatter.vhd:75:13 */
  always @*
    case (n1228)
      3'b100: n1238 = n1221;
      3'b010: n1238 = n1162;
      3'b001: n1238 = n1117;
      default: n1238 = 2'bX;
    endcase
  /*# packet_formatter.vhd:75:13 */
  always @*
    case (n1228)
      3'b100: n1240 = n1198;
      3'b010: n1240 = latched_tdm;
      3'b001: n1240 = n1118;
      default: n1240 = 576'bX;
    endcase
  /*# packet_formatter.vhd:75:13 */
  always @*
    case (n1228)
      3'b100: n1242 = n1222;
      3'b010: n1242 = n1164;
      3'b001: n1242 = n1120;
      default: n1242 = 7'bX;
    endcase
  /*# packet_formatter.vhd:75:13 */
  always @*
    case (n1228)
      3'b100: n1244 = n1223;
      3'b010: n1244 = frame_count;
      3'b001: n1244 = frame_count;
      default: n1244 = 3'bX;
    endcase
  /*# packet_formatter.vhd:75:13 */
  always @*
    case (n1228)
      3'b100: n1246 = n1214;
      3'b010: n1246 = seq_num;
      3'b001: n1246 = seq_num;
      default: n1246 = 32'bX;
    endcase
  /*# packet_formatter.vhd:75:13 */
  always @*
    case (n1228)
      3'b100: n1248 = n1215;
      3'b010: n1248 = ready_toggle;
      3'b001: n1248 = ready_toggle;
      default: n1248 = 1'bX;
    endcase
  /*# packet_formatter.vhd:70:9 */
  always @(posedge clk_18m or posedge rst)
    if (rst)
      n1273 <= 1'b0;
    else
      n1273 <= n1233;
  /*# packet_formatter.vhd:70:9 */
  always @(posedge clk_18m or posedge rst)
    if (rst)
      n1274 <= 8'b00000000;
    else
      n1274 <= n1236;
  /*# packet_formatter.vhd:70:9 */
  always @(posedge clk_18m or posedge rst)
    if (rst)
      n1275 <= 2'b00;
    else
      n1275 <= n1238;
  /*# packet_formatter.vhd:47:12 */
  assign n1276 = ~rst;
  /*# packet_formatter.vhd:70:9 */
  assign n1277 = n1276 ? n1240 : latched_tdm;
  /*# packet_formatter.vhd:70:9 */
  always @(posedge clk_18m)
    n1278 <= n1277;
  initial
    n1278 = 576'b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /*# packet_formatter.vhd:70:9 */
  always @(posedge clk_18m or posedge rst)
    if (rst)
      n1279 <= 7'b0000000;
    else
      n1279 <= n1242;
  /*# packet_formatter.vhd:70:9 */
  always @(posedge clk_18m or posedge rst)
    if (rst)
      n1280 <= 3'b000;
    else
      n1280 <= n1244;
  /*# packet_formatter.vhd:70:9 */
  always @(posedge clk_18m or posedge rst)
    if (rst)
      n1281 <= 32'b00000000000000000000000000000000;
    else
      n1281 <= n1246;
  /*# packet_formatter.vhd:70:9 */
  always @(posedge clk_18m or posedge rst)
    if (rst)
      n1282 <= 1'b0;
    else
      n1282 <= n1248;
endmodule
