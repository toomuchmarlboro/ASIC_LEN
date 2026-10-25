// DO NOT EDIT. Regenerate with synth/convert_vhdl.sh; see notes/conversion.md.
// Generated from legacy/rtl/rmii_rx.vhd,
// by `ghdl --synth --std=08 --latches --out=verilog top_system`, which converts
// the whole hierarchy in one pass so the top's generic values are applied.
// Source: UATR_TDM commit c1fc108c68fad7cef11b884a3e889c5dd4281cc6, vendored in legacy/rtl.
// GHDL 6.0.0 (mcode). Module names are the VHDL entity names; GHDL's
// architecture/generic suffixes are stripped.

module rmii_rx
  (input  clk_50m,
   input  rst,
   input  rmii_crs_dv,
   input  [1:0] rmii_rxd,
   output [7:0] rx_data,
   output rx_valid,
   output rx_end,
   output rx_error);
  reg [1:0] state;
  reg [1:0] di_bit_cnt;
  localparam [7:0] n1164 = 8'b00000000;
  reg [7:0] current_byte;
  reg [7:0] byte_reg;
  reg crs_dv_d;
  reg crc_rst;
  reg crc_en;
  (* keep=1'b1 *) wire [31:0] crc_value;
  (* keep=1'b1 *) reg fcs_bad;
  wire [31:0] u_crc_n1170;
  wire [1:0] n1177;
  wire n1179;
  wire n1180;
  wire n1182;
  wire [1:0] n1184;
  wire [1:0] n1186;
  wire [1:0] n1188;
  wire [1:0] n1189;
  wire n1191;
  wire n1192;
  wire n1193;
  wire n1194;
  wire [31:0] n1195;
  wire n1197;
  wire [31:0] n1198;
  wire n1200;
  wire [31:0] n1201;
  wire n1203;
  wire [31:0] n1204;
  wire n1206;
  wire [5:0] n1207;
  wire [7:0] n1208;
  wire [5:0] n1209;
  wire [7:0] n1210;
  wire [7:0] n1211;
  wire n1214;
  wire [7:0] n1215;
  wire n1218;
  wire [7:0] n1219;
  wire n1221;
  wire [1:0] n1222;
  wire [1:0] n1223;
  wire [7:0] n1224;
  wire n1226;
  wire [7:0] n1227;
  wire n1229;
  wire [1:0] n1230;
  wire [1:0] n1231;
  wire [1:0] n1232;
  wire [1:0] n1233;
  wire [7:0] n1234;
  wire n1236;
  wire [7:0] n1237;
  wire n1239;
  wire [3:0] n1240;
  wire [1:0] n1241;
  wire [1:0] n1242;
  wire [3:0] n1243;
  wire [3:0] n1244;
  wire [7:0] n1245;
  wire n1247;
  wire [31:0] n1248;
  wire n1250;
  wire [31:0] n1251;
  wire [31:0] n1253;
  wire [1:0] n1254;
  wire [1:0] n1256;
  wire [7:0] n1257;
  wire n1259;
  wire [1:0] n1261;
  wire [1:0] n1262;
  wire [5:0] n1263;
  wire [5:0] n1264;
  wire [5:0] n1265;
  wire [7:0] n1266;
  wire n1268;
  wire n1270;
  wire [31:0] n1271;
  wire n1273;
  wire n1276;
  wire n1278;
  wire [3:0] n1279;
  reg [7:0] n1281;
  reg n1284;
  reg n1289;
  reg [1:0] n1293;
  reg [1:0] n1296;
  wire [5:0] n1297;
  reg [5:0] n1299;
  reg [7:0] n1301;
  reg n1306;
  reg n1310;
  reg n1314;
  wire [7:0] n1317;
  wire n1319;
  wire n1321;
  wire [1:0] n1323;
  wire [1:0] n1325;
  wire [5:0] n1326;
  wire [5:0] n1327;
  wire [7:0] n1328;
  wire n1330;
  wire n1332;
  wire n1334;
  wire n1335;
  wire [1:0] n1351;
  wire [7:0] n1352;
  reg [7:0] n1353;
  reg n1354;
  reg n1355;
  reg n1356;
  reg [1:0] n1357;
  reg [1:0] n1358;
  wire [5:0] n1359;
  reg [5:0] n1360;
  reg [7:0] n1361;
  reg n1362;
  reg n1363;
  reg n1364;
  reg n1365;
  assign rx_data = n1353; //(module output)
  assign rx_valid = n1354; //(module output)
  assign rx_end = n1355; //(module output)
  assign rx_error = n1356; //(module output)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:42:12 */
  always @*
    state = n1357; // (isignal)
  initial
    state = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:44:12 */
  always @*
    di_bit_cnt = n1358; // (isignal)
  initial
    di_bit_cnt = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  always @*
    current_byte = n1352; // (isignal)
  initial
    current_byte = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:51:12 */
  always @*
    byte_reg = n1361; // (isignal)
  initial
    byte_reg = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:54:12 */
  always @*
    crs_dv_d = n1362; // (isignal)
  initial
    crs_dv_d = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:56:12 */
  always @*
    crc_rst = n1363; // (isignal)
  initial
    crc_rst = 1'b1;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:57:12 */
  always @*
    crc_en = n1364; // (isignal)
  initial
    crc_en = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:58:12 */
  assign crc_value = u_crc_n1170; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:69:12 */
  always @*
    fcs_bad = n1365; // (isignal)
  initial
    fcs_bad = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:77:5 */
  crc32 u_crc (
    .clk(clk_50m),
    .rst(crc_rst),
    .en(crc_en),
    .data_in(byte_reg),
    .crc_out(u_crc_n1170));
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:115:25 */
  assign n1177 = rmii_crs_dv ? 2'b01 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:112:21 */
  assign n1179 = state == 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:122:40 */
  assign n1180 = ~rmii_crs_dv;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:126:40 */
  assign n1182 = rmii_rxd == 2'b11;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:126:25 */
  assign n1184 = n1182 ? 2'b10 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:126:25 */
  assign n1186 = n1182 ? 2'b00 : di_bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:122:25 */
  assign n1188 = n1180 ? 2'b00 : n1184;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:122:25 */
  assign n1189 = n1180 ? di_bit_cnt : n1186;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:119:21 */
  assign n1191 = state == 2'b01;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:40 */
  assign n1192 = ~rmii_crs_dv;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:59 */
  assign n1193 = ~crs_dv_d;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:46 */
  assign n1194 = n1193 & n1192;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:144:43 */
  assign n1195 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:144:43 */
  assign n1197 = n1195 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:146:46 */
  assign n1198 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:146:46 */
  assign n1200 = n1198 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:148:46 */
  assign n1201 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:148:46 */
  assign n1203 = n1201 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:150:46 */
  assign n1204 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:150:46 */
  assign n1206 = n1204 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:152:67 */
  assign n1207 = current_byte[5:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:152:53 */
  assign n1208 = {rmii_rxd, n1207};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:153:68 */
  assign n1209 = current_byte[5:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:153:54 */
  assign n1210 = {rmii_rxd, n1209};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:150:29 */
  assign n1211 = n1206 ? n1208 : n1353;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:150:29 */
  assign n1214 = n1206 ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:150:29 */
  assign n1215 = n1206 ? n1210 : byte_reg;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:150:29 */
  assign n1218 = n1206 ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:148:29 */
  assign n1219 = n1203 ? n1353 : n1211;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:148:29 */
  assign n1221 = n1203 ? 1'b0 : n1214;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n1222 = current_byte[5:4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:148:29 */
  assign n1223 = n1203 ? rmii_rxd : n1222;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:148:29 */
  assign n1224 = n1203 ? byte_reg : n1215;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:148:29 */
  assign n1226 = n1203 ? 1'b0 : n1218;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:146:29 */
  assign n1227 = n1200 ? n1353 : n1219;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:146:29 */
  assign n1229 = n1200 ? 1'b0 : n1221;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n1230 = current_byte[3:2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:146:29 */
  assign n1231 = n1200 ? rmii_rxd : n1230;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n1232 = current_byte[5:4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:146:29 */
  assign n1233 = n1200 ? n1232 : n1223;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:146:29 */
  assign n1234 = n1200 ? byte_reg : n1224;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:146:29 */
  assign n1236 = n1200 ? 1'b0 : n1226;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:144:29 */
  assign n1237 = n1197 ? n1353 : n1227;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:144:29 */
  assign n1239 = n1197 ? 1'b0 : n1229;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:144:29 */
  assign n1240 = {n1233, n1231};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n1241 = current_byte[1:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:144:29 */
  assign n1242 = n1197 ? rmii_rxd : n1241;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n1243 = current_byte[5:2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:144:29 */
  assign n1244 = n1197 ? n1243 : n1240;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:144:29 */
  assign n1245 = n1197 ? byte_reg : n1234;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:144:29 */
  assign n1247 = n1197 ? 1'b0 : n1236;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:158:43 */
  assign n1248 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:158:43 */
  assign n1250 = n1248 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:161:58 */
  assign n1251 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:161:58 */
  assign n1253 = n1251 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:161:47 */
  assign n1254 = n1253[1:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:158:29 */
  assign n1256 = n1250 ? 2'b00 : n1254;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:25 */
  assign n1257 = n1194 ? n1353 : n1237;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:25 */
  assign n1259 = n1194 ? 1'b0 : n1239;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:25 */
  assign n1261 = n1194 ? 2'b11 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:25 */
  assign n1262 = n1194 ? di_bit_cnt : n1256;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:25 */
  assign n1263 = {n1244, n1242};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n1264 = current_byte[5:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:25 */
  assign n1265 = n1194 ? n1264 : n1263;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:25 */
  assign n1266 = n1194 ? byte_reg : n1245;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:25 */
  assign n1268 = n1194 ? 1'b0 : n1247;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:131:21 */
  assign n1270 = state == 2'b10;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:173:29 */
  assign n1271 = ~crc_value;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:173:44 */
  assign n1273 = n1271 != 32'b11000111000001001101110101111011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:173:25 */
  assign n1276 = n1273 ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:165:21 */
  assign n1278 = state == 2'b11;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  assign n1279 = {n1278, n1270, n1191, n1179};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  always @*
    case (n1279)
      4'b1000: n1281 = n1353;
      4'b0100: n1281 = n1257;
      4'b0010: n1281 = n1353;
      4'b0001: n1281 = n1353;
      default: n1281 = 8'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  always @*
    case (n1279)
      4'b1000: n1284 = 1'b0;
      4'b0100: n1284 = n1259;
      4'b0010: n1284 = 1'b0;
      4'b0001: n1284 = 1'b0;
      default: n1284 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  always @*
    case (n1279)
      4'b1000: n1289 = 1'b1;
      4'b0100: n1289 = 1'b0;
      4'b0010: n1289 = 1'b0;
      4'b0001: n1289 = 1'b0;
      default: n1289 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  always @*
    case (n1279)
      4'b1000: n1293 = 2'b00;
      4'b0100: n1293 = n1261;
      4'b0010: n1293 = n1188;
      4'b0001: n1293 = n1177;
      default: n1293 = 2'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  always @*
    case (n1279)
      4'b1000: n1296 = di_bit_cnt;
      4'b0100: n1296 = n1262;
      4'b0010: n1296 = n1189;
      4'b0001: n1296 = 2'b00;
      default: n1296 = 2'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n1297 = current_byte[5:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  always @*
    case (n1279)
      4'b1000: n1299 = n1297;
      4'b0100: n1299 = n1265;
      4'b0010: n1299 = n1297;
      4'b0001: n1299 = n1297;
      default: n1299 = 6'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  always @*
    case (n1279)
      4'b1000: n1301 = byte_reg;
      4'b0100: n1301 = n1266;
      4'b0010: n1301 = byte_reg;
      4'b0001: n1301 = byte_reg;
      default: n1301 = 8'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  always @*
    case (n1279)
      4'b1000: n1306 = 1'b0;
      4'b0100: n1306 = 1'b0;
      4'b0010: n1306 = 1'b1;
      4'b0001: n1306 = 1'b1;
      default: n1306 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  always @*
    case (n1279)
      4'b1000: n1310 = 1'b0;
      4'b0100: n1310 = n1268;
      4'b0010: n1310 = 1'b0;
      4'b0001: n1310 = 1'b0;
      default: n1310 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  always @*
    case (n1279)
      4'b1000: n1314 = n1276;
      4'b0100: n1314 = 1'b0;
      4'b0010: n1314 = 1'b0;
      4'b0001: n1314 = 1'b0;
      default: n1314 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n1317 = rst ? 8'b00000000 : n1281;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n1319 = rst ? 1'b0 : n1284;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n1321 = rst ? 1'b0 : n1289;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n1323 = rst ? 2'b00 : n1293;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n1325 = rst ? 2'b00 : n1296;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n1326 = current_byte[5:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n1327 = rst ? n1326 : n1299;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n1328 = rst ? byte_reg : n1301;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n1330 = rst ? 1'b0 : rmii_crs_dv;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n1332 = rst ? 1'b1 : n1306;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n1334 = rst ? 1'b0 : n1310;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n1335 = rst ? fcs_bad : n1314;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n1351 = n1164[7:6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n1352 = {n1351, n1360};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n1353 <= n1317;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n1354 <= n1319;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n1355 <= n1321;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n1356 <= 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n1357 <= n1323;
  initial
    n1357 = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n1358 <= n1325;
  initial
    n1358 = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n1359 = n1164[5:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n1360 <= n1327;
  initial
    n1360 = n1164[5:0];
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n1361 <= n1328;
  initial
    n1361 = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n1362 <= n1330;
  initial
    n1362 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n1363 <= n1332;
  initial
    n1363 = 1'b1;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n1364 <= n1334;
  initial
    n1364 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n1365 <= n1335;
  initial
    n1365 = 1'b0;
endmodule
