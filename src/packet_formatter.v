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
  wire [31:0] n1968;
  wire n1970;
  wire [1:0] n1973;
  wire [1:0] n1974;
  wire [383:0] n1975;
  wire [5:0] n1977;
  wire n1979;
  wire n1981;
  wire n1983;
  wire n1985;
  wire n1987;
  wire [7:0] n1988;
  wire n1990;
  wire [7:0] n1991;
  wire n1993;
  wire [7:0] n1994;
  wire n1996;
  wire [7:0] n1997;
  wire n1999;
  wire n2001;
  wire n2003;
  wire [9:0] n2004;
  reg [7:0] n2010;
  wire [31:0] n2011;
  wire n2013;
  wire [31:0] n2014;
  wire [31:0] n2016;
  wire [5:0] n2017;
  wire [1:0] n2019;
  wire [5:0] n2021;
  wire n2023;
  wire [31:0] n2024;
  wire n2026;
  wire n2028;
  wire n2030;
  wire n2032;
  wire n2034;
  wire n2036;
  wire n2038;
  wire n2040;
  wire [6:0] n2041;
  reg [7:0] n2042;
  wire [31:0] n2043;
  wire n2045;
  wire [7:0] n2047;
  wire [7:0] n2048;
  wire [375:0] n2049;
  wire [383:0] n2051;
  wire [7:0] n2052;
  wire [383:0] n2053;
  wire [7:0] n2054;
  wire [383:0] n2055;
  wire [31:0] n2056;
  wire n2058;
  wire [31:0] n2059;
  wire n2061;
  wire [31:0] n2063;
  wire n2064;
  wire [31:0] n2065;
  wire [31:0] n2067;
  wire [2:0] n2068;
  wire [2:0] n2070;
  wire [31:0] n2071;
  wire n2072;
  wire [31:0] n2073;
  wire [31:0] n2075;
  wire [5:0] n2076;
  wire [1:0] n2078;
  wire [5:0] n2079;
  wire [2:0] n2080;
  wire n2081;
  wire n2082;
  wire n2084;
  wire [2:0] n2085;
  reg n2090;
  reg [7:0] n2093;
  reg [1:0] n2095;
  reg [383:0] n2097;
  reg [5:0] n2099;
  reg [2:0] n2101;
  reg [31:0] n2103;
  reg n2105;
  reg n2130;
  reg [7:0] n2131;
  reg [1:0] n2132;
  wire n2133;
  wire [383:0] n2134;
  reg [383:0] n2135;
  reg [5:0] n2136;
  reg [2:0] n2137;
  reg [31:0] n2138;
  reg n2139;
  assign fifo_wr_en = n2130; //(module output)
  assign fifo_wr_data = n2131; //(module output)
  assign packet_ready = ready_toggle; //(module output)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:39:12 */
  always @*
    state = n2132; // (isignal)
  initial
    state = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:41:12 */
  always @*
    latched_tdm = n2135; // (isignal)
  initial
    latched_tdm = 384'b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:42:12 */
  always @*
    byte_cnt = n2136; // (isignal)
  initial
    byte_cnt = 6'b000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:43:12 */
  always @*
    frame_count = n2137; // (isignal)
  initial
    frame_count = 3'b000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:44:12 */
  always @*
    seq_num = n2138; // (isignal)
  initial
    seq_num = 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:47:12 */
  always @*
    ready_toggle = n2139; // (isignal)
  initial
    ready_toggle = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:73:40 */
  assign n1968 = {29'b0, frame_count};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:73:40 */
  assign n1970 = n1968 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:73:25 */
  assign n1973 = n1970 ? 2'b01 : 2'b10;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:71:21 */
  assign n1974 = tdm16_valid ? n1973 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:71:21 */
  assign n1975 = tdm16_valid ? tdm16_data : latched_tdm;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:71:21 */
  assign n1977 = tdm16_valid ? 6'b000000 : byte_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:70:17 */
  assign n1979 = state == 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:86:25 */
  assign n1981 = byte_cnt == 6'b000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:87:25 */
  assign n1983 = byte_cnt == 6'b000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:88:25 */
  assign n1985 = byte_cnt == 6'b000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:89:25 */
  assign n1987 = byte_cnt == 6'b000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:90:75 */
  assign n1988 = seq_num[31:24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:90:25 */
  assign n1990 = byte_cnt == 6'b000100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:91:75 */
  assign n1991 = seq_num[23:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:91:25 */
  assign n1993 = byte_cnt == 6'b000101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:92:75 */
  assign n1994 = seq_num[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:92:25 */
  assign n1996 = byte_cnt == 6'b000110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:93:75 */
  assign n1997 = seq_num[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:93:25 */
  assign n1999 = byte_cnt == 6'b000111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:100:25 */
  assign n2001 = byte_cnt == 6'b001000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:101:25 */
  assign n2003 = byte_cnt == 6'b001001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:85:21 */
  assign n2004 = {n2003, n2001, n1999, n1996, n1993, n1990, n1987, n1985, n1983, n1981};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:85:21 */
  always @*
    case (n2004)
      10'b1000000000: n2010 = dbg_byte1;
      10'b0100000000: n2010 = dbg_byte0;
      10'b0010000000: n2010 = n1997;
      10'b0001000000: n2010 = n1994;
      10'b0000100000: n2010 = n1991;
      10'b0000010000: n2010 = n1988;
      10'b0000001000: n2010 = 8'b01111000;
      10'b0000000100: n2010 = 8'b10010111;
      10'b0000000010: n2010 = 8'b10100001;
      10'b0000000001: n2010 = 8'b10101101;
      default: n2010 = 8'b00000000;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:105:33 */
  assign n2011 = {26'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:105:33 */
  assign n2013 = n2011 == 32'b00000000000000000000000000001001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:109:46 */
  assign n2014 = {26'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:109:46 */
  assign n2016 = n2014 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:109:37 */
  assign n2017 = n2016[5:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:105:21 */
  assign n2019 = n2013 ? 2'b10 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:105:21 */
  assign n2021 = n2013 ? 6'b000000 : n2017;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:82:17 */
  assign n2023 = state == 2'b01;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:115:33 */
  assign n2024 = {26'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:115:33 */
  assign n2026 = n2024 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:119:29 */
  assign n2028 = frame_count == 3'b001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:120:29 */
  assign n2030 = frame_count == 3'b010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:121:29 */
  assign n2032 = frame_count == 3'b011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:122:29 */
  assign n2034 = frame_count == 3'b100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:123:29 */
  assign n2036 = frame_count == 3'b101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:124:29 */
  assign n2038 = frame_count == 3'b110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:125:29 */
  assign n2040 = frame_count == 3'b111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:118:25 */
  assign n2041 = {n2040, n2038, n2036, n2034, n2032, n2030, n2028};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:118:25 */
  always @*
    case (n2041)
      7'b1000000: n2042 = dbg_status8;
      7'b0100000: n2042 = dbg_status7;
      7'b0010000: n2042 = dbg_status6;
      7'b0001000: n2042 = dbg_status5;
      7'b0000100: n2042 = dbg_status4;
      7'b0000010: n2042 = dbg_status3;
      7'b0000001: n2042 = dbg_status2;
      default: n2042 = dbg_status;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:128:36 */
  assign n2043 = {26'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:128:36 */
  assign n2045 = n2043 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:129:58 */
  assign n2047 = {5'b0, frame_count};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:132:52 */
  assign n2048 = latched_tdm[383:376]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:135:51 */
  assign n2049 = latched_tdm[375:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:135:66 */
  assign n2051 = {n2049, 8'b00000000};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:128:21 */
  assign n2052 = n2045 ? n2047 : n2048;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:128:21 */
  assign n2053 = n2045 ? latched_tdm : n2051;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:115:21 */
  assign n2054 = n2026 ? n2042 : n2052;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:115:21 */
  assign n2055 = n2026 ? latched_tdm : n2053;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:138:33 */
  assign n2056 = {26'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:138:33 */
  assign n2058 = n2056 == 32'b00000000000000000000000000110001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:142:40 */
  assign n2059 = {29'b0, frame_count};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:142:40 */
  assign n2061 = n2059 == 32'b00000000000000000000000000000111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:144:53 */
  assign n2063 = seq_num + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:145:45 */
  assign n2064 = ~ready_toggle;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:147:57 */
  assign n2065 = {29'b0, frame_count};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:147:57 */
  assign n2067 = n2065 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:147:45 */
  assign n2068 = n2067[2:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:142:25 */
  assign n2070 = n2061 ? 3'b000 : n2068;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:138:21 */
  assign n2071 = n2081 ? n2063 : seq_num;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:138:21 */
  assign n2072 = n2082 ? n2064 : ready_toggle;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:150:46 */
  assign n2073 = {26'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:150:46 */
  assign n2075 = n2073 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:150:37 */
  assign n2076 = n2075[5:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:138:21 */
  assign n2078 = n2058 ? 2'b00 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:138:21 */
  assign n2079 = n2058 ? byte_cnt : n2076;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:138:21 */
  assign n2080 = n2058 ? n2070 : frame_count;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:138:21 */
  assign n2081 = n2061 & n2058;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:138:21 */
  assign n2082 = n2061 & n2058;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:112:17 */
  assign n2084 = state == 2'b10;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:69:13 */
  assign n2085 = {n2084, n2023, n1979};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:69:13 */
  always @*
    case (n2085)
      3'b100: n2090 = 1'b1;
      3'b010: n2090 = 1'b1;
      3'b001: n2090 = 1'b0;
      default: n2090 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:69:13 */
  always @*
    case (n2085)
      3'b100: n2093 = n2054;
      3'b010: n2093 = n2010;
      3'b001: n2093 = n2131;
      default: n2093 = 8'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:69:13 */
  always @*
    case (n2085)
      3'b100: n2095 = n2078;
      3'b010: n2095 = n2019;
      3'b001: n2095 = n1974;
      default: n2095 = 2'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:69:13 */
  always @*
    case (n2085)
      3'b100: n2097 = n2055;
      3'b010: n2097 = latched_tdm;
      3'b001: n2097 = n1975;
      default: n2097 = 384'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:69:13 */
  always @*
    case (n2085)
      3'b100: n2099 = n2079;
      3'b010: n2099 = n2021;
      3'b001: n2099 = n1977;
      default: n2099 = 6'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:69:13 */
  always @*
    case (n2085)
      3'b100: n2101 = n2080;
      3'b010: n2101 = frame_count;
      3'b001: n2101 = frame_count;
      default: n2101 = 3'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:69:13 */
  always @*
    case (n2085)
      3'b100: n2103 = n2071;
      3'b010: n2103 = seq_num;
      3'b001: n2103 = seq_num;
      default: n2103 = 32'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:69:13 */
  always @*
    case (n2085)
      3'b100: n2105 = n2072;
      3'b010: n2105 = ready_toggle;
      3'b001: n2105 = ready_toggle;
      default: n2105 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:64:9 */
  always @(posedge clk_18m or posedge rst)
    if (rst)
      n2130 <= 1'b0;
    else
      n2130 <= n2090;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:64:9 */
  always @(posedge clk_18m or posedge rst)
    if (rst)
      n2131 <= 8'b00000000;
    else
      n2131 <= n2093;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:64:9 */
  always @(posedge clk_18m or posedge rst)
    if (rst)
      n2132 <= 2'b00;
    else
      n2132 <= n2095;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:41:12 */
  assign n2133 = ~rst;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:64:9 */
  assign n2134 = n2133 ? n2097 : latched_tdm;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:64:9 */
  always @(posedge clk_18m)
    n2135 <= n2134;
  initial
    n2135 = 384'b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:64:9 */
  always @(posedge clk_18m or posedge rst)
    if (rst)
      n2136 <= 6'b000000;
    else
      n2136 <= n2099;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:64:9 */
  always @(posedge clk_18m or posedge rst)
    if (rst)
      n2137 <= 3'b000;
    else
      n2137 <= n2101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:64:9 */
  always @(posedge clk_18m or posedge rst)
    if (rst)
      n2138 <= 32'b00000000000000000000000000000000;
    else
      n2138 <= n2103;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/packet_formatter.vhd:64:9 */
  always @(posedge clk_18m or posedge rst)
    if (rst)
      n2139 <= 1'b0;
    else
      n2139 <= n2105;
endmodule
