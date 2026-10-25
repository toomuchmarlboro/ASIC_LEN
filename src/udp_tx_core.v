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
  wire [15:0] n2364;
  wire [31:0] n2366;
  wire [31:0] n2367;
  wire [15:0] n2369;
  wire [31:0] n2370;
  wire [31:0] n2371;
  wire [15:0] n2372;
  wire [31:0] n2373;
  wire [31:0] n2374;
  wire [15:0] n2375;
  wire [31:0] n2376;
  wire [31:0] n2377;
  wire [31:0] n2379;
  wire [31:0] n2381;
  wire [31:0] n2382;
  wire [31:0] n2384;
  wire [31:0] n2386;
  wire [31:0] n2387;
  wire [15:0] n2388;
  wire [15:0] n2389;
  wire n2393;
  wire n2396;
  wire [7:0] n2404;
  wire n2406;
  wire [7:0] n2407;
  wire n2409;
  wire [7:0] n2410;
  wire n2412;
  wire [7:0] n2413;
  wire n2415;
  wire [7:0] n2416;
  wire n2418;
  wire [7:0] n2419;
  wire n2421;
  wire [7:0] n2422;
  wire n2424;
  wire [7:0] n2425;
  wire n2427;
  wire [7:0] n2428;
  wire n2430;
  wire [7:0] n2431;
  wire n2433;
  wire [7:0] n2434;
  wire n2436;
  wire [7:0] n2437;
  wire n2439;
  wire n2441;
  wire n2443;
  wire n2445;
  wire n2447;
  wire n2449;
  wire n2451;
  wire n2453;
  wire n2455;
  wire n2457;
  wire n2459;
  wire n2461;
  wire n2463;
  wire [7:0] n2464;
  wire n2466;
  wire [7:0] n2467;
  wire n2469;
  wire [7:0] n2470;
  wire n2472;
  wire [7:0] n2473;
  wire n2475;
  wire [7:0] n2476;
  wire n2478;
  wire [7:0] n2479;
  wire n2481;
  wire [7:0] n2482;
  wire n2484;
  wire [7:0] n2485;
  wire n2487;
  wire [7:0] n2488;
  wire n2490;
  wire [7:0] n2491;
  wire n2493;
  wire [7:0] n2494;
  wire n2496;
  wire [7:0] n2497;
  wire n2499;
  wire [7:0] n2500;
  wire n2502;
  wire [7:0] n2503;
  wire n2505;
  wire n2507;
  wire n2509;
  wire n2511;
  wire n2513;
  wire [41:0] n2514;
  reg [7:0] n2531;
  wire [7:0] n2536;
  wire n2538;
  wire [8:0] n2540;
  wire n2542;
  wire n2544;
  wire [31:0] n2545;
  wire n2547;
  wire [31:0] n2548;
  wire [31:0] n2550;
  wire [8:0] n2551;
  wire [31:0] n2552;
  wire n2554;
  wire [31:0] n2555;
  wire n2557;
  wire n2558;
  wire n2561;
  wire n2563;
  wire [7:0] n2564;
  wire n2566;
  wire [8:0] n2568;
  wire n2570;
  wire n2572;
  wire [7:0] n2573;
  wire n2574;
  wire [8:0] n2575;
  wire n2576;
  wire n2578;
  wire [1:0] n2579;
  reg n2582;
  reg [7:0] n2585;
  reg n2587;
  reg [8:0] n2589;
  reg n2591;
  reg n2608;
  reg [7:0] n2609;
  reg n2610;
  reg n2611;
  reg n2612;
  reg n2613;
  reg n2614;
  reg [8:0] n2615;
  reg n2616;
  assign fifo_rd_en = n2608; //(module output)
  assign tx_start = tx_req; //(module output)
  assign tx_data = n2609; //(module output)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:42:12 */
  always @*
    sync_ready_1 = n2610; // (isignal)
  initial
    sync_ready_1 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:43:12 */
  always @*
    sync_ready_2 = n2611; // (isignal)
  initial
    sync_ready_2 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:44:12 */
  always @*
    sync_ready_3 = n2612; // (isignal)
  initial
    sync_ready_3 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:45:12 */
  always @*
    trigger = n2613; // (isignal)
  initial
    trigger = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:48:12 */
  always @*
    state = n2614; // (isignal)
  initial
    state = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:59:12 */
  always @*
    byte_cnt = n2615; // (isignal)
  initial
    byte_cnt = 9'b000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:60:12 */
  always @*
    tx_req = n2616; // (isignal)
  initial
    tx_req = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:61:12 */
  assign next_byte = n2531; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:83:12 */
  assign ip_checksum = n2389; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:44:30 */
  assign n2364 = fpga_ip[31:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:44:16 */
  assign n2366 = {16'b0, n2364};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:44:16 */
  assign n2367 = 32'b00000000000000001100011011000111 + n2366;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:45:30 */
  assign n2369 = fpga_ip[15:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:45:16 */
  assign n2370 = {16'b0, n2369};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:45:16 */
  assign n2371 = n2367 + n2370;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:46:30 */
  assign n2372 = pc_ip[31:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:46:16 */
  assign n2373 = {16'b0, n2372};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:46:16 */
  assign n2374 = n2371 + n2373;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:47:30 */
  assign n2375 = pc_ip[15:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:47:16 */
  assign n2376 = {16'b0, n2375};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:47:16 */
  assign n2377 = n2374 + n2376;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:52:17 */
  assign n2379 = n2377 & 32'b00000000000000001111111111111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:52:39 */
  assign n2381 = n2377 >> 32'b00000000000000000000000000010000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:52:34 */
  assign n2382 = n2379 + n2381;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:53:17 */
  assign n2384 = n2382 & 32'b00000000000000001111111111111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:53:39 */
  assign n2386 = n2382 >> 32'b00000000000000000000000000010000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:53:34 */
  assign n2387 = n2384 + n2386;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:55:38 */
  assign n2388 = n2387[15:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/net_pkg.vhd:55:33 */
  assign n2389 = ~n2388;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:98:29 */
  assign n2393 = sync_ready_2 != sync_ready_3;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:98:13 */
  assign n2396 = n2393 ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:116:43 */
  assign n2404 = pc_mac[47:40]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:116:13 */
  assign n2406 = byte_cnt == 9'b000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:117:43 */
  assign n2407 = pc_mac[39:32]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:117:13 */
  assign n2409 = byte_cnt == 9'b000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:118:43 */
  assign n2410 = pc_mac[31:24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:118:13 */
  assign n2412 = byte_cnt == 9'b000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:119:43 */
  assign n2413 = pc_mac[23:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:119:13 */
  assign n2415 = byte_cnt == 9'b000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:120:43 */
  assign n2416 = pc_mac[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:120:13 */
  assign n2418 = byte_cnt == 9'b000000100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:121:43 */
  assign n2419 = pc_mac[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:121:13 */
  assign n2421 = byte_cnt == 9'b000000101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:122:45 */
  assign n2422 = fpga_mac[47:40]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:122:13 */
  assign n2424 = byte_cnt == 9'b000000110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:123:45 */
  assign n2425 = fpga_mac[39:32]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:123:13 */
  assign n2427 = byte_cnt == 9'b000000111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:124:45 */
  assign n2428 = fpga_mac[31:24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:124:13 */
  assign n2430 = byte_cnt == 9'b000001000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:125:45 */
  assign n2431 = fpga_mac[23:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:125:13 */
  assign n2433 = byte_cnt == 9'b000001001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:126:45 */
  assign n2434 = fpga_mac[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:126:13 */
  assign n2436 = byte_cnt == 9'b000001010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:127:45 */
  assign n2437 = fpga_mac[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:127:13 */
  assign n2439 = byte_cnt == 9'b000001011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:128:13 */
  assign n2441 = byte_cnt == 9'b000001100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:129:13 */
  assign n2443 = byte_cnt == 9'b000001101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:132:13 */
  assign n2445 = byte_cnt == 9'b000001110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:133:13 */
  assign n2447 = byte_cnt == 9'b000001111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:134:13 */
  assign n2449 = byte_cnt == 9'b000010000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:135:13 */
  assign n2451 = byte_cnt == 9'b000010001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:136:13 */
  assign n2453 = byte_cnt == 9'b000010010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:137:13 */
  assign n2455 = byte_cnt == 9'b000010011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:138:13 */
  assign n2457 = byte_cnt == 9'b000010100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:139:13 */
  assign n2459 = byte_cnt == 9'b000010101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:140:13 */
  assign n2461 = byte_cnt == 9'b000010110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:141:13 */
  assign n2463 = byte_cnt == 9'b000010111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:142:48 */
  assign n2464 = ip_checksum[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:142:13 */
  assign n2466 = byte_cnt == 9'b000011000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:143:48 */
  assign n2467 = ip_checksum[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:143:13 */
  assign n2469 = byte_cnt == 9'b000011001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:144:44 */
  assign n2470 = fpga_ip[31:24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:144:13 */
  assign n2472 = byte_cnt == 9'b000011010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:145:44 */
  assign n2473 = fpga_ip[23:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:145:13 */
  assign n2475 = byte_cnt == 9'b000011011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:146:44 */
  assign n2476 = fpga_ip[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:146:13 */
  assign n2478 = byte_cnt == 9'b000011100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:147:44 */
  assign n2479 = fpga_ip[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:147:13 */
  assign n2481 = byte_cnt == 9'b000011101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:148:42 */
  assign n2482 = pc_ip[31:24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:148:13 */
  assign n2484 = byte_cnt == 9'b000011110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:149:42 */
  assign n2485 = pc_ip[23:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:149:13 */
  assign n2487 = byte_cnt == 9'b000011111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:150:42 */
  assign n2488 = pc_ip[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:150:13 */
  assign n2490 = byte_cnt == 9'b000100000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:151:42 */
  assign n2491 = pc_ip[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:151:13 */
  assign n2493 = byte_cnt == 9'b000100001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:154:45 */
  assign n2494 = udp_port[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:154:13 */
  assign n2496 = byte_cnt == 9'b000100010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:155:45 */
  assign n2497 = udp_port[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:155:13 */
  assign n2499 = byte_cnt == 9'b000100011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:156:45 */
  assign n2500 = udp_port[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:156:13 */
  assign n2502 = byte_cnt == 9'b000100100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:157:45 */
  assign n2503 = udp_port[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:157:13 */
  assign n2505 = byte_cnt == 9'b000100101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:158:13 */
  assign n2507 = byte_cnt == 9'b000100110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:159:13 */
  assign n2509 = byte_cnt == 9'b000100111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:160:13 */
  assign n2511 = byte_cnt == 9'b000101000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:161:13 */
  assign n2513 = byte_cnt == 9'b000101001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:114:9 */
  assign n2514 = {n2513, n2511, n2509, n2507, n2505, n2502, n2499, n2496, n2493, n2490, n2487, n2484, n2481, n2478, n2475, n2472, n2469, n2466, n2463, n2461, n2459, n2457, n2455, n2453, n2451, n2449, n2447, n2445, n2443, n2441, n2439, n2436, n2433, n2430, n2427, n2424, n2421, n2418, n2415, n2412, n2409, n2406};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:114:9 */
  always @*
    case (n2514)
      42'b100000000000000000000000000000000000000000: n2531 = 8'b00000000;
      42'b010000000000000000000000000000000000000000: n2531 = 8'b00000000;
      42'b001000000000000000000000000000000000000000: n2531 = 8'b10100010;
      42'b000100000000000000000000000000000000000000: n2531 = 8'b00000001;
      42'b000010000000000000000000000000000000000000: n2531 = n2503;
      42'b000001000000000000000000000000000000000000: n2531 = n2500;
      42'b000000100000000000000000000000000000000000: n2531 = n2497;
      42'b000000010000000000000000000000000000000000: n2531 = n2494;
      42'b000000001000000000000000000000000000000000: n2531 = n2491;
      42'b000000000100000000000000000000000000000000: n2531 = n2488;
      42'b000000000010000000000000000000000000000000: n2531 = n2485;
      42'b000000000001000000000000000000000000000000: n2531 = n2482;
      42'b000000000000100000000000000000000000000000: n2531 = n2479;
      42'b000000000000010000000000000000000000000000: n2531 = n2476;
      42'b000000000000001000000000000000000000000000: n2531 = n2473;
      42'b000000000000000100000000000000000000000000: n2531 = n2470;
      42'b000000000000000010000000000000000000000000: n2531 = n2467;
      42'b000000000000000001000000000000000000000000: n2531 = n2464;
      42'b000000000000000000100000000000000000000000: n2531 = 8'b00010001;
      42'b000000000000000000010000000000000000000000: n2531 = 8'b01000000;
      42'b000000000000000000001000000000000000000000: n2531 = 8'b00000000;
      42'b000000000000000000000100000000000000000000: n2531 = 8'b01000000;
      42'b000000000000000000000010000000000000000000: n2531 = 8'b00000000;
      42'b000000000000000000000001000000000000000000: n2531 = 8'b00000000;
      42'b000000000000000000000000100000000000000000: n2531 = 8'b10110110;
      42'b000000000000000000000000010000000000000000: n2531 = 8'b00000001;
      42'b000000000000000000000000001000000000000000: n2531 = 8'b00000000;
      42'b000000000000000000000000000100000000000000: n2531 = 8'b01000101;
      42'b000000000000000000000000000010000000000000: n2531 = 8'b00000000;
      42'b000000000000000000000000000001000000000000: n2531 = 8'b00001000;
      42'b000000000000000000000000000000100000000000: n2531 = n2437;
      42'b000000000000000000000000000000010000000000: n2531 = n2434;
      42'b000000000000000000000000000000001000000000: n2531 = n2431;
      42'b000000000000000000000000000000000100000000: n2531 = n2428;
      42'b000000000000000000000000000000000010000000: n2531 = n2425;
      42'b000000000000000000000000000000000001000000: n2531 = n2422;
      42'b000000000000000000000000000000000000100000: n2531 = n2419;
      42'b000000000000000000000000000000000000010000: n2531 = n2416;
      42'b000000000000000000000000000000000000001000: n2531 = n2413;
      42'b000000000000000000000000000000000000000100: n2531 = n2410;
      42'b000000000000000000000000000000000000000010: n2531 = n2407;
      42'b000000000000000000000000000000000000000001: n2531 = n2404;
      default: n2531 = fifo_rd_data;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:187:21 */
  assign n2536 = trigger ? next_byte : n2609;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:187:21 */
  assign n2538 = trigger ? 1'b1 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:187:21 */
  assign n2540 = trigger ? 9'b000000001 : byte_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:187:21 */
  assign n2542 = trigger ? 1'b1 : tx_req;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:186:17 */
  assign n2544 = state == 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:200:37 */
  assign n2545 = {23'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:200:37 */
  assign n2547 = n2545 == 32'b00000000000000000000000111000100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:209:50 */
  assign n2548 = {23'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:209:50 */
  assign n2550 = n2548 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:209:41 */
  assign n2551 = n2550[8:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:215:41 */
  assign n2552 = {23'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:215:41 */
  assign n2554 = $signed(n2552) >= $signed(32'b00000000000000000000000000101001);
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:215:71 */
  assign n2555 = {23'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:215:71 */
  assign n2557 = $signed(n2555) <= $signed(32'b00000000000000000000000111000010);
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:215:58 */
  assign n2558 = n2557 & n2554;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:215:29 */
  assign n2561 = n2558 ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:200:25 */
  assign n2563 = n2547 ? 1'b0 : n2561;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:200:25 */
  assign n2564 = n2547 ? n2609 : next_byte;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:199:21 */
  assign n2566 = n2574 ? 1'b0 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:200:25 */
  assign n2568 = n2547 ? 9'b000000000 : n2551;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:199:21 */
  assign n2570 = n2576 ? 1'b0 : tx_req;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:199:21 */
  assign n2572 = tx_ready ? n2563 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:199:21 */
  assign n2573 = tx_ready ? n2564 : n2609;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:199:21 */
  assign n2574 = n2547 & tx_ready;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:199:21 */
  assign n2575 = tx_ready ? n2568 : byte_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:199:21 */
  assign n2576 = n2547 & tx_ready;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:198:17 */
  assign n2578 = state == 1'b1;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:185:13 */
  assign n2579 = {n2578, n2544};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:185:13 */
  always @*
    case (n2579)
      2'b10: n2582 = n2572;
      2'b01: n2582 = 1'b0;
      default: n2582 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:185:13 */
  always @*
    case (n2579)
      2'b10: n2585 = n2573;
      2'b01: n2585 = n2536;
      default: n2585 = 8'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:185:13 */
  always @*
    case (n2579)
      2'b10: n2587 = n2566;
      2'b01: n2587 = n2538;
      default: n2587 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:185:13 */
  always @*
    case (n2579)
      2'b10: n2589 = n2575;
      2'b01: n2589 = n2540;
      default: n2589 = 9'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:185:13 */
  always @*
    case (n2579)
      2'b10: n2591 = n2570;
      2'b01: n2591 = n2542;
      default: n2591 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:181:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n2608 <= 1'b0;
    else
      n2608 <= n2582;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:181:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n2609 <= 8'b00000000;
    else
      n2609 <= n2585;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:92:9 */
  always @(posedge clk_50m)
    n2610 <= packet_ready;
  initial
    n2610 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:92:9 */
  always @(posedge clk_50m)
    n2611 <= sync_ready_1;
  initial
    n2611 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:92:9 */
  always @(posedge clk_50m)
    n2612 <= sync_ready_2;
  initial
    n2612 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:92:9 */
  always @(posedge clk_50m)
    n2613 <= n2396;
  initial
    n2613 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:181:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n2614 <= 1'b0;
    else
      n2614 <= n2587;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:181:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n2615 <= 9'b000000000;
    else
      n2615 <= n2589;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_tx_core.vhd:181:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n2616 <= 1'b0;
    else
      n2616 <= n2591;
endmodule
