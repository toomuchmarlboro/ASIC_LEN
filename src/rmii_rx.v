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
  localparam [7:0] n1289 = 8'b00000000;
  reg [7:0] current_byte;
  reg [7:0] byte_reg;
  reg crs_dv_d;
  reg crc_rst;
  reg crc_en;
  (* keep=1'b1 *) wire [31:0] crc_value;
  (* keep=1'b1 *) reg fcs_bad;
  wire [31:0] u_crc_n1295;
  wire [1:0] n1302;
  wire n1304;
  wire n1305;
  wire n1307;
  wire [1:0] n1309;
  wire [1:0] n1311;
  wire [1:0] n1313;
  wire [1:0] n1314;
  wire n1316;
  wire n1317;
  wire n1318;
  wire n1319;
  wire [31:0] n1320;
  wire n1322;
  wire [31:0] n1323;
  wire n1325;
  wire [31:0] n1326;
  wire n1328;
  wire [31:0] n1329;
  wire n1331;
  wire [5:0] n1332;
  wire [7:0] n1333;
  wire [5:0] n1334;
  wire [7:0] n1335;
  wire [7:0] n1336;
  wire n1339;
  wire [7:0] n1340;
  wire n1343;
  wire [7:0] n1344;
  wire n1346;
  wire [1:0] n1347;
  wire [1:0] n1348;
  wire [7:0] n1349;
  wire n1351;
  wire [7:0] n1352;
  wire n1354;
  wire [1:0] n1355;
  wire [1:0] n1356;
  wire [1:0] n1357;
  wire [1:0] n1358;
  wire [7:0] n1359;
  wire n1361;
  wire [7:0] n1362;
  wire n1364;
  wire [3:0] n1365;
  wire [1:0] n1366;
  wire [1:0] n1367;
  wire [3:0] n1368;
  wire [3:0] n1369;
  wire [7:0] n1370;
  wire n1372;
  wire [31:0] n1373;
  wire n1375;
  wire [31:0] n1376;
  wire [31:0] n1378;
  wire [1:0] n1379;
  wire [1:0] n1381;
  wire [7:0] n1382;
  wire n1384;
  wire [1:0] n1386;
  wire [1:0] n1387;
  wire [5:0] n1388;
  wire [5:0] n1389;
  wire [5:0] n1390;
  wire [7:0] n1391;
  wire n1393;
  wire n1395;
  wire [31:0] n1396;
  wire n1398;
  wire n1401;
  wire n1403;
  wire [3:0] n1404;
  reg [7:0] n1406;
  reg n1409;
  reg n1414;
  reg [1:0] n1418;
  reg [1:0] n1421;
  wire [5:0] n1422;
  reg [5:0] n1424;
  reg [7:0] n1426;
  reg n1431;
  reg n1435;
  reg n1439;
  wire [7:0] n1442;
  wire n1444;
  wire n1446;
  wire [1:0] n1448;
  wire [1:0] n1450;
  wire [5:0] n1451;
  wire [5:0] n1452;
  wire [7:0] n1453;
  wire n1455;
  wire n1457;
  wire n1459;
  wire n1460;
  wire [1:0] n1476;
  wire [7:0] n1477;
  reg [7:0] n1478;
  reg n1479;
  reg n1480;
  reg n1481;
  reg [1:0] n1482;
  reg [1:0] n1483;
  wire [5:0] n1484;
  reg [5:0] n1485;
  reg [7:0] n1486;
  reg n1487;
  reg n1488;
  reg n1489;
  reg n1490;
  assign rx_data = n1478; //(module output)
  assign rx_valid = n1479; //(module output)
  assign rx_end = n1480; //(module output)
  assign rx_error = n1481; //(module output)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:42:12 */
  always @*
    state = n1482; // (isignal)
  initial
    state = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:44:12 */
  always @*
    di_bit_cnt = n1483; // (isignal)
  initial
    di_bit_cnt = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  always @*
    current_byte = n1477; // (isignal)
  initial
    current_byte = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:51:12 */
  always @*
    byte_reg = n1486; // (isignal)
  initial
    byte_reg = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:54:12 */
  always @*
    crs_dv_d = n1487; // (isignal)
  initial
    crs_dv_d = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:56:12 */
  always @*
    crc_rst = n1488; // (isignal)
  initial
    crc_rst = 1'b1;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:57:12 */
  always @*
    crc_en = n1489; // (isignal)
  initial
    crc_en = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:58:12 */
  assign crc_value = u_crc_n1295; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:69:12 */
  always @*
    fcs_bad = n1490; // (isignal)
  initial
    fcs_bad = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:77:5 */
  crc32 u_crc (
    .clk(clk_50m),
    .rst(crc_rst),
    .en(crc_en),
    .data_in(byte_reg),
    .crc_out(u_crc_n1295));
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:115:25 */
  assign n1302 = rmii_crs_dv ? 2'b01 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:112:21 */
  assign n1304 = state == 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:122:40 */
  assign n1305 = ~rmii_crs_dv;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:126:40 */
  assign n1307 = rmii_rxd == 2'b11;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:126:25 */
  assign n1309 = n1307 ? 2'b10 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:126:25 */
  assign n1311 = n1307 ? 2'b00 : di_bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:122:25 */
  assign n1313 = n1305 ? 2'b00 : n1309;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:122:25 */
  assign n1314 = n1305 ? di_bit_cnt : n1311;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:119:21 */
  assign n1316 = state == 2'b01;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:40 */
  assign n1317 = ~rmii_crs_dv;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:59 */
  assign n1318 = ~crs_dv_d;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:46 */
  assign n1319 = n1318 & n1317;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:144:43 */
  assign n1320 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:144:43 */
  assign n1322 = n1320 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:146:46 */
  assign n1323 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:146:46 */
  assign n1325 = n1323 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:148:46 */
  assign n1326 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:148:46 */
  assign n1328 = n1326 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:150:46 */
  assign n1329 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:150:46 */
  assign n1331 = n1329 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:152:67 */
  assign n1332 = current_byte[5:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:152:53 */
  assign n1333 = {rmii_rxd, n1332};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:153:68 */
  assign n1334 = current_byte[5:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:153:54 */
  assign n1335 = {rmii_rxd, n1334};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:150:29 */
  assign n1336 = n1331 ? n1333 : n1478;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:150:29 */
  assign n1339 = n1331 ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:150:29 */
  assign n1340 = n1331 ? n1335 : byte_reg;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:150:29 */
  assign n1343 = n1331 ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:148:29 */
  assign n1344 = n1328 ? n1478 : n1336;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:148:29 */
  assign n1346 = n1328 ? 1'b0 : n1339;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n1347 = current_byte[5:4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:148:29 */
  assign n1348 = n1328 ? rmii_rxd : n1347;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:148:29 */
  assign n1349 = n1328 ? byte_reg : n1340;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:148:29 */
  assign n1351 = n1328 ? 1'b0 : n1343;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:146:29 */
  assign n1352 = n1325 ? n1478 : n1344;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:146:29 */
  assign n1354 = n1325 ? 1'b0 : n1346;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n1355 = current_byte[3:2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:146:29 */
  assign n1356 = n1325 ? rmii_rxd : n1355;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n1357 = current_byte[5:4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:146:29 */
  assign n1358 = n1325 ? n1357 : n1348;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:146:29 */
  assign n1359 = n1325 ? byte_reg : n1349;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:146:29 */
  assign n1361 = n1325 ? 1'b0 : n1351;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:144:29 */
  assign n1362 = n1322 ? n1478 : n1352;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:144:29 */
  assign n1364 = n1322 ? 1'b0 : n1354;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:144:29 */
  assign n1365 = {n1358, n1356};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n1366 = current_byte[1:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:144:29 */
  assign n1367 = n1322 ? rmii_rxd : n1366;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n1368 = current_byte[5:2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:144:29 */
  assign n1369 = n1322 ? n1368 : n1365;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:144:29 */
  assign n1370 = n1322 ? byte_reg : n1359;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:144:29 */
  assign n1372 = n1322 ? 1'b0 : n1361;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:158:43 */
  assign n1373 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:158:43 */
  assign n1375 = n1373 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:161:58 */
  assign n1376 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:161:58 */
  assign n1378 = n1376 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:161:47 */
  assign n1379 = n1378[1:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:158:29 */
  assign n1381 = n1375 ? 2'b00 : n1379;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:25 */
  assign n1382 = n1319 ? n1478 : n1362;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:25 */
  assign n1384 = n1319 ? 1'b0 : n1364;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:25 */
  assign n1386 = n1319 ? 2'b11 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:25 */
  assign n1387 = n1319 ? di_bit_cnt : n1381;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:25 */
  assign n1388 = {n1369, n1367};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n1389 = current_byte[5:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:25 */
  assign n1390 = n1319 ? n1389 : n1388;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:25 */
  assign n1391 = n1319 ? byte_reg : n1370;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:25 */
  assign n1393 = n1319 ? 1'b0 : n1372;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:131:21 */
  assign n1395 = state == 2'b10;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:173:29 */
  assign n1396 = ~crc_value;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:173:44 */
  assign n1398 = n1396 != 32'b11000111000001001101110101111011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:173:25 */
  assign n1401 = n1398 ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:165:21 */
  assign n1403 = state == 2'b11;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  assign n1404 = {n1403, n1395, n1316, n1304};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  always @*
    case (n1404)
      4'b1000: n1406 = n1478;
      4'b0100: n1406 = n1382;
      4'b0010: n1406 = n1478;
      4'b0001: n1406 = n1478;
      default: n1406 = 8'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  always @*
    case (n1404)
      4'b1000: n1409 = 1'b0;
      4'b0100: n1409 = n1384;
      4'b0010: n1409 = 1'b0;
      4'b0001: n1409 = 1'b0;
      default: n1409 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  always @*
    case (n1404)
      4'b1000: n1414 = 1'b1;
      4'b0100: n1414 = 1'b0;
      4'b0010: n1414 = 1'b0;
      4'b0001: n1414 = 1'b0;
      default: n1414 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  always @*
    case (n1404)
      4'b1000: n1418 = 2'b00;
      4'b0100: n1418 = n1386;
      4'b0010: n1418 = n1313;
      4'b0001: n1418 = n1302;
      default: n1418 = 2'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  always @*
    case (n1404)
      4'b1000: n1421 = di_bit_cnt;
      4'b0100: n1421 = n1387;
      4'b0010: n1421 = n1314;
      4'b0001: n1421 = 2'b00;
      default: n1421 = 2'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n1422 = current_byte[5:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  always @*
    case (n1404)
      4'b1000: n1424 = n1422;
      4'b0100: n1424 = n1390;
      4'b0010: n1424 = n1422;
      4'b0001: n1424 = n1422;
      default: n1424 = 6'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  always @*
    case (n1404)
      4'b1000: n1426 = byte_reg;
      4'b0100: n1426 = n1391;
      4'b0010: n1426 = byte_reg;
      4'b0001: n1426 = byte_reg;
      default: n1426 = 8'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  always @*
    case (n1404)
      4'b1000: n1431 = 1'b0;
      4'b0100: n1431 = 1'b0;
      4'b0010: n1431 = 1'b1;
      4'b0001: n1431 = 1'b1;
      default: n1431 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  always @*
    case (n1404)
      4'b1000: n1435 = 1'b0;
      4'b0100: n1435 = n1393;
      4'b0010: n1435 = 1'b0;
      4'b0001: n1435 = 1'b0;
      default: n1435 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  always @*
    case (n1404)
      4'b1000: n1439 = n1401;
      4'b0100: n1439 = 1'b0;
      4'b0010: n1439 = 1'b0;
      4'b0001: n1439 = 1'b0;
      default: n1439 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n1442 = rst ? 8'b00000000 : n1406;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n1444 = rst ? 1'b0 : n1409;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n1446 = rst ? 1'b0 : n1414;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n1448 = rst ? 2'b00 : n1418;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n1450 = rst ? 2'b00 : n1421;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n1451 = current_byte[5:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n1452 = rst ? n1451 : n1424;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n1453 = rst ? byte_reg : n1426;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n1455 = rst ? 1'b0 : rmii_crs_dv;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n1457 = rst ? 1'b1 : n1431;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n1459 = rst ? 1'b0 : n1435;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n1460 = rst ? fcs_bad : n1439;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n1476 = n1289[7:6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n1477 = {n1476, n1485};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n1478 <= n1442;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n1479 <= n1444;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n1480 <= n1446;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n1481 <= 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n1482 <= n1448;
  initial
    n1482 = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n1483 <= n1450;
  initial
    n1483 = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n1484 = n1289[5:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n1485 <= n1452;
  initial
    n1485 = n1289[5:0];
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n1486 <= n1453;
  initial
    n1486 = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n1487 <= n1455;
  initial
    n1487 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n1488 <= n1457;
  initial
    n1488 = 1'b1;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n1489 <= n1459;
  initial
    n1489 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n1490 <= n1460;
  initial
    n1490 = 1'b0;
endmodule
