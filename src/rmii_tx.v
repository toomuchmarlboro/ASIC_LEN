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
  wire n2270;
  wire n2271;
  wire [31:0] u_crc_n2273;
  wire [2:0] n2280;
  wire [10:0] n2282;
  wire [1:0] n2284;
  wire [7:0] n2286;
  wire n2288;
  wire [31:0] n2289;
  wire n2291;
  wire [1:0] n2292;
  wire [31:0] n2293;
  wire n2295;
  wire [1:0] n2296;
  wire [31:0] n2297;
  wire n2299;
  wire [1:0] n2300;
  wire [31:0] n2301;
  wire n2303;
  wire [1:0] n2304;
  wire [1:0] n2305;
  wire [1:0] n2306;
  wire [1:0] n2307;
  wire [1:0] n2308;
  wire [31:0] n2309;
  wire n2311;
  wire [31:0] n2312;
  wire n2314;
  wire [31:0] n2315;
  wire [31:0] n2317;
  wire [10:0] n2318;
  wire [2:0] n2320;
  wire [10:0] n2321;
  wire [7:0] n2323;
  wire [31:0] n2324;
  wire [31:0] n2326;
  wire [1:0] n2327;
  wire n2328;
  wire [10:0] n2329;
  wire [1:0] n2331;
  wire n2332;
  wire n2334;
  wire [31:0] n2335;
  wire n2337;
  wire [1:0] n2338;
  wire [31:0] n2339;
  wire n2341;
  wire [1:0] n2342;
  wire [31:0] n2343;
  wire n2345;
  wire [1:0] n2346;
  wire [31:0] n2347;
  wire n2349;
  wire [1:0] n2350;
  wire [1:0] n2351;
  wire [1:0] n2352;
  wire [1:0] n2353;
  wire [1:0] n2354;
  wire [31:0] n2355;
  wire n2357;
  wire n2360;
  wire [31:0] n2361;
  wire n2363;
  wire [31:0] n2364;
  wire [31:0] n2366;
  wire [1:0] n2367;
  wire [2:0] n2369;
  wire [1:0] n2371;
  wire [7:0] n2372;
  wire n2375;
  wire [7:0] n2376;
  wire n2378;
  wire [31:0] n2379;
  wire n2381;
  wire [1:0] n2382;
  wire [31:0] n2383;
  wire n2385;
  wire [1:0] n2386;
  wire [31:0] n2387;
  wire n2389;
  wire [1:0] n2390;
  wire [31:0] n2391;
  wire n2393;
  wire [1:0] n2394;
  wire [1:0] n2395;
  wire [1:0] n2396;
  wire [1:0] n2397;
  wire [1:0] n2398;
  wire [31:0] n2399;
  wire n2401;
  wire n2404;
  wire [31:0] n2405;
  wire n2407;
  wire n2408;
  wire n2409;
  wire [1:0] n2410;
  wire n2411;
  wire [2:0] n2412;
  wire n2413;
  wire [3:0] n2414;
  wire n2415;
  wire [4:0] n2416;
  wire n2417;
  wire [5:0] n2418;
  wire n2419;
  wire [6:0] n2420;
  wire n2421;
  wire [7:0] n2422;
  wire [2:0] n2424;
  wire [10:0] n2426;
  wire [7:0] n2427;
  wire n2430;
  wire [7:0] n2431;
  wire [31:0] n2432;
  wire [31:0] n2434;
  wire [1:0] n2435;
  wire [2:0] n2436;
  wire [10:0] n2437;
  wire [1:0] n2439;
  wire [7:0] n2440;
  wire n2442;
  wire n2443;
  wire n2445;
  wire [31:0] n2446;
  wire n2448;
  wire [1:0] n2449;
  wire [31:0] n2450;
  wire n2452;
  wire [1:0] n2453;
  wire [31:0] n2454;
  wire n2456;
  wire [1:0] n2457;
  wire [31:0] n2458;
  wire n2460;
  wire [1:0] n2461;
  wire [1:0] n2462;
  wire [1:0] n2463;
  wire [1:0] n2464;
  wire [1:0] n2465;
  wire [31:0] n2466;
  wire n2468;
  wire [31:0] n2469;
  wire n2471;
  wire [31:0] n2472;
  wire [31:0] n2474;
  wire [10:0] n2475;
  wire [31:0] n2476;
  wire n2478;
  wire n2479;
  wire n2480;
  wire [1:0] n2481;
  wire n2482;
  wire [2:0] n2483;
  wire n2484;
  wire [3:0] n2485;
  wire n2486;
  wire [4:0] n2487;
  wire n2488;
  wire [5:0] n2489;
  wire n2490;
  wire [6:0] n2491;
  wire n2492;
  wire [7:0] n2493;
  wire [31:0] n2494;
  wire n2496;
  wire n2497;
  wire n2498;
  wire [1:0] n2499;
  wire n2500;
  wire [2:0] n2501;
  wire n2502;
  wire [3:0] n2503;
  wire n2504;
  wire [4:0] n2505;
  wire n2506;
  wire [5:0] n2507;
  wire n2508;
  wire [6:0] n2509;
  wire n2510;
  wire [7:0] n2511;
  wire [31:0] n2512;
  wire n2514;
  wire n2515;
  wire n2516;
  wire [1:0] n2517;
  wire n2518;
  wire [2:0] n2519;
  wire n2520;
  wire [3:0] n2521;
  wire n2522;
  wire [4:0] n2523;
  wire n2524;
  wire [5:0] n2525;
  wire n2526;
  wire [6:0] n2527;
  wire n2528;
  wire [7:0] n2529;
  wire [7:0] n2530;
  wire [7:0] n2531;
  wire [7:0] n2532;
  wire [2:0] n2534;
  wire [10:0] n2536;
  wire [7:0] n2537;
  wire [31:0] n2538;
  wire [31:0] n2540;
  wire [1:0] n2541;
  wire n2542;
  wire [10:0] n2543;
  wire [1:0] n2545;
  wire [7:0] n2546;
  wire n2548;
  wire [31:0] n2549;
  wire n2551;
  wire [31:0] n2552;
  wire [31:0] n2554;
  wire [10:0] n2555;
  wire [2:0] n2557;
  wire [10:0] n2558;
  wire n2560;
  wire [5:0] n2561;
  reg n2564;
  reg n2573;
  reg [1:0] n2577;
  reg [2:0] n2579;
  reg [10:0] n2581;
  reg [1:0] n2583;
  reg [7:0] n2585;
  reg n2589;
  reg n2593;
  reg [7:0] n2596;
  reg n2626;
  reg n2627;
  reg [1:0] n2628;
  reg [2:0] n2629;
  reg [10:0] n2630;
  reg [1:0] n2631;
  wire n2632;
  wire [7:0] n2633;
  reg [7:0] n2634;
  reg n2635;
  reg n2636;
  wire n2637;
  wire [7:0] n2638;
  reg [7:0] n2639;
  assign tx_ready = n2626; //(module output)
  assign tx_busy = n2271; //(module output)
  assign rmii_tx_en = n2627; //(module output)
  assign rmii_txd = n2628; //(module output)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:43:12 */
  always @*
    state = n2629; // (isignal)
  initial
    state = 3'b000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:45:12 */
  always @*
    byte_cnt = n2630; // (isignal)
  initial
    byte_cnt = 11'b00000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:46:12 */
  always @*
    di_bit_cnt = n2631; // (isignal)
  initial
    di_bit_cnt = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:48:12 */
  assign current_byte = n2634; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:50:12 */
  always @*
    crc_rst = n2635; // (isignal)
  initial
    crc_rst = 1'b1;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:51:12 */
  always @*
    crc_en = n2636; // (isignal)
  initial
    crc_en = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:52:12 */
  always @*
    crc_data = n2639; // (isignal)
  initial
    crc_data = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:53:12 */
  assign crc_value = u_crc_n2273; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:59:31 */
  assign n2270 = state == 3'b000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:59:20 */
  assign n2271 = n2270 ? 1'b0 : 1'b1;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:61:5 */
  crc32 u_crc (
    .clk(clk_50m),
    .rst(crc_rst),
    .en(crc_en),
    .data_in(crc_data),
    .crc_out(u_crc_n2273));
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:94:21 */
  assign n2280 = tx_start ? 3'b001 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:94:21 */
  assign n2282 = tx_start ? 11'b00000000000 : byte_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:94:21 */
  assign n2284 = tx_start ? 2'b00 : di_bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:94:21 */
  assign n2286 = tx_start ? 8'b01010101 : current_byte;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:90:17 */
  assign n2288 = state == 3'b000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:105:35 */
  assign n2289 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:105:35 */
  assign n2291 = n2289 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:105:68 */
  assign n2292 = current_byte[1:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:106:38 */
  assign n2293 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:106:38 */
  assign n2295 = n2293 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:106:71 */
  assign n2296 = current_byte[3:2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:107:38 */
  assign n2297 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:107:38 */
  assign n2299 = n2297 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:107:71 */
  assign n2300 = current_byte[5:4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:108:38 */
  assign n2301 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:108:38 */
  assign n2303 = n2301 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:108:71 */
  assign n2304 = current_byte[7:6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:108:21 */
  assign n2305 = n2303 ? n2304 : n2628;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:107:21 */
  assign n2306 = n2299 ? n2300 : n2305;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:106:21 */
  assign n2307 = n2295 ? n2296 : n2306;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:105:21 */
  assign n2308 = n2291 ? n2292 : n2307;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:111:35 */
  assign n2309 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:111:35 */
  assign n2311 = n2309 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:113:37 */
  assign n2312 = {21'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:113:37 */
  assign n2314 = n2312 == 32'b00000000000000000000000000000110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:118:50 */
  assign n2315 = {21'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:118:50 */
  assign n2317 = n2315 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:118:41 */
  assign n2318 = n2317[10:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:111:21 */
  assign n2320 = n2328 ? 3'b010 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:113:25 */
  assign n2321 = n2314 ? byte_cnt : n2318;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:111:21 */
  assign n2323 = n2332 ? 8'b11010101 : current_byte;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:121:50 */
  assign n2324 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:121:50 */
  assign n2326 = n2324 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:121:39 */
  assign n2327 = n2326[1:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:111:21 */
  assign n2328 = n2314 & n2311;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:111:21 */
  assign n2329 = n2311 ? n2321 : byte_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:111:21 */
  assign n2331 = n2311 ? 2'b00 : n2327;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:111:21 */
  assign n2332 = n2314 & n2311;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:101:17 */
  assign n2334 = state == 3'b001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:127:35 */
  assign n2335 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:127:35 */
  assign n2337 = n2335 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:127:68 */
  assign n2338 = current_byte[1:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:128:38 */
  assign n2339 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:128:38 */
  assign n2341 = n2339 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:128:71 */
  assign n2342 = current_byte[3:2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:129:38 */
  assign n2343 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:129:38 */
  assign n2345 = n2343 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:129:71 */
  assign n2346 = current_byte[5:4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:130:38 */
  assign n2347 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:130:38 */
  assign n2349 = n2347 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:130:71 */
  assign n2350 = current_byte[7:6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:130:21 */
  assign n2351 = n2349 ? n2350 : n2628;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:129:21 */
  assign n2352 = n2345 ? n2346 : n2351;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:128:21 */
  assign n2353 = n2341 ? n2342 : n2352;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:127:21 */
  assign n2354 = n2337 ? n2338 : n2353;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:134:35 */
  assign n2355 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:134:35 */
  assign n2357 = n2355 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:134:21 */
  assign n2360 = n2357 ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:138:35 */
  assign n2361 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:138:35 */
  assign n2363 = n2361 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:147:50 */
  assign n2364 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:147:50 */
  assign n2366 = n2364 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:147:39 */
  assign n2367 = n2366[1:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:138:21 */
  assign n2369 = n2363 ? 3'b011 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:138:21 */
  assign n2371 = n2363 ? 2'b00 : n2367;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:138:21 */
  assign n2372 = n2363 ? tx_data : current_byte;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:138:21 */
  assign n2375 = n2363 ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:138:21 */
  assign n2376 = n2363 ? tx_data : crc_data;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:124:17 */
  assign n2378 = state == 3'b010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:153:35 */
  assign n2379 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:153:35 */
  assign n2381 = n2379 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:153:68 */
  assign n2382 = current_byte[1:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:154:38 */
  assign n2383 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:154:38 */
  assign n2385 = n2383 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:154:71 */
  assign n2386 = current_byte[3:2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:155:38 */
  assign n2387 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:155:38 */
  assign n2389 = n2387 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:155:71 */
  assign n2390 = current_byte[5:4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:156:38 */
  assign n2391 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:156:38 */
  assign n2393 = n2391 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:156:71 */
  assign n2394 = current_byte[7:6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:156:21 */
  assign n2395 = n2393 ? n2394 : n2628;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:155:21 */
  assign n2396 = n2389 ? n2390 : n2395;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:154:21 */
  assign n2397 = n2385 ? n2386 : n2396;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:153:21 */
  assign n2398 = n2381 ? n2382 : n2397;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:160:35 */
  assign n2399 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:160:35 */
  assign n2401 = n2399 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:160:21 */
  assign n2404 = n2401 ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:164:35 */
  assign n2405 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:164:35 */
  assign n2407 = n2405 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:179:54 */
  assign n2408 = crc_value[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:179:70 */
  assign n2409 = crc_value[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:179:59 */
  assign n2410 = {n2408, n2409};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:179:86 */
  assign n2411 = crc_value[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:179:75 */
  assign n2412 = {n2410, n2411};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:179:102 */
  assign n2413 = crc_value[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:179:91 */
  assign n2414 = {n2412, n2413};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:180:54 */
  assign n2415 = crc_value[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:179:107 */
  assign n2416 = {n2414, n2415};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:180:70 */
  assign n2417 = crc_value[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:180:59 */
  assign n2418 = {n2416, n2417};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:180:86 */
  assign n2419 = crc_value[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:180:75 */
  assign n2420 = {n2418, n2419};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:180:102 */
  assign n2421 = crc_value[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:180:91 */
  assign n2422 = {n2420, n2421};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:167:25 */
  assign n2424 = tx_start ? state : 3'b100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:167:25 */
  assign n2426 = tx_start ? byte_cnt : 11'b00000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:167:25 */
  assign n2427 = tx_start ? tx_data : n2422;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:167:25 */
  assign n2430 = tx_start ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:164:21 */
  assign n2431 = n2443 ? tx_data : crc_data;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:183:50 */
  assign n2432 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:183:50 */
  assign n2434 = n2432 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:183:39 */
  assign n2435 = n2434[1:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:164:21 */
  assign n2436 = n2407 ? n2424 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:164:21 */
  assign n2437 = n2407 ? n2426 : byte_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:164:21 */
  assign n2439 = n2407 ? 2'b00 : n2435;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:164:21 */
  assign n2440 = n2407 ? n2427 : current_byte;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:164:21 */
  assign n2442 = n2407 ? n2430 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:164:21 */
  assign n2443 = tx_start & n2407;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:150:17 */
  assign n2445 = state == 3'b011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:189:35 */
  assign n2446 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:189:35 */
  assign n2448 = n2446 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:189:68 */
  assign n2449 = current_byte[1:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:190:38 */
  assign n2450 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:190:38 */
  assign n2452 = n2450 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:190:71 */
  assign n2453 = current_byte[3:2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:191:38 */
  assign n2454 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:191:38 */
  assign n2456 = n2454 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:191:71 */
  assign n2457 = current_byte[5:4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:192:38 */
  assign n2458 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:192:38 */
  assign n2460 = n2458 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:192:71 */
  assign n2461 = current_byte[7:6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:192:21 */
  assign n2462 = n2460 ? n2461 : n2628;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:191:21 */
  assign n2463 = n2456 ? n2457 : n2462;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:190:21 */
  assign n2464 = n2452 ? n2453 : n2463;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:189:21 */
  assign n2465 = n2448 ? n2449 : n2464;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:195:35 */
  assign n2466 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:195:35 */
  assign n2468 = n2466 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:197:37 */
  assign n2469 = {21'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:197:37 */
  assign n2471 = n2469 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:202:50 */
  assign n2472 = {21'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:202:50 */
  assign n2474 = n2472 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:202:41 */
  assign n2475 = n2474[10:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:204:41 */
  assign n2476 = {21'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:204:41 */
  assign n2478 = n2476 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:205:58 */
  assign n2479 = crc_value[16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:205:74 */
  assign n2480 = crc_value[17]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:205:63 */
  assign n2481 = {n2479, n2480};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:205:90 */
  assign n2482 = crc_value[18]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:205:79 */
  assign n2483 = {n2481, n2482};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:205:106 */
  assign n2484 = crc_value[19]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:205:95 */
  assign n2485 = {n2483, n2484};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:206:58 */
  assign n2486 = crc_value[20]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:205:111 */
  assign n2487 = {n2485, n2486};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:206:74 */
  assign n2488 = crc_value[21]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:206:63 */
  assign n2489 = {n2487, n2488};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:206:90 */
  assign n2490 = crc_value[22]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:206:79 */
  assign n2491 = {n2489, n2490};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:206:106 */
  assign n2492 = crc_value[23]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:206:95 */
  assign n2493 = {n2491, n2492};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:207:44 */
  assign n2494 = {21'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:207:44 */
  assign n2496 = n2494 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:208:58 */
  assign n2497 = crc_value[8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:208:73 */
  assign n2498 = crc_value[9]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:208:62 */
  assign n2499 = {n2497, n2498};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:208:88 */
  assign n2500 = crc_value[10]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:208:77 */
  assign n2501 = {n2499, n2500};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:208:104 */
  assign n2502 = crc_value[11]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:208:93 */
  assign n2503 = {n2501, n2502};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:209:58 */
  assign n2504 = crc_value[12]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:208:109 */
  assign n2505 = {n2503, n2504};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:209:74 */
  assign n2506 = crc_value[13]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:209:63 */
  assign n2507 = {n2505, n2506};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:209:90 */
  assign n2508 = crc_value[14]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:209:79 */
  assign n2509 = {n2507, n2508};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:209:106 */
  assign n2510 = crc_value[15]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:209:95 */
  assign n2511 = {n2509, n2510};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:210:44 */
  assign n2512 = {21'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:210:44 */
  assign n2514 = n2512 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:211:58 */
  assign n2515 = crc_value[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:211:73 */
  assign n2516 = crc_value[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:211:62 */
  assign n2517 = {n2515, n2516};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:211:88 */
  assign n2518 = crc_value[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:211:77 */
  assign n2519 = {n2517, n2518};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:211:103 */
  assign n2520 = crc_value[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:211:92 */
  assign n2521 = {n2519, n2520};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:212:58 */
  assign n2522 = crc_value[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:211:107 */
  assign n2523 = {n2521, n2522};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:212:73 */
  assign n2524 = crc_value[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:212:62 */
  assign n2525 = {n2523, n2524};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:212:88 */
  assign n2526 = crc_value[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:212:77 */
  assign n2527 = {n2525, n2526};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:212:103 */
  assign n2528 = crc_value[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:212:92 */
  assign n2529 = {n2527, n2528};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:210:29 */
  assign n2530 = n2514 ? n2529 : current_byte;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:207:29 */
  assign n2531 = n2496 ? n2511 : n2530;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:204:29 */
  assign n2532 = n2478 ? n2493 : n2531;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:195:21 */
  assign n2534 = n2542 ? 3'b101 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:197:25 */
  assign n2536 = n2471 ? 11'b00000000000 : n2475;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:197:25 */
  assign n2537 = n2471 ? current_byte : n2532;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:216:50 */
  assign n2538 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:216:50 */
  assign n2540 = n2538 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:216:39 */
  assign n2541 = n2540[1:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:195:21 */
  assign n2542 = n2471 & n2468;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:195:21 */
  assign n2543 = n2468 ? n2536 : byte_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:195:21 */
  assign n2545 = n2468 ? 2'b00 : n2541;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:195:21 */
  assign n2546 = n2468 ? n2537 : current_byte;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:186:17 */
  assign n2548 = state == 3'b100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:224:33 */
  assign n2549 = {21'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:224:33 */
  assign n2551 = n2549 == 32'b00000000000000000000000000110000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:227:46 */
  assign n2552 = {21'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:227:46 */
  assign n2554 = n2552 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:227:37 */
  assign n2555 = n2554[10:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:224:21 */
  assign n2557 = n2551 ? 3'b000 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:224:21 */
  assign n2558 = n2551 ? byte_cnt : n2555;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:219:17 */
  assign n2560 = state == 3'b101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  assign n2561 = {n2560, n2548, n2445, n2378, n2334, n2288};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  always @*
    case (n2561)
      6'b100000: n2564 = 1'b0;
      6'b010000: n2564 = 1'b0;
      6'b001000: n2564 = n2404;
      6'b000100: n2564 = n2360;
      6'b000010: n2564 = 1'b0;
      6'b000001: n2564 = 1'b0;
      default: n2564 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  always @*
    case (n2561)
      6'b100000: n2573 = 1'b0;
      6'b010000: n2573 = 1'b1;
      6'b001000: n2573 = 1'b1;
      6'b000100: n2573 = 1'b1;
      6'b000010: n2573 = 1'b1;
      6'b000001: n2573 = 1'b0;
      default: n2573 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  always @*
    case (n2561)
      6'b100000: n2577 = 2'b00;
      6'b010000: n2577 = n2465;
      6'b001000: n2577 = n2398;
      6'b000100: n2577 = n2354;
      6'b000010: n2577 = n2308;
      6'b000001: n2577 = 2'b00;
      default: n2577 = 2'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  always @*
    case (n2561)
      6'b100000: n2579 = n2557;
      6'b010000: n2579 = n2534;
      6'b001000: n2579 = n2436;
      6'b000100: n2579 = n2369;
      6'b000010: n2579 = n2320;
      6'b000001: n2579 = n2280;
      default: n2579 = 3'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  always @*
    case (n2561)
      6'b100000: n2581 = n2558;
      6'b010000: n2581 = n2543;
      6'b001000: n2581 = n2437;
      6'b000100: n2581 = byte_cnt;
      6'b000010: n2581 = n2329;
      6'b000001: n2581 = n2282;
      default: n2581 = 11'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  always @*
    case (n2561)
      6'b100000: n2583 = di_bit_cnt;
      6'b010000: n2583 = n2545;
      6'b001000: n2583 = n2439;
      6'b000100: n2583 = n2371;
      6'b000010: n2583 = n2331;
      6'b000001: n2583 = n2284;
      default: n2583 = 2'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  always @*
    case (n2561)
      6'b100000: n2585 = current_byte;
      6'b010000: n2585 = n2546;
      6'b001000: n2585 = n2440;
      6'b000100: n2585 = n2372;
      6'b000010: n2585 = n2323;
      6'b000001: n2585 = n2286;
      default: n2585 = 8'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  always @*
    case (n2561)
      6'b100000: n2589 = 1'b0;
      6'b010000: n2589 = 1'b0;
      6'b001000: n2589 = 1'b0;
      6'b000100: n2589 = 1'b0;
      6'b000010: n2589 = 1'b0;
      6'b000001: n2589 = 1'b1;
      default: n2589 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  always @*
    case (n2561)
      6'b100000: n2593 = 1'b0;
      6'b010000: n2593 = 1'b0;
      6'b001000: n2593 = n2442;
      6'b000100: n2593 = n2375;
      6'b000010: n2593 = 1'b0;
      6'b000001: n2593 = 1'b0;
      default: n2593 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  always @*
    case (n2561)
      6'b100000: n2596 = crc_data;
      6'b010000: n2596 = crc_data;
      6'b001000: n2596 = n2431;
      6'b000100: n2596 = n2376;
      6'b000010: n2596 = crc_data;
      6'b000001: n2596 = crc_data;
      default: n2596 = 8'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n2626 <= 1'b0;
    else
      n2626 <= n2564;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n2627 <= 1'b0;
    else
      n2627 <= n2573;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n2628 <= 2'b00;
    else
      n2628 <= n2577;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n2629 <= 3'b000;
    else
      n2629 <= n2579;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n2630 <= 11'b00000000000;
    else
      n2630 <= n2581;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n2631 <= 2'b00;
    else
      n2631 <= n2583;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:48:12 */
  assign n2632 = ~rst;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  assign n2633 = n2632 ? n2585 : current_byte;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  always @(posedge clk_50m)
    n2634 <= n2633;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n2635 <= 1'b1;
    else
      n2635 <= n2589;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n2636 <= 1'b0;
    else
      n2636 <= n2593;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:52:12 */
  assign n2637 = ~rst;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  assign n2638 = n2637 ? n2596 : crc_data;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  always @(posedge clk_50m)
    n2639 <= n2638;
  initial
    n2639 = 8'b00000000;
endmodule
