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
  localparam [7:0] n2146 = 8'b00000000;
  reg [7:0] current_byte;
  reg [7:0] byte_reg;
  reg crs_dv_d;
  reg crc_rst;
  reg crc_en;
  (* keep=1'b1 *) wire [31:0] crc_value;
  (* keep=1'b1 *) reg fcs_bad;
  wire [31:0] u_crc_n2152;
  wire [1:0] n2159;
  wire n2161;
  wire n2162;
  wire n2164;
  wire [1:0] n2166;
  wire [1:0] n2168;
  wire [1:0] n2170;
  wire [1:0] n2171;
  wire n2173;
  wire n2174;
  wire n2175;
  wire n2176;
  wire [31:0] n2177;
  wire n2179;
  wire [31:0] n2180;
  wire n2182;
  wire [31:0] n2183;
  wire n2185;
  wire [31:0] n2186;
  wire n2188;
  wire [5:0] n2189;
  wire [7:0] n2190;
  wire [5:0] n2191;
  wire [7:0] n2192;
  wire [7:0] n2193;
  wire n2196;
  wire [7:0] n2197;
  wire n2200;
  wire [7:0] n2201;
  wire n2203;
  wire [1:0] n2204;
  wire [1:0] n2205;
  wire [7:0] n2206;
  wire n2208;
  wire [7:0] n2209;
  wire n2211;
  wire [1:0] n2212;
  wire [1:0] n2213;
  wire [1:0] n2214;
  wire [1:0] n2215;
  wire [7:0] n2216;
  wire n2218;
  wire [7:0] n2219;
  wire n2221;
  wire [3:0] n2222;
  wire [1:0] n2223;
  wire [1:0] n2224;
  wire [3:0] n2225;
  wire [3:0] n2226;
  wire [7:0] n2227;
  wire n2229;
  wire [31:0] n2230;
  wire n2232;
  wire [31:0] n2233;
  wire [31:0] n2235;
  wire [1:0] n2236;
  wire [1:0] n2238;
  wire [7:0] n2239;
  wire n2241;
  wire [1:0] n2243;
  wire [1:0] n2244;
  wire [5:0] n2245;
  wire [5:0] n2246;
  wire [5:0] n2247;
  wire [7:0] n2248;
  wire n2250;
  wire n2252;
  wire [31:0] n2253;
  wire n2255;
  wire n2258;
  wire n2260;
  wire [3:0] n2261;
  reg [7:0] n2263;
  reg n2266;
  reg n2271;
  reg [1:0] n2275;
  reg [1:0] n2278;
  wire [5:0] n2279;
  reg [5:0] n2281;
  reg [7:0] n2283;
  reg n2288;
  reg n2292;
  reg n2296;
  wire [7:0] n2299;
  wire n2301;
  wire n2303;
  wire [1:0] n2305;
  wire [1:0] n2307;
  wire [5:0] n2308;
  wire [5:0] n2309;
  wire [7:0] n2310;
  wire n2312;
  wire n2314;
  wire n2316;
  wire n2317;
  wire [1:0] n2333;
  wire [7:0] n2334;
  reg [7:0] n2335;
  reg n2336;
  reg n2337;
  reg n2338;
  reg [1:0] n2339;
  reg [1:0] n2340;
  wire [5:0] n2341;
  reg [5:0] n2342;
  reg [7:0] n2343;
  reg n2344;
  reg n2345;
  reg n2346;
  reg n2347;
  assign rx_data = n2335; //(module output)
  assign rx_valid = n2336; //(module output)
  assign rx_end = n2337; //(module output)
  assign rx_error = n2338; //(module output)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:42:12 */
  always @*
    state = n2339; // (isignal)
  initial
    state = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:44:12 */
  always @*
    di_bit_cnt = n2340; // (isignal)
  initial
    di_bit_cnt = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  always @*
    current_byte = n2334; // (isignal)
  initial
    current_byte = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:51:12 */
  always @*
    byte_reg = n2343; // (isignal)
  initial
    byte_reg = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:54:12 */
  always @*
    crs_dv_d = n2344; // (isignal)
  initial
    crs_dv_d = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:56:12 */
  always @*
    crc_rst = n2345; // (isignal)
  initial
    crc_rst = 1'b1;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:57:12 */
  always @*
    crc_en = n2346; // (isignal)
  initial
    crc_en = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:58:12 */
  assign crc_value = u_crc_n2152; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:69:12 */
  always @*
    fcs_bad = n2347; // (isignal)
  initial
    fcs_bad = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:77:5 */
  crc32 u_crc (
    .clk(clk_50m),
    .rst(crc_rst),
    .en(crc_en),
    .data_in(byte_reg),
    .crc_out(u_crc_n2152));
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:115:25 */
  assign n2159 = rmii_crs_dv ? 2'b01 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:112:21 */
  assign n2161 = state == 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:122:40 */
  assign n2162 = ~rmii_crs_dv;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:126:40 */
  assign n2164 = rmii_rxd == 2'b11;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:126:25 */
  assign n2166 = n2164 ? 2'b10 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:126:25 */
  assign n2168 = n2164 ? 2'b00 : di_bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:122:25 */
  assign n2170 = n2162 ? 2'b00 : n2166;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:122:25 */
  assign n2171 = n2162 ? di_bit_cnt : n2168;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:119:21 */
  assign n2173 = state == 2'b01;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:40 */
  assign n2174 = ~rmii_crs_dv;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:59 */
  assign n2175 = ~crs_dv_d;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:46 */
  assign n2176 = n2175 & n2174;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:144:43 */
  assign n2177 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:144:43 */
  assign n2179 = n2177 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:146:46 */
  assign n2180 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:146:46 */
  assign n2182 = n2180 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:148:46 */
  assign n2183 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:148:46 */
  assign n2185 = n2183 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:150:46 */
  assign n2186 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:150:46 */
  assign n2188 = n2186 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:152:67 */
  assign n2189 = current_byte[5:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:152:53 */
  assign n2190 = {rmii_rxd, n2189};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:153:68 */
  assign n2191 = current_byte[5:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:153:54 */
  assign n2192 = {rmii_rxd, n2191};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:150:29 */
  assign n2193 = n2188 ? n2190 : n2335;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:150:29 */
  assign n2196 = n2188 ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:150:29 */
  assign n2197 = n2188 ? n2192 : byte_reg;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:150:29 */
  assign n2200 = n2188 ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:148:29 */
  assign n2201 = n2185 ? n2335 : n2193;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:148:29 */
  assign n2203 = n2185 ? 1'b0 : n2196;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n2204 = current_byte[5:4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:148:29 */
  assign n2205 = n2185 ? rmii_rxd : n2204;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:148:29 */
  assign n2206 = n2185 ? byte_reg : n2197;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:148:29 */
  assign n2208 = n2185 ? 1'b0 : n2200;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:146:29 */
  assign n2209 = n2182 ? n2335 : n2201;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:146:29 */
  assign n2211 = n2182 ? 1'b0 : n2203;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n2212 = current_byte[3:2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:146:29 */
  assign n2213 = n2182 ? rmii_rxd : n2212;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n2214 = current_byte[5:4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:146:29 */
  assign n2215 = n2182 ? n2214 : n2205;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:146:29 */
  assign n2216 = n2182 ? byte_reg : n2206;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:146:29 */
  assign n2218 = n2182 ? 1'b0 : n2208;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:144:29 */
  assign n2219 = n2179 ? n2335 : n2209;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:144:29 */
  assign n2221 = n2179 ? 1'b0 : n2211;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:144:29 */
  assign n2222 = {n2215, n2213};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n2223 = current_byte[1:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:144:29 */
  assign n2224 = n2179 ? rmii_rxd : n2223;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n2225 = current_byte[5:2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:144:29 */
  assign n2226 = n2179 ? n2225 : n2222;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:144:29 */
  assign n2227 = n2179 ? byte_reg : n2216;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:144:29 */
  assign n2229 = n2179 ? 1'b0 : n2218;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:158:43 */
  assign n2230 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:158:43 */
  assign n2232 = n2230 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:161:58 */
  assign n2233 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:161:58 */
  assign n2235 = n2233 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:161:47 */
  assign n2236 = n2235[1:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:158:29 */
  assign n2238 = n2232 ? 2'b00 : n2236;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:25 */
  assign n2239 = n2176 ? n2335 : n2219;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:25 */
  assign n2241 = n2176 ? 1'b0 : n2221;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:25 */
  assign n2243 = n2176 ? 2'b11 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:25 */
  assign n2244 = n2176 ? di_bit_cnt : n2238;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:25 */
  assign n2245 = {n2226, n2224};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n2246 = current_byte[5:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:25 */
  assign n2247 = n2176 ? n2246 : n2245;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:25 */
  assign n2248 = n2176 ? byte_reg : n2227;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:138:25 */
  assign n2250 = n2176 ? 1'b0 : n2229;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:131:21 */
  assign n2252 = state == 2'b10;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:173:29 */
  assign n2253 = ~crc_value;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:173:44 */
  assign n2255 = n2253 != 32'b11000111000001001101110101111011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:173:25 */
  assign n2258 = n2255 ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:165:21 */
  assign n2260 = state == 2'b11;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  assign n2261 = {n2260, n2252, n2173, n2161};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  always @*
    case (n2261)
      4'b1000: n2263 = n2335;
      4'b0100: n2263 = n2239;
      4'b0010: n2263 = n2335;
      4'b0001: n2263 = n2335;
      default: n2263 = 8'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  always @*
    case (n2261)
      4'b1000: n2266 = 1'b0;
      4'b0100: n2266 = n2241;
      4'b0010: n2266 = 1'b0;
      4'b0001: n2266 = 1'b0;
      default: n2266 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  always @*
    case (n2261)
      4'b1000: n2271 = 1'b1;
      4'b0100: n2271 = 1'b0;
      4'b0010: n2271 = 1'b0;
      4'b0001: n2271 = 1'b0;
      default: n2271 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  always @*
    case (n2261)
      4'b1000: n2275 = 2'b00;
      4'b0100: n2275 = n2243;
      4'b0010: n2275 = n2170;
      4'b0001: n2275 = n2159;
      default: n2275 = 2'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  always @*
    case (n2261)
      4'b1000: n2278 = di_bit_cnt;
      4'b0100: n2278 = n2244;
      4'b0010: n2278 = n2171;
      4'b0001: n2278 = 2'b00;
      default: n2278 = 2'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n2279 = current_byte[5:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  always @*
    case (n2261)
      4'b1000: n2281 = n2279;
      4'b0100: n2281 = n2247;
      4'b0010: n2281 = n2279;
      4'b0001: n2281 = n2279;
      default: n2281 = 6'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  always @*
    case (n2261)
      4'b1000: n2283 = byte_reg;
      4'b0100: n2283 = n2248;
      4'b0010: n2283 = byte_reg;
      4'b0001: n2283 = byte_reg;
      default: n2283 = 8'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  always @*
    case (n2261)
      4'b1000: n2288 = 1'b0;
      4'b0100: n2288 = 1'b0;
      4'b0010: n2288 = 1'b1;
      4'b0001: n2288 = 1'b1;
      default: n2288 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  always @*
    case (n2261)
      4'b1000: n2292 = 1'b0;
      4'b0100: n2292 = n2250;
      4'b0010: n2292 = 1'b0;
      4'b0001: n2292 = 1'b0;
      default: n2292 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:110:17 */
  always @*
    case (n2261)
      4'b1000: n2296 = n2258;
      4'b0100: n2296 = 1'b0;
      4'b0010: n2296 = 1'b0;
      4'b0001: n2296 = 1'b0;
      default: n2296 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n2299 = rst ? 8'b00000000 : n2263;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n2301 = rst ? 1'b0 : n2266;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n2303 = rst ? 1'b0 : n2271;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n2305 = rst ? 2'b00 : n2275;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n2307 = rst ? 2'b00 : n2278;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n2308 = current_byte[5:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n2309 = rst ? n2308 : n2281;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n2310 = rst ? byte_reg : n2283;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n2312 = rst ? 1'b0 : rmii_crs_dv;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n2314 = rst ? 1'b1 : n2288;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n2316 = rst ? 1'b0 : n2292;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:89:13 */
  assign n2317 = rst ? fcs_bad : n2296;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n2333 = n2146[7:6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n2334 = {n2333, n2342};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n2335 <= n2299;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n2336 <= n2301;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n2337 <= n2303;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n2338 <= 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n2339 <= n2305;
  initial
    n2339 = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n2340 <= n2307;
  initial
    n2340 = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:45:12 */
  assign n2341 = n2146[5:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n2342 <= n2309;
  initial
    n2342 = n2146[5:0];
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n2343 <= n2310;
  initial
    n2343 = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n2344 <= n2312;
  initial
    n2344 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n2345 <= n2314;
  initial
    n2345 = 1'b1;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n2346 <= n2316;
  initial
    n2346 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_rx.vhd:88:9 */
  always @(posedge clk_50m)
    n2347 <= n2317;
  initial
    n2347 = 1'b0;
endmodule
