// DO NOT EDIT. Regenerate with synth/convert_vhdl.sh; see notes/conversion.md.
// Generated from legacy/rtl/udp_tx_core.vhd,
// by `ghdl --synth --std=08 --latches --out=verilog top_system`, which converts
// the whole hierarchy in one pass so the top's generic values are applied.
// Source: UATR_TDM commit c1fc108c68fad7cef11b884a3e889c5dd4281cc6, vendored in legacy/rtl.
// GHDL 6.0.0 (mcode). Module names are the VHDL entity names; GHDL's
// architecture/generic suffixes are stripped.

module udp_tx_core
  (input  clk_50m,
   input  rst,
   input  [47:0] fpga_mac,
   input  [31:0] fpga_ip,
   input  [47:0] pc_mac,
   input  [31:0] pc_ip,
   input  [15:0] udp_port,
   input  packet_ready,
   output fifo_rd_en,
   input  [7:0] fifo_rd_data,
   output tx_start,
   output [7:0] tx_data,
   input  tx_ready);
  reg sync_ready_1;
  reg sync_ready_2;
  reg sync_ready_3;
  reg trigger;
  reg state;
  reg [8:0] byte_cnt;
  reg tx_req;
  wire [7:0] next_byte;
  wire [15:0] ip_checksum;
  wire [15:0] n1382;
  wire [31:0] n1384;
  wire [31:0] n1385;
  wire [15:0] n1387;
  wire [31:0] n1388;
  wire [31:0] n1389;
  wire [15:0] n1390;
  wire [31:0] n1391;
  wire [31:0] n1392;
  wire [15:0] n1393;
  wire [31:0] n1394;
  wire [31:0] n1395;
  wire [31:0] n1397;
  wire [31:0] n1399;
  wire [31:0] n1400;
  wire [31:0] n1402;
  wire [31:0] n1404;
  wire [31:0] n1405;
  wire [15:0] n1406;
  wire [15:0] n1407;
  wire n1411;
  wire n1414;
  wire [7:0] n1422;
  wire n1424;
  wire [7:0] n1425;
  wire n1427;
  wire [7:0] n1428;
  wire n1430;
  wire [7:0] n1431;
  wire n1433;
  wire [7:0] n1434;
  wire n1436;
  wire [7:0] n1437;
  wire n1439;
  wire [7:0] n1440;
  wire n1442;
  wire [7:0] n1443;
  wire n1445;
  wire [7:0] n1446;
  wire n1448;
  wire [7:0] n1449;
  wire n1451;
  wire [7:0] n1452;
  wire n1454;
  wire [7:0] n1455;
  wire n1457;
  wire n1459;
  wire n1461;
  wire n1463;
  wire n1465;
  wire n1467;
  wire n1469;
  wire n1471;
  wire n1473;
  wire n1475;
  wire n1477;
  wire n1479;
  wire n1481;
  wire [7:0] n1482;
  wire n1484;
  wire [7:0] n1485;
  wire n1487;
  wire [7:0] n1488;
  wire n1490;
  wire [7:0] n1491;
  wire n1493;
  wire [7:0] n1494;
  wire n1496;
  wire [7:0] n1497;
  wire n1499;
  wire [7:0] n1500;
  wire n1502;
  wire [7:0] n1503;
  wire n1505;
  wire [7:0] n1506;
  wire n1508;
  wire [7:0] n1509;
  wire n1511;
  wire [7:0] n1512;
  wire n1514;
  wire [7:0] n1515;
  wire n1517;
  wire [7:0] n1518;
  wire n1520;
  wire [7:0] n1521;
  wire n1523;
  wire n1525;
  wire n1527;
  wire n1529;
  wire n1531;
  wire [41:0] n1532;
  reg [7:0] n1549;
  wire [7:0] n1554;
  wire n1556;
  wire [8:0] n1558;
  wire n1560;
  wire n1562;
  wire [31:0] n1563;
  wire n1565;
  wire [31:0] n1566;
  wire [31:0] n1568;
  wire [8:0] n1569;
  wire [31:0] n1570;
  wire n1572;
  wire [31:0] n1573;
  wire n1575;
  wire n1576;
  wire n1579;
  wire n1581;
  wire [7:0] n1582;
  wire n1584;
  wire [8:0] n1586;
  wire n1588;
  wire n1590;
  wire [7:0] n1591;
  wire n1592;
  wire [8:0] n1593;
  wire n1594;
  wire n1596;
  wire [1:0] n1597;
  reg n1600;
  reg [7:0] n1603;
  reg n1605;
  reg [8:0] n1607;
  reg n1609;
  reg n1626;
  reg [7:0] n1627;
  reg n1628;
  reg n1629;
  reg n1630;
  reg n1631;
  reg n1632;
  reg [8:0] n1633;
  reg n1634;
  assign fifo_rd_en = n1626; //(module output)
  assign tx_start = tx_req; //(module output)
  assign tx_data = n1627; //(module output)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:42:12 */
  always @*
    sync_ready_1 = n1628; // (isignal)
  initial
    sync_ready_1 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:43:12 */
  always @*
    sync_ready_2 = n1629; // (isignal)
  initial
    sync_ready_2 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:44:12 */
  always @*
    sync_ready_3 = n1630; // (isignal)
  initial
    sync_ready_3 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:45:12 */
  always @*
    trigger = n1631; // (isignal)
  initial
    trigger = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:48:12 */
  always @*
    state = n1632; // (isignal)
  initial
    state = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:59:12 */
  always @*
    byte_cnt = n1633; // (isignal)
  initial
    byte_cnt = 9'b000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:60:12 */
  always @*
    tx_req = n1634; // (isignal)
  initial
    tx_req = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:61:12 */
  assign next_byte = n1549; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:83:12 */
  assign ip_checksum = n1407; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:44:30 */
  assign n1382 = fpga_ip[31:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:44:16 */
  assign n1384 = {16'b0, n1382};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:44:16 */
  assign n1385 = 32'b00000000000000001100011011000111 + n1384;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:45:30 */
  assign n1387 = fpga_ip[15:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:45:16 */
  assign n1388 = {16'b0, n1387};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:45:16 */
  assign n1389 = n1385 + n1388;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:46:30 */
  assign n1390 = pc_ip[31:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:46:16 */
  assign n1391 = {16'b0, n1390};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:46:16 */
  assign n1392 = n1389 + n1391;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:47:30 */
  assign n1393 = pc_ip[15:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:47:16 */
  assign n1394 = {16'b0, n1393};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:47:16 */
  assign n1395 = n1392 + n1394;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:52:17 */
  assign n1397 = n1395 & 32'b00000000000000001111111111111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:52:39 */
  assign n1399 = n1395 >> 32'b00000000000000000000000000010000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:52:34 */
  assign n1400 = n1397 + n1399;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:53:17 */
  assign n1402 = n1400 & 32'b00000000000000001111111111111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:53:39 */
  assign n1404 = n1400 >> 32'b00000000000000000000000000010000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:53:34 */
  assign n1405 = n1402 + n1404;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:55:38 */
  assign n1406 = n1405[15:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:55:33 */
  assign n1407 = ~n1406;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:98:29 */
  assign n1411 = sync_ready_2 != sync_ready_3;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:98:13 */
  assign n1414 = n1411 ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:116:43 */
  assign n1422 = pc_mac[47:40]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:116:13 */
  assign n1424 = byte_cnt == 9'b000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:117:43 */
  assign n1425 = pc_mac[39:32]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:117:13 */
  assign n1427 = byte_cnt == 9'b000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:118:43 */
  assign n1428 = pc_mac[31:24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:118:13 */
  assign n1430 = byte_cnt == 9'b000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:119:43 */
  assign n1431 = pc_mac[23:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:119:13 */
  assign n1433 = byte_cnt == 9'b000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:120:43 */
  assign n1434 = pc_mac[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:120:13 */
  assign n1436 = byte_cnt == 9'b000000100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:121:43 */
  assign n1437 = pc_mac[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:121:13 */
  assign n1439 = byte_cnt == 9'b000000101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:122:45 */
  assign n1440 = fpga_mac[47:40]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:122:13 */
  assign n1442 = byte_cnt == 9'b000000110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:123:45 */
  assign n1443 = fpga_mac[39:32]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:123:13 */
  assign n1445 = byte_cnt == 9'b000000111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:124:45 */
  assign n1446 = fpga_mac[31:24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:124:13 */
  assign n1448 = byte_cnt == 9'b000001000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:125:45 */
  assign n1449 = fpga_mac[23:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:125:13 */
  assign n1451 = byte_cnt == 9'b000001001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:126:45 */
  assign n1452 = fpga_mac[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:126:13 */
  assign n1454 = byte_cnt == 9'b000001010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:127:45 */
  assign n1455 = fpga_mac[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:127:13 */
  assign n1457 = byte_cnt == 9'b000001011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:128:13 */
  assign n1459 = byte_cnt == 9'b000001100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:129:13 */
  assign n1461 = byte_cnt == 9'b000001101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:132:13 */
  assign n1463 = byte_cnt == 9'b000001110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:133:13 */
  assign n1465 = byte_cnt == 9'b000001111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:134:13 */
  assign n1467 = byte_cnt == 9'b000010000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:135:13 */
  assign n1469 = byte_cnt == 9'b000010001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:136:13 */
  assign n1471 = byte_cnt == 9'b000010010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:137:13 */
  assign n1473 = byte_cnt == 9'b000010011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:138:13 */
  assign n1475 = byte_cnt == 9'b000010100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:139:13 */
  assign n1477 = byte_cnt == 9'b000010101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:140:13 */
  assign n1479 = byte_cnt == 9'b000010110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:141:13 */
  assign n1481 = byte_cnt == 9'b000010111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:142:48 */
  assign n1482 = ip_checksum[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:142:13 */
  assign n1484 = byte_cnt == 9'b000011000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:143:48 */
  assign n1485 = ip_checksum[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:143:13 */
  assign n1487 = byte_cnt == 9'b000011001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:144:44 */
  assign n1488 = fpga_ip[31:24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:144:13 */
  assign n1490 = byte_cnt == 9'b000011010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:145:44 */
  assign n1491 = fpga_ip[23:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:145:13 */
  assign n1493 = byte_cnt == 9'b000011011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:146:44 */
  assign n1494 = fpga_ip[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:146:13 */
  assign n1496 = byte_cnt == 9'b000011100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:147:44 */
  assign n1497 = fpga_ip[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:147:13 */
  assign n1499 = byte_cnt == 9'b000011101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:148:42 */
  assign n1500 = pc_ip[31:24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:148:13 */
  assign n1502 = byte_cnt == 9'b000011110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:149:42 */
  assign n1503 = pc_ip[23:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:149:13 */
  assign n1505 = byte_cnt == 9'b000011111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:150:42 */
  assign n1506 = pc_ip[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:150:13 */
  assign n1508 = byte_cnt == 9'b000100000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:151:42 */
  assign n1509 = pc_ip[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:151:13 */
  assign n1511 = byte_cnt == 9'b000100001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:154:45 */
  assign n1512 = udp_port[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:154:13 */
  assign n1514 = byte_cnt == 9'b000100010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:155:45 */
  assign n1515 = udp_port[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:155:13 */
  assign n1517 = byte_cnt == 9'b000100011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:156:45 */
  assign n1518 = udp_port[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:156:13 */
  assign n1520 = byte_cnt == 9'b000100100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:157:45 */
  assign n1521 = udp_port[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:157:13 */
  assign n1523 = byte_cnt == 9'b000100101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:158:13 */
  assign n1525 = byte_cnt == 9'b000100110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:159:13 */
  assign n1527 = byte_cnt == 9'b000100111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:160:13 */
  assign n1529 = byte_cnt == 9'b000101000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:161:13 */
  assign n1531 = byte_cnt == 9'b000101001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:114:9 */
  assign n1532 = {n1531, n1529, n1527, n1525, n1523, n1520, n1517, n1514, n1511, n1508, n1505, n1502, n1499, n1496, n1493, n1490, n1487, n1484, n1481, n1479, n1477, n1475, n1473, n1471, n1469, n1467, n1465, n1463, n1461, n1459, n1457, n1454, n1451, n1448, n1445, n1442, n1439, n1436, n1433, n1430, n1427, n1424};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:114:9 */
  always @*
    case (n1532)
      42'b100000000000000000000000000000000000000000: n1549 = 8'b00000000;
      42'b010000000000000000000000000000000000000000: n1549 = 8'b00000000;
      42'b001000000000000000000000000000000000000000: n1549 = 8'b10100010;
      42'b000100000000000000000000000000000000000000: n1549 = 8'b00000001;
      42'b000010000000000000000000000000000000000000: n1549 = n1521;
      42'b000001000000000000000000000000000000000000: n1549 = n1518;
      42'b000000100000000000000000000000000000000000: n1549 = n1515;
      42'b000000010000000000000000000000000000000000: n1549 = n1512;
      42'b000000001000000000000000000000000000000000: n1549 = n1509;
      42'b000000000100000000000000000000000000000000: n1549 = n1506;
      42'b000000000010000000000000000000000000000000: n1549 = n1503;
      42'b000000000001000000000000000000000000000000: n1549 = n1500;
      42'b000000000000100000000000000000000000000000: n1549 = n1497;
      42'b000000000000010000000000000000000000000000: n1549 = n1494;
      42'b000000000000001000000000000000000000000000: n1549 = n1491;
      42'b000000000000000100000000000000000000000000: n1549 = n1488;
      42'b000000000000000010000000000000000000000000: n1549 = n1485;
      42'b000000000000000001000000000000000000000000: n1549 = n1482;
      42'b000000000000000000100000000000000000000000: n1549 = 8'b00010001;
      42'b000000000000000000010000000000000000000000: n1549 = 8'b01000000;
      42'b000000000000000000001000000000000000000000: n1549 = 8'b00000000;
      42'b000000000000000000000100000000000000000000: n1549 = 8'b01000000;
      42'b000000000000000000000010000000000000000000: n1549 = 8'b00000000;
      42'b000000000000000000000001000000000000000000: n1549 = 8'b00000000;
      42'b000000000000000000000000100000000000000000: n1549 = 8'b10110110;
      42'b000000000000000000000000010000000000000000: n1549 = 8'b00000001;
      42'b000000000000000000000000001000000000000000: n1549 = 8'b00000000;
      42'b000000000000000000000000000100000000000000: n1549 = 8'b01000101;
      42'b000000000000000000000000000010000000000000: n1549 = 8'b00000000;
      42'b000000000000000000000000000001000000000000: n1549 = 8'b00001000;
      42'b000000000000000000000000000000100000000000: n1549 = n1455;
      42'b000000000000000000000000000000010000000000: n1549 = n1452;
      42'b000000000000000000000000000000001000000000: n1549 = n1449;
      42'b000000000000000000000000000000000100000000: n1549 = n1446;
      42'b000000000000000000000000000000000010000000: n1549 = n1443;
      42'b000000000000000000000000000000000001000000: n1549 = n1440;
      42'b000000000000000000000000000000000000100000: n1549 = n1437;
      42'b000000000000000000000000000000000000010000: n1549 = n1434;
      42'b000000000000000000000000000000000000001000: n1549 = n1431;
      42'b000000000000000000000000000000000000000100: n1549 = n1428;
      42'b000000000000000000000000000000000000000010: n1549 = n1425;
      42'b000000000000000000000000000000000000000001: n1549 = n1422;
      default: n1549 = fifo_rd_data;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:187:21 */
  assign n1554 = trigger ? next_byte : n1627;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:187:21 */
  assign n1556 = trigger ? 1'b1 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:187:21 */
  assign n1558 = trigger ? 9'b000000001 : byte_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:187:21 */
  assign n1560 = trigger ? 1'b1 : tx_req;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:186:17 */
  assign n1562 = state == 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:200:37 */
  assign n1563 = {23'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:200:37 */
  assign n1565 = n1563 == 32'b00000000000000000000000111000100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:209:50 */
  assign n1566 = {23'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:209:50 */
  assign n1568 = n1566 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:209:41 */
  assign n1569 = n1568[8:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:215:41 */
  assign n1570 = {23'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:215:41 */
  assign n1572 = $signed(n1570) >= $signed(32'b00000000000000000000000000101001);
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:215:71 */
  assign n1573 = {23'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:215:71 */
  assign n1575 = $signed(n1573) <= $signed(32'b00000000000000000000000111000010);
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:215:58 */
  assign n1576 = n1575 & n1572;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:215:29 */
  assign n1579 = n1576 ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:200:25 */
  assign n1581 = n1565 ? 1'b0 : n1579;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:200:25 */
  assign n1582 = n1565 ? n1627 : next_byte;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:199:21 */
  assign n1584 = n1592 ? 1'b0 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:200:25 */
  assign n1586 = n1565 ? 9'b000000000 : n1569;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:199:21 */
  assign n1588 = n1594 ? 1'b0 : tx_req;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:199:21 */
  assign n1590 = tx_ready ? n1581 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:199:21 */
  assign n1591 = tx_ready ? n1582 : n1627;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:199:21 */
  assign n1592 = n1565 & tx_ready;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:199:21 */
  assign n1593 = tx_ready ? n1586 : byte_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:199:21 */
  assign n1594 = n1565 & tx_ready;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:198:17 */
  assign n1596 = state == 1'b1;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:185:13 */
  assign n1597 = {n1596, n1562};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:185:13 */
  always @*
    case (n1597)
      2'b10: n1600 = n1590;
      2'b01: n1600 = 1'b0;
      default: n1600 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:185:13 */
  always @*
    case (n1597)
      2'b10: n1603 = n1591;
      2'b01: n1603 = n1554;
      default: n1603 = 8'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:185:13 */
  always @*
    case (n1597)
      2'b10: n1605 = n1584;
      2'b01: n1605 = n1556;
      default: n1605 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:185:13 */
  always @*
    case (n1597)
      2'b10: n1607 = n1593;
      2'b01: n1607 = n1558;
      default: n1607 = 9'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:185:13 */
  always @*
    case (n1597)
      2'b10: n1609 = n1588;
      2'b01: n1609 = n1560;
      default: n1609 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:181:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n1626 <= 1'b0;
    else
      n1626 <= n1600;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:181:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n1627 <= 8'b00000000;
    else
      n1627 <= n1603;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:92:9 */
  always @(posedge clk_50m)
    n1628 <= packet_ready;
  initial
    n1628 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:92:9 */
  always @(posedge clk_50m)
    n1629 <= sync_ready_1;
  initial
    n1629 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:92:9 */
  always @(posedge clk_50m)
    n1630 <= sync_ready_2;
  initial
    n1630 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:92:9 */
  always @(posedge clk_50m)
    n1631 <= n1414;
  initial
    n1631 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:181:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n1632 <= 1'b0;
    else
      n1632 <= n1605;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:181:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n1633 <= 9'b000000000;
    else
      n1633 <= n1607;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:181:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n1634 <= 1'b0;
    else
      n1634 <= n1609;
endmodule
