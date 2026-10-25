// DO NOT EDIT. Regenerate with synth/convert_vhdl.sh; see notes/conversion.md.
// Generated from legacy/rtl/rmii_tx.vhd,
// by `ghdl --synth --std=08 --latches --out=verilog top_system`, which converts
// the whole hierarchy in one pass so the top's generic values are applied.
// Source: UATR_TDM commit c1fc108c68fad7cef11b884a3e889c5dd4281cc6, vendored in legacy/rtl.
// GHDL 6.0.0 (mcode). Module names are the VHDL entity names; GHDL's
// architecture/generic suffixes are stripped.

module rmii_tx
  (input  clk_50m,
   input  rst,
   input  tx_start,
   input  [7:0] tx_data,
   output tx_ready,
   output tx_busy,
   output rmii_tx_en,
   output [1:0] rmii_txd);
  reg [2:0] state;
  reg [10:0] byte_cnt;
  reg [1:0] di_bit_cnt;
  wire [7:0] current_byte;
  reg crc_rst;
  reg crc_en;
  reg [7:0] crc_data;
  wire [31:0] crc_value;
  wire n2145;
  wire n2146;
  wire [31:0] u_crc_n2148;
  wire [2:0] n2155;
  wire [10:0] n2157;
  wire [1:0] n2159;
  wire [7:0] n2161;
  wire n2163;
  wire [31:0] n2164;
  wire n2166;
  wire [1:0] n2167;
  wire [31:0] n2168;
  wire n2170;
  wire [1:0] n2171;
  wire [31:0] n2172;
  wire n2174;
  wire [1:0] n2175;
  wire [31:0] n2176;
  wire n2178;
  wire [1:0] n2179;
  wire [1:0] n2180;
  wire [1:0] n2181;
  wire [1:0] n2182;
  wire [1:0] n2183;
  wire [31:0] n2184;
  wire n2186;
  wire [31:0] n2187;
  wire n2189;
  wire [31:0] n2190;
  wire [31:0] n2192;
  wire [10:0] n2193;
  wire [2:0] n2195;
  wire [10:0] n2196;
  wire [7:0] n2198;
  wire [31:0] n2199;
  wire [31:0] n2201;
  wire [1:0] n2202;
  wire n2203;
  wire [10:0] n2204;
  wire [1:0] n2206;
  wire n2207;
  wire n2209;
  wire [31:0] n2210;
  wire n2212;
  wire [1:0] n2213;
  wire [31:0] n2214;
  wire n2216;
  wire [1:0] n2217;
  wire [31:0] n2218;
  wire n2220;
  wire [1:0] n2221;
  wire [31:0] n2222;
  wire n2224;
  wire [1:0] n2225;
  wire [1:0] n2226;
  wire [1:0] n2227;
  wire [1:0] n2228;
  wire [1:0] n2229;
  wire [31:0] n2230;
  wire n2232;
  wire n2235;
  wire [31:0] n2236;
  wire n2238;
  wire [31:0] n2239;
  wire [31:0] n2241;
  wire [1:0] n2242;
  wire [2:0] n2244;
  wire [1:0] n2246;
  wire [7:0] n2247;
  wire n2250;
  wire [7:0] n2251;
  wire n2253;
  wire [31:0] n2254;
  wire n2256;
  wire [1:0] n2257;
  wire [31:0] n2258;
  wire n2260;
  wire [1:0] n2261;
  wire [31:0] n2262;
  wire n2264;
  wire [1:0] n2265;
  wire [31:0] n2266;
  wire n2268;
  wire [1:0] n2269;
  wire [1:0] n2270;
  wire [1:0] n2271;
  wire [1:0] n2272;
  wire [1:0] n2273;
  wire [31:0] n2274;
  wire n2276;
  wire n2279;
  wire [31:0] n2280;
  wire n2282;
  wire n2283;
  wire n2284;
  wire [1:0] n2285;
  wire n2286;
  wire [2:0] n2287;
  wire n2288;
  wire [3:0] n2289;
  wire n2290;
  wire [4:0] n2291;
  wire n2292;
  wire [5:0] n2293;
  wire n2294;
  wire [6:0] n2295;
  wire n2296;
  wire [7:0] n2297;
  wire [2:0] n2299;
  wire [10:0] n2301;
  wire [7:0] n2302;
  wire n2305;
  wire [7:0] n2306;
  wire [31:0] n2307;
  wire [31:0] n2309;
  wire [1:0] n2310;
  wire [2:0] n2311;
  wire [10:0] n2312;
  wire [1:0] n2314;
  wire [7:0] n2315;
  wire n2317;
  wire n2318;
  wire n2320;
  wire [31:0] n2321;
  wire n2323;
  wire [1:0] n2324;
  wire [31:0] n2325;
  wire n2327;
  wire [1:0] n2328;
  wire [31:0] n2329;
  wire n2331;
  wire [1:0] n2332;
  wire [31:0] n2333;
  wire n2335;
  wire [1:0] n2336;
  wire [1:0] n2337;
  wire [1:0] n2338;
  wire [1:0] n2339;
  wire [1:0] n2340;
  wire [31:0] n2341;
  wire n2343;
  wire [31:0] n2344;
  wire n2346;
  wire [31:0] n2347;
  wire [31:0] n2349;
  wire [10:0] n2350;
  wire [31:0] n2351;
  wire n2353;
  wire n2354;
  wire n2355;
  wire [1:0] n2356;
  wire n2357;
  wire [2:0] n2358;
  wire n2359;
  wire [3:0] n2360;
  wire n2361;
  wire [4:0] n2362;
  wire n2363;
  wire [5:0] n2364;
  wire n2365;
  wire [6:0] n2366;
  wire n2367;
  wire [7:0] n2368;
  wire [31:0] n2369;
  wire n2371;
  wire n2372;
  wire n2373;
  wire [1:0] n2374;
  wire n2375;
  wire [2:0] n2376;
  wire n2377;
  wire [3:0] n2378;
  wire n2379;
  wire [4:0] n2380;
  wire n2381;
  wire [5:0] n2382;
  wire n2383;
  wire [6:0] n2384;
  wire n2385;
  wire [7:0] n2386;
  wire [31:0] n2387;
  wire n2389;
  wire n2390;
  wire n2391;
  wire [1:0] n2392;
  wire n2393;
  wire [2:0] n2394;
  wire n2395;
  wire [3:0] n2396;
  wire n2397;
  wire [4:0] n2398;
  wire n2399;
  wire [5:0] n2400;
  wire n2401;
  wire [6:0] n2402;
  wire n2403;
  wire [7:0] n2404;
  wire [7:0] n2405;
  wire [7:0] n2406;
  wire [7:0] n2407;
  wire [2:0] n2409;
  wire [10:0] n2411;
  wire [7:0] n2412;
  wire [31:0] n2413;
  wire [31:0] n2415;
  wire [1:0] n2416;
  wire n2417;
  wire [10:0] n2418;
  wire [1:0] n2420;
  wire [7:0] n2421;
  wire n2423;
  wire [31:0] n2424;
  wire n2426;
  wire [31:0] n2427;
  wire [31:0] n2429;
  wire [10:0] n2430;
  wire [2:0] n2432;
  wire [10:0] n2433;
  wire n2435;
  wire [5:0] n2436;
  reg n2439;
  reg n2448;
  reg [1:0] n2452;
  reg [2:0] n2454;
  reg [10:0] n2456;
  reg [1:0] n2458;
  reg [7:0] n2460;
  reg n2464;
  reg n2468;
  reg [7:0] n2471;
  reg n2501;
  reg n2502;
  reg [1:0] n2503;
  reg [2:0] n2504;
  reg [10:0] n2505;
  reg [1:0] n2506;
  wire n2507;
  wire [7:0] n2508;
  reg [7:0] n2509;
  reg n2510;
  reg n2511;
  wire n2512;
  wire [7:0] n2513;
  reg [7:0] n2514;
  assign tx_ready = n2501; //(module output)
  assign tx_busy = n2146; //(module output)
  assign rmii_tx_en = n2502; //(module output)
  assign rmii_txd = n2503; //(module output)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:43:12 */
  always @*
    state = n2504; // (isignal)
  initial
    state = 3'b000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:45:12 */
  always @*
    byte_cnt = n2505; // (isignal)
  initial
    byte_cnt = 11'b00000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:46:12 */
  always @*
    di_bit_cnt = n2506; // (isignal)
  initial
    di_bit_cnt = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:48:12 */
  assign current_byte = n2509; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:50:12 */
  always @*
    crc_rst = n2510; // (isignal)
  initial
    crc_rst = 1'b1;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:51:12 */
  always @*
    crc_en = n2511; // (isignal)
  initial
    crc_en = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:52:12 */
  always @*
    crc_data = n2514; // (isignal)
  initial
    crc_data = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:53:12 */
  assign crc_value = u_crc_n2148; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:59:31 */
  assign n2145 = state == 3'b000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:59:20 */
  assign n2146 = n2145 ? 1'b0 : 1'b1;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:61:5 */
  crc32 u_crc (
    .clk(clk_50m),
    .rst(crc_rst),
    .en(crc_en),
    .data_in(crc_data),
    .crc_out(u_crc_n2148));
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:94:21 */
  assign n2155 = tx_start ? 3'b001 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:94:21 */
  assign n2157 = tx_start ? 11'b00000000000 : byte_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:94:21 */
  assign n2159 = tx_start ? 2'b00 : di_bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:94:21 */
  assign n2161 = tx_start ? 8'b01010101 : current_byte;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:90:17 */
  assign n2163 = state == 3'b000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:105:35 */
  assign n2164 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:105:35 */
  assign n2166 = n2164 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:105:68 */
  assign n2167 = current_byte[1:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:106:38 */
  assign n2168 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:106:38 */
  assign n2170 = n2168 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:106:71 */
  assign n2171 = current_byte[3:2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:107:38 */
  assign n2172 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:107:38 */
  assign n2174 = n2172 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:107:71 */
  assign n2175 = current_byte[5:4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:108:38 */
  assign n2176 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:108:38 */
  assign n2178 = n2176 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:108:71 */
  assign n2179 = current_byte[7:6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:108:21 */
  assign n2180 = n2178 ? n2179 : n2503;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:107:21 */
  assign n2181 = n2174 ? n2175 : n2180;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:106:21 */
  assign n2182 = n2170 ? n2171 : n2181;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:105:21 */
  assign n2183 = n2166 ? n2167 : n2182;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:111:35 */
  assign n2184 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:111:35 */
  assign n2186 = n2184 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:113:37 */
  assign n2187 = {21'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:113:37 */
  assign n2189 = n2187 == 32'b00000000000000000000000000000110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:118:50 */
  assign n2190 = {21'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:118:50 */
  assign n2192 = n2190 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:118:41 */
  assign n2193 = n2192[10:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:111:21 */
  assign n2195 = n2203 ? 3'b010 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:113:25 */
  assign n2196 = n2189 ? byte_cnt : n2193;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:111:21 */
  assign n2198 = n2207 ? 8'b11010101 : current_byte;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:121:50 */
  assign n2199 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:121:50 */
  assign n2201 = n2199 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:121:39 */
  assign n2202 = n2201[1:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:111:21 */
  assign n2203 = n2189 & n2186;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:111:21 */
  assign n2204 = n2186 ? n2196 : byte_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:111:21 */
  assign n2206 = n2186 ? 2'b00 : n2202;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:111:21 */
  assign n2207 = n2189 & n2186;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:101:17 */
  assign n2209 = state == 3'b001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:127:35 */
  assign n2210 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:127:35 */
  assign n2212 = n2210 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:127:68 */
  assign n2213 = current_byte[1:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:128:38 */
  assign n2214 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:128:38 */
  assign n2216 = n2214 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:128:71 */
  assign n2217 = current_byte[3:2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:129:38 */
  assign n2218 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:129:38 */
  assign n2220 = n2218 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:129:71 */
  assign n2221 = current_byte[5:4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:130:38 */
  assign n2222 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:130:38 */
  assign n2224 = n2222 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:130:71 */
  assign n2225 = current_byte[7:6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:130:21 */
  assign n2226 = n2224 ? n2225 : n2503;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:129:21 */
  assign n2227 = n2220 ? n2221 : n2226;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:128:21 */
  assign n2228 = n2216 ? n2217 : n2227;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:127:21 */
  assign n2229 = n2212 ? n2213 : n2228;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:134:35 */
  assign n2230 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:134:35 */
  assign n2232 = n2230 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:134:21 */
  assign n2235 = n2232 ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:138:35 */
  assign n2236 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:138:35 */
  assign n2238 = n2236 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:147:50 */
  assign n2239 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:147:50 */
  assign n2241 = n2239 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:147:39 */
  assign n2242 = n2241[1:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:138:21 */
  assign n2244 = n2238 ? 3'b011 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:138:21 */
  assign n2246 = n2238 ? 2'b00 : n2242;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:138:21 */
  assign n2247 = n2238 ? tx_data : current_byte;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:138:21 */
  assign n2250 = n2238 ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:138:21 */
  assign n2251 = n2238 ? tx_data : crc_data;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:124:17 */
  assign n2253 = state == 3'b010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:153:35 */
  assign n2254 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:153:35 */
  assign n2256 = n2254 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:153:68 */
  assign n2257 = current_byte[1:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:154:38 */
  assign n2258 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:154:38 */
  assign n2260 = n2258 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:154:71 */
  assign n2261 = current_byte[3:2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:155:38 */
  assign n2262 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:155:38 */
  assign n2264 = n2262 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:155:71 */
  assign n2265 = current_byte[5:4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:156:38 */
  assign n2266 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:156:38 */
  assign n2268 = n2266 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:156:71 */
  assign n2269 = current_byte[7:6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:156:21 */
  assign n2270 = n2268 ? n2269 : n2503;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:155:21 */
  assign n2271 = n2264 ? n2265 : n2270;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:154:21 */
  assign n2272 = n2260 ? n2261 : n2271;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:153:21 */
  assign n2273 = n2256 ? n2257 : n2272;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:160:35 */
  assign n2274 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:160:35 */
  assign n2276 = n2274 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:160:21 */
  assign n2279 = n2276 ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:164:35 */
  assign n2280 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:164:35 */
  assign n2282 = n2280 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:179:54 */
  assign n2283 = crc_value[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:179:70 */
  assign n2284 = crc_value[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:179:59 */
  assign n2285 = {n2283, n2284};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:179:86 */
  assign n2286 = crc_value[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:179:75 */
  assign n2287 = {n2285, n2286};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:179:102 */
  assign n2288 = crc_value[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:179:91 */
  assign n2289 = {n2287, n2288};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:180:54 */
  assign n2290 = crc_value[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:179:107 */
  assign n2291 = {n2289, n2290};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:180:70 */
  assign n2292 = crc_value[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:180:59 */
  assign n2293 = {n2291, n2292};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:180:86 */
  assign n2294 = crc_value[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:180:75 */
  assign n2295 = {n2293, n2294};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:180:102 */
  assign n2296 = crc_value[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:180:91 */
  assign n2297 = {n2295, n2296};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:167:25 */
  assign n2299 = tx_start ? state : 3'b100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:167:25 */
  assign n2301 = tx_start ? byte_cnt : 11'b00000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:167:25 */
  assign n2302 = tx_start ? tx_data : n2297;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:167:25 */
  assign n2305 = tx_start ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:164:21 */
  assign n2306 = n2318 ? tx_data : crc_data;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:183:50 */
  assign n2307 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:183:50 */
  assign n2309 = n2307 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:183:39 */
  assign n2310 = n2309[1:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:164:21 */
  assign n2311 = n2282 ? n2299 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:164:21 */
  assign n2312 = n2282 ? n2301 : byte_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:164:21 */
  assign n2314 = n2282 ? 2'b00 : n2310;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:164:21 */
  assign n2315 = n2282 ? n2302 : current_byte;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:164:21 */
  assign n2317 = n2282 ? n2305 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:164:21 */
  assign n2318 = tx_start & n2282;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:150:17 */
  assign n2320 = state == 3'b011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:189:35 */
  assign n2321 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:189:35 */
  assign n2323 = n2321 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:189:68 */
  assign n2324 = current_byte[1:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:190:38 */
  assign n2325 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:190:38 */
  assign n2327 = n2325 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:190:71 */
  assign n2328 = current_byte[3:2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:191:38 */
  assign n2329 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:191:38 */
  assign n2331 = n2329 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:191:71 */
  assign n2332 = current_byte[5:4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:192:38 */
  assign n2333 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:192:38 */
  assign n2335 = n2333 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:192:71 */
  assign n2336 = current_byte[7:6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:192:21 */
  assign n2337 = n2335 ? n2336 : n2503;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:191:21 */
  assign n2338 = n2331 ? n2332 : n2337;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:190:21 */
  assign n2339 = n2327 ? n2328 : n2338;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:189:21 */
  assign n2340 = n2323 ? n2324 : n2339;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:195:35 */
  assign n2341 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:195:35 */
  assign n2343 = n2341 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:197:37 */
  assign n2344 = {21'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:197:37 */
  assign n2346 = n2344 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:202:50 */
  assign n2347 = {21'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:202:50 */
  assign n2349 = n2347 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:202:41 */
  assign n2350 = n2349[10:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:204:41 */
  assign n2351 = {21'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:204:41 */
  assign n2353 = n2351 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:205:58 */
  assign n2354 = crc_value[16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:205:74 */
  assign n2355 = crc_value[17]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:205:63 */
  assign n2356 = {n2354, n2355};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:205:90 */
  assign n2357 = crc_value[18]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:205:79 */
  assign n2358 = {n2356, n2357};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:205:106 */
  assign n2359 = crc_value[19]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:205:95 */
  assign n2360 = {n2358, n2359};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:206:58 */
  assign n2361 = crc_value[20]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:205:111 */
  assign n2362 = {n2360, n2361};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:206:74 */
  assign n2363 = crc_value[21]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:206:63 */
  assign n2364 = {n2362, n2363};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:206:90 */
  assign n2365 = crc_value[22]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:206:79 */
  assign n2366 = {n2364, n2365};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:206:106 */
  assign n2367 = crc_value[23]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:206:95 */
  assign n2368 = {n2366, n2367};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:207:44 */
  assign n2369 = {21'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:207:44 */
  assign n2371 = n2369 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:208:58 */
  assign n2372 = crc_value[8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:208:73 */
  assign n2373 = crc_value[9]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:208:62 */
  assign n2374 = {n2372, n2373};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:208:88 */
  assign n2375 = crc_value[10]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:208:77 */
  assign n2376 = {n2374, n2375};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:208:104 */
  assign n2377 = crc_value[11]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:208:93 */
  assign n2378 = {n2376, n2377};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:209:58 */
  assign n2379 = crc_value[12]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:208:109 */
  assign n2380 = {n2378, n2379};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:209:74 */
  assign n2381 = crc_value[13]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:209:63 */
  assign n2382 = {n2380, n2381};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:209:90 */
  assign n2383 = crc_value[14]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:209:79 */
  assign n2384 = {n2382, n2383};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:209:106 */
  assign n2385 = crc_value[15]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:209:95 */
  assign n2386 = {n2384, n2385};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:210:44 */
  assign n2387 = {21'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:210:44 */
  assign n2389 = n2387 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:211:58 */
  assign n2390 = crc_value[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:211:73 */
  assign n2391 = crc_value[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:211:62 */
  assign n2392 = {n2390, n2391};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:211:88 */
  assign n2393 = crc_value[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:211:77 */
  assign n2394 = {n2392, n2393};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:211:103 */
  assign n2395 = crc_value[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:211:92 */
  assign n2396 = {n2394, n2395};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:212:58 */
  assign n2397 = crc_value[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:211:107 */
  assign n2398 = {n2396, n2397};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:212:73 */
  assign n2399 = crc_value[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:212:62 */
  assign n2400 = {n2398, n2399};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:212:88 */
  assign n2401 = crc_value[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:212:77 */
  assign n2402 = {n2400, n2401};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:212:103 */
  assign n2403 = crc_value[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:212:92 */
  assign n2404 = {n2402, n2403};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:210:29 */
  assign n2405 = n2389 ? n2404 : current_byte;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:207:29 */
  assign n2406 = n2371 ? n2386 : n2405;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:204:29 */
  assign n2407 = n2353 ? n2368 : n2406;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:195:21 */
  assign n2409 = n2417 ? 3'b101 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:197:25 */
  assign n2411 = n2346 ? 11'b00000000000 : n2350;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:197:25 */
  assign n2412 = n2346 ? current_byte : n2407;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:216:50 */
  assign n2413 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:216:50 */
  assign n2415 = n2413 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:216:39 */
  assign n2416 = n2415[1:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:195:21 */
  assign n2417 = n2346 & n2343;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:195:21 */
  assign n2418 = n2343 ? n2411 : byte_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:195:21 */
  assign n2420 = n2343 ? 2'b00 : n2416;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:195:21 */
  assign n2421 = n2343 ? n2412 : current_byte;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:186:17 */
  assign n2423 = state == 3'b100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:224:33 */
  assign n2424 = {21'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:224:33 */
  assign n2426 = n2424 == 32'b00000000000000000000000000110000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:227:46 */
  assign n2427 = {21'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:227:46 */
  assign n2429 = n2427 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:227:37 */
  assign n2430 = n2429[10:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:224:21 */
  assign n2432 = n2426 ? 3'b000 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:224:21 */
  assign n2433 = n2426 ? byte_cnt : n2430;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:219:17 */
  assign n2435 = state == 3'b101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  assign n2436 = {n2435, n2423, n2320, n2253, n2209, n2163};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  always @*
    case (n2436)
      6'b100000: n2439 = 1'b0;
      6'b010000: n2439 = 1'b0;
      6'b001000: n2439 = n2279;
      6'b000100: n2439 = n2235;
      6'b000010: n2439 = 1'b0;
      6'b000001: n2439 = 1'b0;
      default: n2439 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  always @*
    case (n2436)
      6'b100000: n2448 = 1'b0;
      6'b010000: n2448 = 1'b1;
      6'b001000: n2448 = 1'b1;
      6'b000100: n2448 = 1'b1;
      6'b000010: n2448 = 1'b1;
      6'b000001: n2448 = 1'b0;
      default: n2448 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  always @*
    case (n2436)
      6'b100000: n2452 = 2'b00;
      6'b010000: n2452 = n2340;
      6'b001000: n2452 = n2273;
      6'b000100: n2452 = n2229;
      6'b000010: n2452 = n2183;
      6'b000001: n2452 = 2'b00;
      default: n2452 = 2'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  always @*
    case (n2436)
      6'b100000: n2454 = n2432;
      6'b010000: n2454 = n2409;
      6'b001000: n2454 = n2311;
      6'b000100: n2454 = n2244;
      6'b000010: n2454 = n2195;
      6'b000001: n2454 = n2155;
      default: n2454 = 3'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  always @*
    case (n2436)
      6'b100000: n2456 = n2433;
      6'b010000: n2456 = n2418;
      6'b001000: n2456 = n2312;
      6'b000100: n2456 = byte_cnt;
      6'b000010: n2456 = n2204;
      6'b000001: n2456 = n2157;
      default: n2456 = 11'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  always @*
    case (n2436)
      6'b100000: n2458 = di_bit_cnt;
      6'b010000: n2458 = n2420;
      6'b001000: n2458 = n2314;
      6'b000100: n2458 = n2246;
      6'b000010: n2458 = n2206;
      6'b000001: n2458 = n2159;
      default: n2458 = 2'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  always @*
    case (n2436)
      6'b100000: n2460 = current_byte;
      6'b010000: n2460 = n2421;
      6'b001000: n2460 = n2315;
      6'b000100: n2460 = n2247;
      6'b000010: n2460 = n2198;
      6'b000001: n2460 = n2161;
      default: n2460 = 8'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  always @*
    case (n2436)
      6'b100000: n2464 = 1'b0;
      6'b010000: n2464 = 1'b0;
      6'b001000: n2464 = 1'b0;
      6'b000100: n2464 = 1'b0;
      6'b000010: n2464 = 1'b0;
      6'b000001: n2464 = 1'b1;
      default: n2464 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  always @*
    case (n2436)
      6'b100000: n2468 = 1'b0;
      6'b010000: n2468 = 1'b0;
      6'b001000: n2468 = n2317;
      6'b000100: n2468 = n2250;
      6'b000010: n2468 = 1'b0;
      6'b000001: n2468 = 1'b0;
      default: n2468 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  always @*
    case (n2436)
      6'b100000: n2471 = crc_data;
      6'b010000: n2471 = crc_data;
      6'b001000: n2471 = n2306;
      6'b000100: n2471 = n2251;
      6'b000010: n2471 = crc_data;
      6'b000001: n2471 = crc_data;
      default: n2471 = 8'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n2501 <= 1'b0;
    else
      n2501 <= n2439;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n2502 <= 1'b0;
    else
      n2502 <= n2448;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n2503 <= 2'b00;
    else
      n2503 <= n2452;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n2504 <= 3'b000;
    else
      n2504 <= n2454;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n2505 <= 11'b00000000000;
    else
      n2505 <= n2456;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n2506 <= 2'b00;
    else
      n2506 <= n2458;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:48:12 */
  assign n2507 = ~rst;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  assign n2508 = n2507 ? n2460 : current_byte;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  always @(posedge clk_50m)
    n2509 <= n2508;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n2510 <= 1'b1;
    else
      n2510 <= n2464;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n2511 <= 1'b0;
    else
      n2511 <= n2468;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:52:12 */
  assign n2512 = ~rst;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  assign n2513 = n2512 ? n2471 : crc_data;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  always @(posedge clk_50m)
    n2514 <= n2513;
  initial
    n2514 = 8'b00000000;
endmodule
