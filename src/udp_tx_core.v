// DO NOT EDIT. Regenerate with synth/convert_vhdl.sh; see notes/conversion.md.
// Generated from legacy/rtl/udp_tx_core.vhd with patches/0008 applied,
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
  reg [9:0] byte_cnt;
  reg tx_req;
  wire [7:0] next_byte;
  wire [15:0] ip_checksum;
  wire [15:0] n1507;
  wire [31:0] n1509;
  wire [31:0] n1510;
  wire [15:0] n1512;
  wire [31:0] n1513;
  wire [31:0] n1514;
  wire [15:0] n1515;
  wire [31:0] n1516;
  wire [31:0] n1517;
  wire [15:0] n1518;
  wire [31:0] n1519;
  wire [31:0] n1520;
  wire [31:0] n1522;
  wire [31:0] n1524;
  wire [31:0] n1525;
  wire [31:0] n1527;
  wire [31:0] n1529;
  wire [31:0] n1530;
  wire [15:0] n1531;
  wire [15:0] n1532;
  wire n1536;
  wire n1539;
  wire [7:0] n1547;
  wire n1549;
  wire [7:0] n1550;
  wire n1552;
  wire [7:0] n1553;
  wire n1555;
  wire [7:0] n1556;
  wire n1558;
  wire [7:0] n1559;
  wire n1561;
  wire [7:0] n1562;
  wire n1564;
  wire [7:0] n1565;
  wire n1567;
  wire [7:0] n1568;
  wire n1570;
  wire [7:0] n1571;
  wire n1573;
  wire [7:0] n1574;
  wire n1576;
  wire [7:0] n1577;
  wire n1579;
  wire [7:0] n1580;
  wire n1582;
  wire n1584;
  wire n1586;
  wire n1588;
  wire n1590;
  wire n1592;
  wire n1594;
  wire n1596;
  wire n1598;
  wire n1600;
  wire n1602;
  wire n1604;
  wire n1606;
  wire [7:0] n1607;
  wire n1609;
  wire [7:0] n1610;
  wire n1612;
  wire [7:0] n1613;
  wire n1615;
  wire [7:0] n1616;
  wire n1618;
  wire [7:0] n1619;
  wire n1621;
  wire [7:0] n1622;
  wire n1624;
  wire [7:0] n1625;
  wire n1627;
  wire [7:0] n1628;
  wire n1630;
  wire [7:0] n1631;
  wire n1633;
  wire [7:0] n1634;
  wire n1636;
  wire [7:0] n1637;
  wire n1639;
  wire [7:0] n1640;
  wire n1642;
  wire [7:0] n1643;
  wire n1645;
  wire [7:0] n1646;
  wire n1648;
  wire n1650;
  wire n1652;
  wire n1654;
  wire n1656;
  wire [41:0] n1657;
  reg [7:0] n1674;
  wire [7:0] n1679;
  wire n1681;
  wire [9:0] n1683;
  wire n1685;
  wire n1687;
  wire [31:0] n1688;
  wire n1690;
  wire [31:0] n1691;
  wire [31:0] n1693;
  wire [9:0] n1694;
  wire [31:0] n1695;
  wire n1697;
  wire [31:0] n1698;
  wire n1700;
  wire n1701;
  wire n1704;
  wire n1706;
  wire [7:0] n1707;
  wire n1709;
  wire [9:0] n1711;
  wire n1713;
  wire n1715;
  wire [7:0] n1716;
  wire n1717;
  wire [9:0] n1718;
  wire n1719;
  wire n1721;
  wire [1:0] n1722;
  reg n1725;
  reg [7:0] n1728;
  reg n1730;
  reg [9:0] n1732;
  reg n1734;
  reg n1751;
  reg [7:0] n1752;
  reg n1753;
  reg n1754;
  reg n1755;
  reg n1756;
  reg n1757;
  reg [9:0] n1758;
  reg n1759;
  assign fifo_rd_en = n1751; //(module output)
  assign tx_start = tx_req; //(module output)
  assign tx_data = n1752; //(module output)
  /*# udp_tx_core.vhd:49:12 */
  always @*
    sync_ready_1 = n1753; // (isignal)
  initial
    sync_ready_1 = 1'b0;
  /*# udp_tx_core.vhd:50:12 */
  always @*
    sync_ready_2 = n1754; // (isignal)
  initial
    sync_ready_2 = 1'b0;
  /*# udp_tx_core.vhd:51:12 */
  always @*
    sync_ready_3 = n1755; // (isignal)
  initial
    sync_ready_3 = 1'b0;
  /*# udp_tx_core.vhd:52:12 */
  always @*
    trigger = n1756; // (isignal)
  initial
    trigger = 1'b0;
  /*# udp_tx_core.vhd:55:12 */
  always @*
    state = n1757; // (isignal)
  initial
    state = 1'b0;
  /*# udp_tx_core.vhd:66:12 */
  always @*
    byte_cnt = n1758; // (isignal)
  initial
    byte_cnt = 10'b0000000000;
  /*# udp_tx_core.vhd:67:12 */
  always @*
    tx_req = n1759; // (isignal)
  initial
    tx_req = 1'b0;
  /*# udp_tx_core.vhd:68:12 */
  assign next_byte = n1674; // (signal)
  /*# udp_tx_core.vhd:90:12 */
  assign ip_checksum = n1532; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:44:30 */
  assign n1507 = fpga_ip[31:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:44:16 */
  assign n1509 = {16'b0, n1507};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:44:16 */
  assign n1510 = 32'b00000000000000001100011110000111 + n1509;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:45:30 */
  assign n1512 = fpga_ip[15:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:45:16 */
  assign n1513 = {16'b0, n1512};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:45:16 */
  assign n1514 = n1510 + n1513;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:46:30 */
  assign n1515 = pc_ip[31:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:46:16 */
  assign n1516 = {16'b0, n1515};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:46:16 */
  assign n1517 = n1514 + n1516;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:47:30 */
  assign n1518 = pc_ip[15:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:47:16 */
  assign n1519 = {16'b0, n1518};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:47:16 */
  assign n1520 = n1517 + n1519;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:52:17 */
  assign n1522 = n1520 & 32'b00000000000000001111111111111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:52:39 */
  assign n1524 = n1520 >> 32'b00000000000000000000000000010000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:52:34 */
  assign n1525 = n1522 + n1524;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:53:17 */
  assign n1527 = n1525 & 32'b00000000000000001111111111111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:53:39 */
  assign n1529 = n1525 >> 32'b00000000000000000000000000010000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:53:34 */
  assign n1530 = n1527 + n1529;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:55:38 */
  assign n1531 = n1530[15:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:55:33 */
  assign n1532 = ~n1531;
  /*# udp_tx_core.vhd:105:29 */
  assign n1536 = sync_ready_2 != sync_ready_3;
  /*# udp_tx_core.vhd:105:13 */
  assign n1539 = n1536 ? 1'b1 : 1'b0;
  /*# udp_tx_core.vhd:123:43 */
  assign n1547 = pc_mac[47:40]; // extract
  /*# udp_tx_core.vhd:123:13 */
  assign n1549 = byte_cnt == 10'b0000000000;
  /*# udp_tx_core.vhd:124:43 */
  assign n1550 = pc_mac[39:32]; // extract
  /*# udp_tx_core.vhd:124:13 */
  assign n1552 = byte_cnt == 10'b0000000001;
  /*# udp_tx_core.vhd:125:43 */
  assign n1553 = pc_mac[31:24]; // extract
  /*# udp_tx_core.vhd:125:13 */
  assign n1555 = byte_cnt == 10'b0000000010;
  /*# udp_tx_core.vhd:126:43 */
  assign n1556 = pc_mac[23:16]; // extract
  /*# udp_tx_core.vhd:126:13 */
  assign n1558 = byte_cnt == 10'b0000000011;
  /*# udp_tx_core.vhd:127:43 */
  assign n1559 = pc_mac[15:8]; // extract
  /*# udp_tx_core.vhd:127:13 */
  assign n1561 = byte_cnt == 10'b0000000100;
  /*# udp_tx_core.vhd:128:43 */
  assign n1562 = pc_mac[7:0]; // extract
  /*# udp_tx_core.vhd:128:13 */
  assign n1564 = byte_cnt == 10'b0000000101;
  /*# udp_tx_core.vhd:129:45 */
  assign n1565 = fpga_mac[47:40]; // extract
  /*# udp_tx_core.vhd:129:13 */
  assign n1567 = byte_cnt == 10'b0000000110;
  /*# udp_tx_core.vhd:130:45 */
  assign n1568 = fpga_mac[39:32]; // extract
  /*# udp_tx_core.vhd:130:13 */
  assign n1570 = byte_cnt == 10'b0000000111;
  /*# udp_tx_core.vhd:131:45 */
  assign n1571 = fpga_mac[31:24]; // extract
  /*# udp_tx_core.vhd:131:13 */
  assign n1573 = byte_cnt == 10'b0000001000;
  /*# udp_tx_core.vhd:132:45 */
  assign n1574 = fpga_mac[23:16]; // extract
  /*# udp_tx_core.vhd:132:13 */
  assign n1576 = byte_cnt == 10'b0000001001;
  /*# udp_tx_core.vhd:133:45 */
  assign n1577 = fpga_mac[15:8]; // extract
  /*# udp_tx_core.vhd:133:13 */
  assign n1579 = byte_cnt == 10'b0000001010;
  /*# udp_tx_core.vhd:134:45 */
  assign n1580 = fpga_mac[7:0]; // extract
  /*# udp_tx_core.vhd:134:13 */
  assign n1582 = byte_cnt == 10'b0000001011;
  /*# udp_tx_core.vhd:135:13 */
  assign n1584 = byte_cnt == 10'b0000001100;
  /*# udp_tx_core.vhd:136:13 */
  assign n1586 = byte_cnt == 10'b0000001101;
  /*# udp_tx_core.vhd:139:13 */
  assign n1588 = byte_cnt == 10'b0000001110;
  /*# udp_tx_core.vhd:140:13 */
  assign n1590 = byte_cnt == 10'b0000001111;
  /*# udp_tx_core.vhd:141:13 */
  assign n1592 = byte_cnt == 10'b0000010000;
  /*# udp_tx_core.vhd:142:13 */
  assign n1594 = byte_cnt == 10'b0000010001;
  /*# udp_tx_core.vhd:143:13 */
  assign n1596 = byte_cnt == 10'b0000010010;
  /*# udp_tx_core.vhd:144:13 */
  assign n1598 = byte_cnt == 10'b0000010011;
  /*# udp_tx_core.vhd:145:13 */
  assign n1600 = byte_cnt == 10'b0000010100;
  /*# udp_tx_core.vhd:146:13 */
  assign n1602 = byte_cnt == 10'b0000010101;
  /*# udp_tx_core.vhd:147:13 */
  assign n1604 = byte_cnt == 10'b0000010110;
  /*# udp_tx_core.vhd:148:13 */
  assign n1606 = byte_cnt == 10'b0000010111;
  /*# udp_tx_core.vhd:149:48 */
  assign n1607 = ip_checksum[15:8]; // extract
  /*# udp_tx_core.vhd:149:13 */
  assign n1609 = byte_cnt == 10'b0000011000;
  /*# udp_tx_core.vhd:150:48 */
  assign n1610 = ip_checksum[7:0]; // extract
  /*# udp_tx_core.vhd:150:13 */
  assign n1612 = byte_cnt == 10'b0000011001;
  /*# udp_tx_core.vhd:151:44 */
  assign n1613 = fpga_ip[31:24]; // extract
  /*# udp_tx_core.vhd:151:13 */
  assign n1615 = byte_cnt == 10'b0000011010;
  /*# udp_tx_core.vhd:152:44 */
  assign n1616 = fpga_ip[23:16]; // extract
  /*# udp_tx_core.vhd:152:13 */
  assign n1618 = byte_cnt == 10'b0000011011;
  /*# udp_tx_core.vhd:153:44 */
  assign n1619 = fpga_ip[15:8]; // extract
  /*# udp_tx_core.vhd:153:13 */
  assign n1621 = byte_cnt == 10'b0000011100;
  /*# udp_tx_core.vhd:154:44 */
  assign n1622 = fpga_ip[7:0]; // extract
  /*# udp_tx_core.vhd:154:13 */
  assign n1624 = byte_cnt == 10'b0000011101;
  /*# udp_tx_core.vhd:155:42 */
  assign n1625 = pc_ip[31:24]; // extract
  /*# udp_tx_core.vhd:155:13 */
  assign n1627 = byte_cnt == 10'b0000011110;
  /*# udp_tx_core.vhd:156:42 */
  assign n1628 = pc_ip[23:16]; // extract
  /*# udp_tx_core.vhd:156:13 */
  assign n1630 = byte_cnt == 10'b0000011111;
  /*# udp_tx_core.vhd:157:42 */
  assign n1631 = pc_ip[15:8]; // extract
  /*# udp_tx_core.vhd:157:13 */
  assign n1633 = byte_cnt == 10'b0000100000;
  /*# udp_tx_core.vhd:158:42 */
  assign n1634 = pc_ip[7:0]; // extract
  /*# udp_tx_core.vhd:158:13 */
  assign n1636 = byte_cnt == 10'b0000100001;
  /*# udp_tx_core.vhd:161:45 */
  assign n1637 = udp_port[15:8]; // extract
  /*# udp_tx_core.vhd:161:13 */
  assign n1639 = byte_cnt == 10'b0000100010;
  /*# udp_tx_core.vhd:162:45 */
  assign n1640 = udp_port[7:0]; // extract
  /*# udp_tx_core.vhd:162:13 */
  assign n1642 = byte_cnt == 10'b0000100011;
  /*# udp_tx_core.vhd:163:45 */
  assign n1643 = udp_port[15:8]; // extract
  /*# udp_tx_core.vhd:163:13 */
  assign n1645 = byte_cnt == 10'b0000100100;
  /*# udp_tx_core.vhd:164:45 */
  assign n1646 = udp_port[7:0]; // extract
  /*# udp_tx_core.vhd:164:13 */
  assign n1648 = byte_cnt == 10'b0000100101;
  /*# udp_tx_core.vhd:165:13 */
  assign n1650 = byte_cnt == 10'b0000100110;
  /*# udp_tx_core.vhd:166:13 */
  assign n1652 = byte_cnt == 10'b0000100111;
  /*# udp_tx_core.vhd:167:13 */
  assign n1654 = byte_cnt == 10'b0000101000;
  /*# udp_tx_core.vhd:168:13 */
  assign n1656 = byte_cnt == 10'b0000101001;
  /*# udp_tx_core.vhd:121:9 */
  assign n1657 = {n1656, n1654, n1652, n1650, n1648, n1645, n1642, n1639, n1636, n1633, n1630, n1627, n1624, n1621, n1618, n1615, n1612, n1609, n1606, n1604, n1602, n1600, n1598, n1596, n1594, n1592, n1590, n1588, n1586, n1584, n1582, n1579, n1576, n1573, n1570, n1567, n1564, n1561, n1558, n1555, n1552, n1549};
  /*# udp_tx_core.vhd:121:9 */
  always @*
    case (n1657)
      42'b100000000000000000000000000000000000000000: n1674 = 8'b00000000;
      42'b010000000000000000000000000000000000000000: n1674 = 8'b00000000;
      42'b001000000000000000000000000000000000000000: n1674 = 8'b01100010;
      42'b000100000000000000000000000000000000000000: n1674 = 8'b00000010;
      42'b000010000000000000000000000000000000000000: n1674 = n1646;
      42'b000001000000000000000000000000000000000000: n1674 = n1643;
      42'b000000100000000000000000000000000000000000: n1674 = n1640;
      42'b000000010000000000000000000000000000000000: n1674 = n1637;
      42'b000000001000000000000000000000000000000000: n1674 = n1634;
      42'b000000000100000000000000000000000000000000: n1674 = n1631;
      42'b000000000010000000000000000000000000000000: n1674 = n1628;
      42'b000000000001000000000000000000000000000000: n1674 = n1625;
      42'b000000000000100000000000000000000000000000: n1674 = n1622;
      42'b000000000000010000000000000000000000000000: n1674 = n1619;
      42'b000000000000001000000000000000000000000000: n1674 = n1616;
      42'b000000000000000100000000000000000000000000: n1674 = n1613;
      42'b000000000000000010000000000000000000000000: n1674 = n1610;
      42'b000000000000000001000000000000000000000000: n1674 = n1607;
      42'b000000000000000000100000000000000000000000: n1674 = 8'b00010001;
      42'b000000000000000000010000000000000000000000: n1674 = 8'b01000000;
      42'b000000000000000000001000000000000000000000: n1674 = 8'b00000000;
      42'b000000000000000000000100000000000000000000: n1674 = 8'b01000000;
      42'b000000000000000000000010000000000000000000: n1674 = 8'b00000000;
      42'b000000000000000000000001000000000000000000: n1674 = 8'b00000000;
      42'b000000000000000000000000100000000000000000: n1674 = 8'b01110110;
      42'b000000000000000000000000010000000000000000: n1674 = 8'b00000010;
      42'b000000000000000000000000001000000000000000: n1674 = 8'b00000000;
      42'b000000000000000000000000000100000000000000: n1674 = 8'b01000101;
      42'b000000000000000000000000000010000000000000: n1674 = 8'b00000000;
      42'b000000000000000000000000000001000000000000: n1674 = 8'b00001000;
      42'b000000000000000000000000000000100000000000: n1674 = n1580;
      42'b000000000000000000000000000000010000000000: n1674 = n1577;
      42'b000000000000000000000000000000001000000000: n1674 = n1574;
      42'b000000000000000000000000000000000100000000: n1674 = n1571;
      42'b000000000000000000000000000000000010000000: n1674 = n1568;
      42'b000000000000000000000000000000000001000000: n1674 = n1565;
      42'b000000000000000000000000000000000000100000: n1674 = n1562;
      42'b000000000000000000000000000000000000010000: n1674 = n1559;
      42'b000000000000000000000000000000000000001000: n1674 = n1556;
      42'b000000000000000000000000000000000000000100: n1674 = n1553;
      42'b000000000000000000000000000000000000000010: n1674 = n1550;
      42'b000000000000000000000000000000000000000001: n1674 = n1547;
      default: n1674 = fifo_rd_data;
    endcase
  /*# udp_tx_core.vhd:194:21 */
  assign n1679 = trigger ? next_byte : n1752;
  /*# udp_tx_core.vhd:194:21 */
  assign n1681 = trigger ? 1'b1 : state;
  /*# udp_tx_core.vhd:194:21 */
  assign n1683 = trigger ? 10'b0000000001 : byte_cnt;
  /*# udp_tx_core.vhd:194:21 */
  assign n1685 = trigger ? 1'b1 : tx_req;
  /*# udp_tx_core.vhd:193:17 */
  assign n1687 = state == 1'b0;
  /*# udp_tx_core.vhd:207:37 */
  assign n1688 = {22'b0, byte_cnt};  // uext
  /*# udp_tx_core.vhd:207:37 */
  assign n1690 = n1688 == 32'b00000000000000000000001010000100;
  /*# udp_tx_core.vhd:216:50 */
  assign n1691 = {22'b0, byte_cnt};  // uext
  /*# udp_tx_core.vhd:216:50 */
  assign n1693 = n1691 + 32'b00000000000000000000000000000001;
  /*# udp_tx_core.vhd:216:41 */
  assign n1694 = n1693[9:0];  // trunc
  /*# udp_tx_core.vhd:222:41 */
  assign n1695 = {22'b0, byte_cnt};  // uext
  /*# udp_tx_core.vhd:222:41 */
  assign n1697 = $signed(n1695) >= $signed(32'b00000000000000000000000000101001);
  /*# udp_tx_core.vhd:222:71 */
  assign n1698 = {22'b0, byte_cnt};  // uext
  /*# udp_tx_core.vhd:222:71 */
  assign n1700 = $signed(n1698) <= $signed(32'b00000000000000000000001010000010);
  /*# udp_tx_core.vhd:222:58 */
  assign n1701 = n1700 & n1697;
  /*# udp_tx_core.vhd:222:29 */
  assign n1704 = n1701 ? 1'b1 : 1'b0;
  /*# udp_tx_core.vhd:207:25 */
  assign n1706 = n1690 ? 1'b0 : n1704;
  /*# udp_tx_core.vhd:207:25 */
  assign n1707 = n1690 ? n1752 : next_byte;
  /*# udp_tx_core.vhd:206:21 */
  assign n1709 = n1717 ? 1'b0 : state;
  /*# udp_tx_core.vhd:207:25 */
  assign n1711 = n1690 ? 10'b0000000000 : n1694;
  /*# udp_tx_core.vhd:206:21 */
  assign n1713 = n1719 ? 1'b0 : tx_req;
  /*# udp_tx_core.vhd:206:21 */
  assign n1715 = tx_ready ? n1706 : 1'b0;
  /*# udp_tx_core.vhd:206:21 */
  assign n1716 = tx_ready ? n1707 : n1752;
  /*# udp_tx_core.vhd:206:21 */
  assign n1717 = n1690 & tx_ready;
  /*# udp_tx_core.vhd:206:21 */
  assign n1718 = tx_ready ? n1711 : byte_cnt;
  /*# udp_tx_core.vhd:206:21 */
  assign n1719 = n1690 & tx_ready;
  /*# udp_tx_core.vhd:205:17 */
  assign n1721 = state == 1'b1;
  /*# udp_tx_core.vhd:192:13 */
  assign n1722 = {n1721, n1687};
  /*# udp_tx_core.vhd:192:13 */
  always @*
    case (n1722)
      2'b10: n1725 = n1715;
      2'b01: n1725 = 1'b0;
      default: n1725 = 1'bX;
    endcase
  /*# udp_tx_core.vhd:192:13 */
  always @*
    case (n1722)
      2'b10: n1728 = n1716;
      2'b01: n1728 = n1679;
      default: n1728 = 8'bX;
    endcase
  /*# udp_tx_core.vhd:192:13 */
  always @*
    case (n1722)
      2'b10: n1730 = n1709;
      2'b01: n1730 = n1681;
      default: n1730 = 1'bX;
    endcase
  /*# udp_tx_core.vhd:192:13 */
  always @*
    case (n1722)
      2'b10: n1732 = n1718;
      2'b01: n1732 = n1683;
      default: n1732 = 10'bX;
    endcase
  /*# udp_tx_core.vhd:192:13 */
  always @*
    case (n1722)
      2'b10: n1734 = n1713;
      2'b01: n1734 = n1685;
      default: n1734 = 1'bX;
    endcase
  /*# udp_tx_core.vhd:188:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n1751 <= 1'b0;
    else
      n1751 <= n1725;
  /*# udp_tx_core.vhd:188:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n1752 <= 8'b00000000;
    else
      n1752 <= n1728;
  /*# udp_tx_core.vhd:99:9 */
  always @(posedge clk_50m)
    n1753 <= packet_ready;
  initial
    n1753 = 1'b0;
  /*# udp_tx_core.vhd:99:9 */
  always @(posedge clk_50m)
    n1754 <= sync_ready_1;
  initial
    n1754 = 1'b0;
  /*# udp_tx_core.vhd:99:9 */
  always @(posedge clk_50m)
    n1755 <= sync_ready_2;
  initial
    n1755 = 1'b0;
  /*# udp_tx_core.vhd:99:9 */
  always @(posedge clk_50m)
    n1756 <= n1539;
  initial
    n1756 = 1'b0;
  /*# udp_tx_core.vhd:188:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n1757 <= 1'b0;
    else
      n1757 <= n1730;
  /*# udp_tx_core.vhd:188:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n1758 <= 10'b0000000000;
    else
      n1758 <= n1732;
  /*# udp_tx_core.vhd:188:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n1759 <= 1'b0;
    else
      n1759 <= n1734;
endmodule
