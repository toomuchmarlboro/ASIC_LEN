// DO NOT EDIT. Regenerate with synth/convert_vhdl.sh; see notes/conversion.md.
// Generated from legacy/rtl/arp_responder.vhd,
// by `ghdl --synth --std=08 --latches --out=verilog top_system`, which converts
// the whole hierarchy in one pass so the top's generic values are applied.
// Source: UATR_TDM commit c1fc108c68fad7cef11b884a3e889c5dd4281cc6, vendored in legacy/rtl.
// GHDL 6.0.0 (mcode). Module names are the VHDL entity names; GHDL's
// architecture/generic suffixes are stripped.

module arp_responder
  (input  clk_50m,
   input  rst,
   input  [47:0] fpga_mac,
   input  [31:0] fpga_ip,
   input  [31:0] pc_ip,
   output [47:0] learn_mac,
   output learn_valid,
   input  [7:0] rx_data,
   input  rx_valid,
   input  rx_end,
   input  rx_error,
   output arp_tx_req,
   output [7:0] arp_tx_data,
   input  tx_ready);
  reg [1:0] rx_state;
  reg [6:0] rx_byte_cnt;
  reg is_arp_req;
  reg [47:0] req_mac;
  reg [31:0] req_ip;
  reg tx_state;
  reg [5:0] tx_byte_cnt;
  reg send_reply;
  wire [1:0] n2633;
  wire [6:0] n2636;
  wire n2639;
  wire [31:0] n2640;
  wire n2642;
  wire [31:0] n2643;
  wire n2645;
  wire [31:0] n2646;
  wire n2648;
  wire [31:0] n2649;
  wire n2651;
  wire [31:0] n2652;
  wire n2654;
  wire [31:0] n2655;
  wire n2657;
  wire [31:0] n2658;
  wire n2660;
  wire n2662;
  wire n2663;
  wire [31:0] n2664;
  wire n2666;
  wire n2668;
  wire n2669;
  wire [31:0] n2670;
  wire n2672;
  wire n2674;
  wire n2675;
  wire [31:0] n2676;
  wire n2678;
  wire n2680;
  wire n2681;
  wire [31:0] n2682;
  wire n2684;
  wire n2686;
  wire n2687;
  wire [31:0] n2688;
  wire n2690;
  wire n2692;
  wire n2693;
  wire [31:0] n2694;
  wire n2696;
  wire n2698;
  wire n2699;
  wire [31:0] n2700;
  wire n2702;
  wire n2704;
  wire n2705;
  wire [31:0] n2706;
  wire n2708;
  wire [31:0] n2709;
  wire n2711;
  wire [31:0] n2712;
  wire n2714;
  wire [31:0] n2715;
  wire n2717;
  wire [31:0] n2718;
  wire n2720;
  wire [7:0] n2721;
  wire n2722;
  wire n2723;
  wire [31:0] n2724;
  wire n2726;
  wire [7:0] n2727;
  wire n2728;
  wire n2729;
  wire [31:0] n2730;
  wire n2732;
  wire [7:0] n2733;
  wire n2734;
  wire n2735;
  wire [31:0] n2736;
  wire n2738;
  wire [7:0] n2739;
  wire n2740;
  wire n2741;
  wire n2743;
  wire n2745;
  wire n2747;
  wire n2749;
  wire n2750;
  wire [7:0] n2751;
  wire [7:0] n2752;
  wire n2753;
  wire [7:0] n2754;
  wire [7:0] n2755;
  wire [7:0] n2756;
  wire [7:0] n2757;
  wire n2758;
  wire [15:0] n2759;
  wire [15:0] n2760;
  wire [15:0] n2761;
  wire [7:0] n2762;
  wire [7:0] n2763;
  wire n2764;
  wire [23:0] n2765;
  wire [23:0] n2766;
  wire [23:0] n2767;
  wire [7:0] n2768;
  wire [7:0] n2769;
  wire n2771;
  wire [31:0] n2772;
  wire [31:0] n2773;
  wire n2775;
  wire [31:0] n2776;
  wire n2778;
  wire [31:0] n2779;
  wire n2781;
  wire [31:0] n2782;
  wire n2784;
  wire [31:0] n2785;
  wire n2787;
  wire [31:0] n2788;
  wire n2790;
  wire [31:0] n2791;
  wire n2793;
  wire [31:0] n2794;
  wire n2795;
  wire [7:0] n2796;
  wire [7:0] n2797;
  wire [31:0] n2798;
  wire n2799;
  wire [7:0] n2800;
  wire [7:0] n2801;
  wire [7:0] n2802;
  wire [7:0] n2803;
  wire [31:0] n2804;
  wire n2805;
  wire [15:0] n2806;
  wire [15:0] n2807;
  wire [15:0] n2808;
  wire [7:0] n2809;
  wire [7:0] n2810;
  wire [31:0] n2811;
  wire n2812;
  wire [23:0] n2813;
  wire [23:0] n2814;
  wire [23:0] n2815;
  wire [7:0] n2816;
  wire [7:0] n2817;
  wire [31:0] n2818;
  wire n2819;
  wire [31:0] n2820;
  wire [31:0] n2821;
  wire [31:0] n2822;
  wire [7:0] n2823;
  wire [7:0] n2824;
  wire [31:0] n2825;
  wire n2826;
  wire [39:0] n2827;
  wire [39:0] n2828;
  wire [39:0] n2829;
  wire [7:0] n2830;
  wire [7:0] n2831;
  wire [31:0] n2832;
  wire [31:0] n2833;
  wire n2835;
  wire [31:0] n2836;
  wire [31:0] n2838;
  wire [6:0] n2839;
  wire [1:0] n2841;
  wire [6:0] n2842;
  wire n2843;
  wire [6:0] n2844;
  wire n2845;
  wire [47:0] n2846;
  wire [47:0] n2847;
  wire [31:0] n2848;
  wire [1:0] n2850;
  wire [6:0] n2851;
  wire n2852;
  wire [47:0] n2853;
  wire [31:0] n2854;
  wire n2856;
  wire n2857;
  wire n2858;
  wire n2859;
  wire n2862;
  wire n2864;
  wire n2867;
  wire n2869;
  wire [1:0] n2871;
  wire n2873;
  wire n2875;
  wire [2:0] n2876;
  reg n2879;
  reg [1:0] n2882;
  reg [6:0] n2884;
  reg n2887;
  reg [47:0] n2889;
  reg [31:0] n2891;
  reg n2894;
  wire n2897;
  wire [1:0] n2899;
  wire [6:0] n2901;
  wire n2903;
  wire [47:0] n2904;
  wire [31:0] n2905;
  wire n2907;
  wire [7:0] n2919;
  wire n2922;
  wire [7:0] n2924;
  wire n2926;
  wire [5:0] n2928;
  wire n2930;
  wire [31:0] n2931;
  wire n2933;
  wire n2934;
  wire [7:0] n2935;
  wire n2937;
  wire [7:0] n2938;
  wire n2940;
  wire [7:0] n2941;
  wire n2943;
  wire [7:0] n2944;
  wire n2946;
  wire [7:0] n2947;
  wire n2949;
  wire [7:0] n2950;
  wire n2952;
  wire [7:0] n2953;
  wire n2955;
  wire [7:0] n2956;
  wire n2958;
  wire [7:0] n2959;
  wire n2961;
  wire [7:0] n2962;
  wire n2964;
  wire [7:0] n2965;
  wire n2967;
  wire n2969;
  wire n2971;
  wire n2973;
  wire n2975;
  wire n2977;
  wire n2979;
  wire n2981;
  wire n2983;
  wire n2985;
  wire n2987;
  wire [7:0] n2988;
  wire n2990;
  wire [7:0] n2991;
  wire n2993;
  wire [7:0] n2994;
  wire n2996;
  wire [7:0] n2997;
  wire n2999;
  wire [7:0] n3000;
  wire n3002;
  wire [7:0] n3003;
  wire n3005;
  wire [7:0] n3006;
  wire n3008;
  wire [7:0] n3009;
  wire n3011;
  wire [7:0] n3012;
  wire n3014;
  wire [7:0] n3015;
  wire n3017;
  wire [7:0] n3018;
  wire n3020;
  wire [7:0] n3021;
  wire n3023;
  wire [7:0] n3024;
  wire n3026;
  wire [7:0] n3027;
  wire n3029;
  wire [7:0] n3030;
  wire n3032;
  wire [7:0] n3033;
  wire n3035;
  wire [7:0] n3036;
  wire n3038;
  wire [7:0] n3039;
  wire n3041;
  wire [7:0] n3042;
  wire n3044;
  wire [7:0] n3045;
  wire n3047;
  wire n3050;
  wire n3051;
  wire n3052;
  wire [41:0] n3053;
  reg [7:0] n3066;
  wire [31:0] n3067;
  wire [31:0] n3069;
  wire [5:0] n3070;
  wire [7:0] n3071;
  wire [5:0] n3072;
  wire n3074;
  wire [7:0] n3075;
  wire n3077;
  wire [5:0] n3079;
  wire n3081;
  wire [1:0] n3082;
  reg n3084;
  reg [7:0] n3086;
  reg n3088;
  reg [5:0] n3090;
  wire n3092;
  wire [7:0] n3094;
  wire n3096;
  wire [5:0] n3098;
  reg n3104;
  reg n3105;
  reg [7:0] n3106;
  reg [1:0] n3107;
  reg [6:0] n3108;
  reg n3109;
  reg [47:0] n3110;
  reg [31:0] n3111;
  reg n3112;
  reg [5:0] n3113;
  reg n3114;
  assign learn_mac = req_mac; //(module output)
  assign learn_valid = n3104; //(module output)
  assign arp_tx_req = n3105; //(module output)
  assign arp_tx_data = n3106; //(module output)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:39:12 */
  always @*
    rx_state = n3107; // (isignal)
  initial
    rx_state = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:41:12 */
  always @*
    rx_byte_cnt = n3108; // (isignal)
  initial
    rx_byte_cnt = 7'b0000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:42:12 */
  always @*
    is_arp_req = n3109; // (isignal)
  initial
    is_arp_req = 1'b1;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:45:12 */
  always @*
    req_mac = n3110; // (isignal)
  initial
    req_mac = 48'b000000000000000000000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:46:12 */
  always @*
    req_ip = n3111; // (isignal)
  initial
    req_ip = 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:50:12 */
  always @*
    tx_state = n3112; // (isignal)
  initial
    tx_state = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:59:12 */
  always @*
    tx_byte_cnt = n3113; // (isignal)
  initial
    tx_byte_cnt = 6'b000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:60:12 */
  always @*
    send_reply = n3114; // (isignal)
  initial
    send_reply = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:87:25 */
  assign n2633 = rx_valid ? 2'b01 : rx_state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:87:25 */
  assign n2636 = rx_valid ? 7'b0000001 : 7'b0000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:84:21 */
  assign n2639 = rx_state == 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:101:44 */
  assign n2640 = {25'b0, rx_byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:101:44 */
  assign n2642 = n2640 == 32'b00000000000000000000000000000110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:102:47 */
  assign n2643 = {25'b0, rx_byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:102:47 */
  assign n2645 = n2643 == 32'b00000000000000000000000000000111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:103:47 */
  assign n2646 = {25'b0, rx_byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:103:47 */
  assign n2648 = n2646 == 32'b00000000000000000000000000001000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:104:47 */
  assign n2649 = {25'b0, rx_byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:104:47 */
  assign n2651 = n2649 == 32'b00000000000000000000000000001001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:105:47 */
  assign n2652 = {25'b0, rx_byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:105:47 */
  assign n2654 = n2652 == 32'b00000000000000000000000000001010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:106:47 */
  assign n2655 = {25'b0, rx_byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:106:47 */
  assign n2657 = n2655 == 32'b00000000000000000000000000001011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:109:47 */
  assign n2658 = {25'b0, rx_byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:109:47 */
  assign n2660 = n2658 == 32'b00000000000000000000000000001100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:109:64 */
  assign n2662 = rx_data != 8'b00001000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:109:52 */
  assign n2663 = n2662 & n2660;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:110:47 */
  assign n2664 = {25'b0, rx_byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:110:47 */
  assign n2666 = n2664 == 32'b00000000000000000000000000001101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:110:64 */
  assign n2668 = rx_data != 8'b00000110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:110:52 */
  assign n2669 = n2668 & n2666;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:113:47 */
  assign n2670 = {25'b0, rx_byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:113:47 */
  assign n2672 = n2670 == 32'b00000000000000000000000000001110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:113:64 */
  assign n2674 = rx_data != 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:113:52 */
  assign n2675 = n2674 & n2672;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:114:47 */
  assign n2676 = {25'b0, rx_byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:114:47 */
  assign n2678 = n2676 == 32'b00000000000000000000000000001111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:114:64 */
  assign n2680 = rx_data != 8'b00000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:114:52 */
  assign n2681 = n2680 & n2678;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:117:47 */
  assign n2682 = {25'b0, rx_byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:117:47 */
  assign n2684 = n2682 == 32'b00000000000000000000000000010000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:117:64 */
  assign n2686 = rx_data != 8'b00001000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:117:52 */
  assign n2687 = n2686 & n2684;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:118:47 */
  assign n2688 = {25'b0, rx_byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:118:47 */
  assign n2690 = n2688 == 32'b00000000000000000000000000010001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:118:64 */
  assign n2692 = rx_data != 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:118:52 */
  assign n2693 = n2692 & n2690;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:121:47 */
  assign n2694 = {25'b0, rx_byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:121:47 */
  assign n2696 = n2694 == 32'b00000000000000000000000000010100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:121:64 */
  assign n2698 = rx_data != 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:121:52 */
  assign n2699 = n2698 & n2696;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:122:47 */
  assign n2700 = {25'b0, rx_byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:122:47 */
  assign n2702 = n2700 == 32'b00000000000000000000000000010101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:122:64 */
  assign n2704 = rx_data != 8'b00000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:122:52 */
  assign n2705 = n2704 & n2702;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:125:47 */
  assign n2706 = {25'b0, rx_byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:125:47 */
  assign n2708 = n2706 == 32'b00000000000000000000000000011100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:126:47 */
  assign n2709 = {25'b0, rx_byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:126:47 */
  assign n2711 = n2709 == 32'b00000000000000000000000000011101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:127:47 */
  assign n2712 = {25'b0, rx_byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:127:47 */
  assign n2714 = n2712 == 32'b00000000000000000000000000011110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:128:47 */
  assign n2715 = {25'b0, rx_byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:128:47 */
  assign n2717 = n2715 == 32'b00000000000000000000000000011111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:131:47 */
  assign n2718 = {25'b0, rx_byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:131:47 */
  assign n2720 = n2718 == 32'b00000000000000000000000000100110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:131:74 */
  assign n2721 = fpga_ip[31:24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:131:64 */
  assign n2722 = rx_data != n2721;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:131:52 */
  assign n2723 = n2722 & n2720;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:132:47 */
  assign n2724 = {25'b0, rx_byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:132:47 */
  assign n2726 = n2724 == 32'b00000000000000000000000000100111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:132:74 */
  assign n2727 = fpga_ip[23:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:132:64 */
  assign n2728 = rx_data != n2727;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:132:52 */
  assign n2729 = n2728 & n2726;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:133:47 */
  assign n2730 = {25'b0, rx_byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:133:47 */
  assign n2732 = n2730 == 32'b00000000000000000000000000101000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:133:74 */
  assign n2733 = fpga_ip[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:133:64 */
  assign n2734 = rx_data != n2733;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:133:52 */
  assign n2735 = n2734 & n2732;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:134:47 */
  assign n2736 = {25'b0, rx_byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:134:47 */
  assign n2738 = n2736 == 32'b00000000000000000000000000101001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:134:74 */
  assign n2739 = fpga_ip[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:134:64 */
  assign n2740 = rx_data != n2739;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:134:52 */
  assign n2741 = n2740 & n2738;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:134:29 */
  assign n2743 = n2741 ? 1'b0 : is_arp_req;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:133:29 */
  assign n2745 = n2735 ? 1'b0 : n2743;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:132:29 */
  assign n2747 = n2729 ? 1'b0 : n2745;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:131:29 */
  assign n2749 = n2723 ? 1'b0 : n2747;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:128:29 */
  assign n2750 = n2717 ? is_arp_req : n2749;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:46:12 */
  assign n2751 = req_ip[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:128:29 */
  assign n2752 = n2717 ? rx_data : n2751;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:127:29 */
  assign n2753 = n2714 ? is_arp_req : n2750;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:46:12 */
  assign n2754 = req_ip[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:127:29 */
  assign n2755 = n2714 ? n2754 : n2752;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:46:12 */
  assign n2756 = req_ip[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:127:29 */
  assign n2757 = n2714 ? rx_data : n2756;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:126:29 */
  assign n2758 = n2711 ? is_arp_req : n2753;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:126:29 */
  assign n2759 = {n2757, n2755};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:46:12 */
  assign n2760 = req_ip[15:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:126:29 */
  assign n2761 = n2711 ? n2760 : n2759;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:46:12 */
  assign n2762 = req_ip[23:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:126:29 */
  assign n2763 = n2711 ? rx_data : n2762;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:125:29 */
  assign n2764 = n2708 ? is_arp_req : n2758;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:125:29 */
  assign n2765 = {n2763, n2761};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:46:12 */
  assign n2766 = req_ip[23:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:125:29 */
  assign n2767 = n2708 ? n2766 : n2765;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:46:12 */
  assign n2768 = req_ip[31:24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:125:29 */
  assign n2769 = n2708 ? rx_data : n2768;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:122:29 */
  assign n2771 = n2705 ? 1'b0 : n2764;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:122:29 */
  assign n2772 = {n2769, n2767};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:122:29 */
  assign n2773 = n2705 ? req_ip : n2772;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:121:29 */
  assign n2775 = n2699 ? 1'b0 : n2771;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:121:29 */
  assign n2776 = n2699 ? req_ip : n2773;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:118:29 */
  assign n2778 = n2693 ? 1'b0 : n2775;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:118:29 */
  assign n2779 = n2693 ? req_ip : n2776;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:117:29 */
  assign n2781 = n2687 ? 1'b0 : n2778;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:117:29 */
  assign n2782 = n2687 ? req_ip : n2779;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:114:29 */
  assign n2784 = n2681 ? 1'b0 : n2781;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:114:29 */
  assign n2785 = n2681 ? req_ip : n2782;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:113:29 */
  assign n2787 = n2675 ? 1'b0 : n2784;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:113:29 */
  assign n2788 = n2675 ? req_ip : n2785;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:110:29 */
  assign n2790 = n2669 ? 1'b0 : n2787;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:110:29 */
  assign n2791 = n2669 ? req_ip : n2788;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:109:29 */
  assign n2793 = n2663 ? 1'b0 : n2790;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:109:29 */
  assign n2794 = n2663 ? req_ip : n2791;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:106:29 */
  assign n2795 = n2657 ? is_arp_req : n2793;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:45:12 */
  assign n2796 = req_mac[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:106:29 */
  assign n2797 = n2657 ? rx_data : n2796;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:106:29 */
  assign n2798 = n2657 ? req_ip : n2794;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:105:29 */
  assign n2799 = n2654 ? is_arp_req : n2795;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:45:12 */
  assign n2800 = req_mac[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:105:29 */
  assign n2801 = n2654 ? n2800 : n2797;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:45:12 */
  assign n2802 = req_mac[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:105:29 */
  assign n2803 = n2654 ? rx_data : n2802;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:105:29 */
  assign n2804 = n2654 ? req_ip : n2798;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:104:29 */
  assign n2805 = n2651 ? is_arp_req : n2799;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:104:29 */
  assign n2806 = {n2803, n2801};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:45:12 */
  assign n2807 = req_mac[15:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:104:29 */
  assign n2808 = n2651 ? n2807 : n2806;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:45:12 */
  assign n2809 = req_mac[23:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:104:29 */
  assign n2810 = n2651 ? rx_data : n2809;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:104:29 */
  assign n2811 = n2651 ? req_ip : n2804;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:103:29 */
  assign n2812 = n2648 ? is_arp_req : n2805;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:103:29 */
  assign n2813 = {n2810, n2808};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:45:12 */
  assign n2814 = req_mac[23:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:103:29 */
  assign n2815 = n2648 ? n2814 : n2813;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:45:12 */
  assign n2816 = req_mac[31:24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:103:29 */
  assign n2817 = n2648 ? rx_data : n2816;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:103:29 */
  assign n2818 = n2648 ? req_ip : n2811;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:102:29 */
  assign n2819 = n2645 ? is_arp_req : n2812;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:102:29 */
  assign n2820 = {n2817, n2815};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:45:12 */
  assign n2821 = req_mac[31:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:102:29 */
  assign n2822 = n2645 ? n2821 : n2820;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:45:12 */
  assign n2823 = req_mac[39:32]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:102:29 */
  assign n2824 = n2645 ? rx_data : n2823;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:102:29 */
  assign n2825 = n2645 ? req_ip : n2818;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:101:29 */
  assign n2826 = n2642 ? is_arp_req : n2819;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:101:29 */
  assign n2827 = {n2824, n2822};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:45:12 */
  assign n2828 = req_mac[39:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:101:29 */
  assign n2829 = n2642 ? n2828 : n2827;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:45:12 */
  assign n2830 = req_mac[47:40]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:101:29 */
  assign n2831 = n2642 ? rx_data : n2830;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:101:29 */
  assign n2832 = n2642 ? req_ip : n2825;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:138:44 */
  assign n2833 = {25'b0, rx_byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:138:44 */
  assign n2835 = n2833 == 32'b00000000000000000000000000101001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:141:60 */
  assign n2836 = {25'b0, rx_byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:141:60 */
  assign n2838 = n2836 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:141:48 */
  assign n2839 = n2838[6:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:98:25 */
  assign n2841 = n2843 ? 2'b10 : rx_state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:138:29 */
  assign n2842 = n2835 ? rx_byte_cnt : n2839;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:98:25 */
  assign n2843 = n2835 & rx_valid;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:98:25 */
  assign n2844 = rx_valid ? n2842 : rx_byte_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:98:25 */
  assign n2845 = rx_valid ? n2826 : is_arp_req;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:98:25 */
  assign n2846 = {n2831, n2829};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:98:25 */
  assign n2847 = rx_valid ? n2846 : req_mac;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:98:25 */
  assign n2848 = rx_valid ? n2832 : req_ip;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:96:25 */
  assign n2850 = rx_end ? 2'b00 : n2841;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:96:25 */
  assign n2851 = rx_end ? rx_byte_cnt : n2844;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:96:25 */
  assign n2852 = rx_end ? is_arp_req : n2845;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:96:25 */
  assign n2853 = rx_end ? req_mac : n2847;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:96:25 */
  assign n2854 = rx_end ? req_ip : n2848;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:95:21 */
  assign n2856 = rx_state == 2'b01;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:149:62 */
  assign n2857 = ~rx_error;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:149:49 */
  assign n2858 = n2857 & is_arp_req;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:156:43 */
  assign n2859 = req_ip == pc_ip;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:156:33 */
  assign n2862 = n2859 ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:149:29 */
  assign n2864 = n2858 ? n2862 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:149:29 */
  assign n2867 = n2858 ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:146:25 */
  assign n2869 = rx_end ? n2864 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:146:25 */
  assign n2871 = rx_end ? 2'b00 : rx_state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:146:25 */
  assign n2873 = rx_end ? n2867 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:145:21 */
  assign n2875 = rx_state == 2'b10;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:83:17 */
  assign n2876 = {n2875, n2856, n2639};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:83:17 */
  always @*
    case (n2876)
      3'b100: n2879 = n2869;
      3'b010: n2879 = 1'b0;
      3'b001: n2879 = 1'b0;
      default: n2879 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:83:17 */
  always @*
    case (n2876)
      3'b100: n2882 = n2871;
      3'b010: n2882 = n2850;
      3'b001: n2882 = n2633;
      default: n2882 = 2'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:83:17 */
  always @*
    case (n2876)
      3'b100: n2884 = rx_byte_cnt;
      3'b010: n2884 = n2851;
      3'b001: n2884 = n2636;
      default: n2884 = 7'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:83:17 */
  always @*
    case (n2876)
      3'b100: n2887 = is_arp_req;
      3'b010: n2887 = n2852;
      3'b001: n2887 = 1'b1;
      default: n2887 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:83:17 */
  always @*
    case (n2876)
      3'b100: n2889 = req_mac;
      3'b010: n2889 = n2853;
      3'b001: n2889 = req_mac;
      default: n2889 = 48'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:83:17 */
  always @*
    case (n2876)
      3'b100: n2891 = req_ip;
      3'b010: n2891 = n2854;
      3'b001: n2891 = req_ip;
      default: n2891 = 32'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:83:17 */
  always @*
    case (n2876)
      3'b100: n2894 = n2873;
      3'b010: n2894 = 1'b0;
      3'b001: n2894 = 1'b0;
      default: n2894 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:73:13 */
  assign n2897 = rst ? 1'b0 : n2879;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:73:13 */
  assign n2899 = rst ? 2'b00 : n2882;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:73:13 */
  assign n2901 = rst ? 7'b0000000 : n2884;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:73:13 */
  assign n2903 = rst ? 1'b0 : n2887;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:73:13 */
  assign n2904 = rst ? req_mac : n2889;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:73:13 */
  assign n2905 = rst ? req_ip : n2891;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:73:13 */
  assign n2907 = rst ? 1'b0 : n2894;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:189:51 */
  assign n2919 = req_mac[47:40]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:183:25 */
  assign n2922 = send_reply ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:183:25 */
  assign n2924 = send_reply ? n2919 : n3106;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:183:25 */
  assign n2926 = send_reply ? 1'b1 : tx_state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:183:25 */
  assign n2928 = send_reply ? 6'b000001 : tx_byte_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:181:21 */
  assign n2930 = tx_state == 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:195:59 */
  assign n2931 = {26'b0, tx_byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:195:59 */
  assign n2933 = n2931 == 32'b00000000000000000000000000111100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:195:43 */
  assign n2934 = n2933 & tx_ready;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:208:65 */
  assign n2935 = req_mac[39:32]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:208:33 */
  assign n2937 = tx_byte_cnt == 6'b000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:209:65 */
  assign n2938 = req_mac[31:24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:209:33 */
  assign n2940 = tx_byte_cnt == 6'b000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:210:65 */
  assign n2941 = req_mac[23:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:210:33 */
  assign n2943 = tx_byte_cnt == 6'b000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:211:65 */
  assign n2944 = req_mac[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:211:33 */
  assign n2946 = tx_byte_cnt == 6'b000100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:212:65 */
  assign n2947 = req_mac[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:212:33 */
  assign n2949 = tx_byte_cnt == 6'b000101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:214:66 */
  assign n2950 = fpga_mac[47:40]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:214:33 */
  assign n2952 = tx_byte_cnt == 6'b000110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:215:66 */
  assign n2953 = fpga_mac[39:32]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:215:33 */
  assign n2955 = tx_byte_cnt == 6'b000111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:216:66 */
  assign n2956 = fpga_mac[31:24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:216:33 */
  assign n2958 = tx_byte_cnt == 6'b001000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:217:66 */
  assign n2959 = fpga_mac[23:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:217:33 */
  assign n2961 = tx_byte_cnt == 6'b001001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:218:66 */
  assign n2962 = fpga_mac[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:218:33 */
  assign n2964 = tx_byte_cnt == 6'b001010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:219:66 */
  assign n2965 = fpga_mac[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:219:33 */
  assign n2967 = tx_byte_cnt == 6'b001011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:221:33 */
  assign n2969 = tx_byte_cnt == 6'b001100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:222:33 */
  assign n2971 = tx_byte_cnt == 6'b001101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:225:33 */
  assign n2973 = tx_byte_cnt == 6'b001110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:226:33 */
  assign n2975 = tx_byte_cnt == 6'b001111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:227:33 */
  assign n2977 = tx_byte_cnt == 6'b010000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:228:33 */
  assign n2979 = tx_byte_cnt == 6'b010001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:229:33 */
  assign n2981 = tx_byte_cnt == 6'b010010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:230:33 */
  assign n2983 = tx_byte_cnt == 6'b010011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:231:33 */
  assign n2985 = tx_byte_cnt == 6'b010100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:232:33 */
  assign n2987 = tx_byte_cnt == 6'b010101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:234:66 */
  assign n2988 = fpga_mac[47:40]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:234:33 */
  assign n2990 = tx_byte_cnt == 6'b010110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:235:66 */
  assign n2991 = fpga_mac[39:32]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:235:33 */
  assign n2993 = tx_byte_cnt == 6'b010111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:236:66 */
  assign n2994 = fpga_mac[31:24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:236:33 */
  assign n2996 = tx_byte_cnt == 6'b011000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:237:66 */
  assign n2997 = fpga_mac[23:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:237:33 */
  assign n2999 = tx_byte_cnt == 6'b011001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:238:66 */
  assign n3000 = fpga_mac[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:238:33 */
  assign n3002 = tx_byte_cnt == 6'b011010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:239:66 */
  assign n3003 = fpga_mac[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:239:33 */
  assign n3005 = tx_byte_cnt == 6'b011011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:241:65 */
  assign n3006 = fpga_ip[31:24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:241:33 */
  assign n3008 = tx_byte_cnt == 6'b011100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:242:65 */
  assign n3009 = fpga_ip[23:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:242:33 */
  assign n3011 = tx_byte_cnt == 6'b011101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:243:65 */
  assign n3012 = fpga_ip[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:243:33 */
  assign n3014 = tx_byte_cnt == 6'b011110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:244:65 */
  assign n3015 = fpga_ip[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:244:33 */
  assign n3017 = tx_byte_cnt == 6'b011111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:246:65 */
  assign n3018 = req_mac[47:40]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:246:33 */
  assign n3020 = tx_byte_cnt == 6'b100000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:247:65 */
  assign n3021 = req_mac[39:32]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:247:33 */
  assign n3023 = tx_byte_cnt == 6'b100001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:248:65 */
  assign n3024 = req_mac[31:24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:248:33 */
  assign n3026 = tx_byte_cnt == 6'b100010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:249:65 */
  assign n3027 = req_mac[23:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:249:33 */
  assign n3029 = tx_byte_cnt == 6'b100011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:250:65 */
  assign n3030 = req_mac[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:250:33 */
  assign n3032 = tx_byte_cnt == 6'b100100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:251:65 */
  assign n3033 = req_mac[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:251:33 */
  assign n3035 = tx_byte_cnt == 6'b100101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:253:64 */
  assign n3036 = req_ip[31:24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:253:33 */
  assign n3038 = tx_byte_cnt == 6'b100110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:254:64 */
  assign n3039 = req_ip[23:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:254:33 */
  assign n3041 = tx_byte_cnt == 6'b100111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:255:64 */
  assign n3042 = req_ip[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:255:33 */
  assign n3044 = tx_byte_cnt == 6'b101000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:256:64 */
  assign n3045 = req_ip[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:256:33 */
  assign n3047 = tx_byte_cnt == 6'b101001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:260:33 */
  assign n3050 = $unsigned(tx_byte_cnt) >= $unsigned(6'b101010);
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:260:33 */
  assign n3051 = $unsigned(tx_byte_cnt) <= $unsigned(6'b111011);
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:260:33 */
  assign n3052 = n3050 & n3051;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:206:29 */
  assign n3053 = {n3052, n3047, n3044, n3041, n3038, n3035, n3032, n3029, n3026, n3023, n3020, n3017, n3014, n3011, n3008, n3005, n3002, n2999, n2996, n2993, n2990, n2987, n2985, n2983, n2981, n2979, n2977, n2975, n2973, n2971, n2969, n2967, n2964, n2961, n2958, n2955, n2952, n2949, n2946, n2943, n2940, n2937};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:206:29 */
  always @*
    case (n3053)
      42'b100000000000000000000000000000000000000000: n3066 = 8'b00000000;
      42'b010000000000000000000000000000000000000000: n3066 = n3045;
      42'b001000000000000000000000000000000000000000: n3066 = n3042;
      42'b000100000000000000000000000000000000000000: n3066 = n3039;
      42'b000010000000000000000000000000000000000000: n3066 = n3036;
      42'b000001000000000000000000000000000000000000: n3066 = n3033;
      42'b000000100000000000000000000000000000000000: n3066 = n3030;
      42'b000000010000000000000000000000000000000000: n3066 = n3027;
      42'b000000001000000000000000000000000000000000: n3066 = n3024;
      42'b000000000100000000000000000000000000000000: n3066 = n3021;
      42'b000000000010000000000000000000000000000000: n3066 = n3018;
      42'b000000000001000000000000000000000000000000: n3066 = n3015;
      42'b000000000000100000000000000000000000000000: n3066 = n3012;
      42'b000000000000010000000000000000000000000000: n3066 = n3009;
      42'b000000000000001000000000000000000000000000: n3066 = n3006;
      42'b000000000000000100000000000000000000000000: n3066 = n3003;
      42'b000000000000000010000000000000000000000000: n3066 = n3000;
      42'b000000000000000001000000000000000000000000: n3066 = n2997;
      42'b000000000000000000100000000000000000000000: n3066 = n2994;
      42'b000000000000000000010000000000000000000000: n3066 = n2991;
      42'b000000000000000000001000000000000000000000: n3066 = n2988;
      42'b000000000000000000000100000000000000000000: n3066 = 8'b00000010;
      42'b000000000000000000000010000000000000000000: n3066 = 8'b00000000;
      42'b000000000000000000000001000000000000000000: n3066 = 8'b00000100;
      42'b000000000000000000000000100000000000000000: n3066 = 8'b00000110;
      42'b000000000000000000000000010000000000000000: n3066 = 8'b00000000;
      42'b000000000000000000000000001000000000000000: n3066 = 8'b00001000;
      42'b000000000000000000000000000100000000000000: n3066 = 8'b00000001;
      42'b000000000000000000000000000010000000000000: n3066 = 8'b00000000;
      42'b000000000000000000000000000001000000000000: n3066 = 8'b00000110;
      42'b000000000000000000000000000000100000000000: n3066 = 8'b00001000;
      42'b000000000000000000000000000000010000000000: n3066 = n2965;
      42'b000000000000000000000000000000001000000000: n3066 = n2962;
      42'b000000000000000000000000000000000100000000: n3066 = n2959;
      42'b000000000000000000000000000000000010000000: n3066 = n2956;
      42'b000000000000000000000000000000000001000000: n3066 = n2953;
      42'b000000000000000000000000000000000000100000: n3066 = n2950;
      42'b000000000000000000000000000000000000010000: n3066 = n2947;
      42'b000000000000000000000000000000000000001000: n3066 = n2944;
      42'b000000000000000000000000000000000000000100: n3066 = n2941;
      42'b000000000000000000000000000000000000000010: n3066 = n2938;
      42'b000000000000000000000000000000000000000001: n3066 = n2935;
      default: n3066 = 8'b00000000;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:267:56 */
  assign n3067 = {26'b0, tx_byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:267:56 */
  assign n3069 = n3067 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:267:44 */
  assign n3070 = n3069[5:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:203:25 */
  assign n3071 = tx_ready ? n3066 : n3106;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:203:25 */
  assign n3072 = tx_ready ? n3070 : tx_byte_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:195:25 */
  assign n3074 = n2934 ? 1'b0 : n3105;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:195:25 */
  assign n3075 = n2934 ? n3106 : n3071;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:195:25 */
  assign n3077 = n2934 ? 1'b0 : tx_state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:195:25 */
  assign n3079 = n2934 ? 6'b000000 : n3072;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:194:21 */
  assign n3081 = tx_state == 1'b1;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:180:17 */
  assign n3082 = {n3081, n2930};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:180:17 */
  always @*
    case (n3082)
      2'b10: n3084 = n3074;
      2'b01: n3084 = n2922;
      default: n3084 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:180:17 */
  always @*
    case (n3082)
      2'b10: n3086 = n3075;
      2'b01: n3086 = n2924;
      default: n3086 = 8'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:180:17 */
  always @*
    case (n3082)
      2'b10: n3088 = n3077;
      2'b01: n3088 = n2926;
      default: n3088 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:180:17 */
  always @*
    case (n3082)
      2'b10: n3090 = n3079;
      2'b01: n3090 = n2928;
      default: n3090 = 6'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:174:13 */
  assign n3092 = rst ? 1'b0 : n3084;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:174:13 */
  assign n3094 = rst ? 8'b00000000 : n3086;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:174:13 */
  assign n3096 = rst ? 1'b0 : n3088;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:174:13 */
  assign n3098 = rst ? 6'b000000 : n3090;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:72:9 */
  always @(posedge clk_50m)
    n3104 <= n2897;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:173:9 */
  always @(posedge clk_50m)
    n3105 <= n3092;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:173:9 */
  always @(posedge clk_50m)
    n3106 <= n3094;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:72:9 */
  always @(posedge clk_50m)
    n3107 <= n2899;
  initial
    n3107 = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:72:9 */
  always @(posedge clk_50m)
    n3108 <= n2901;
  initial
    n3108 = 7'b0000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:72:9 */
  always @(posedge clk_50m)
    n3109 <= n2903;
  initial
    n3109 = 1'b1;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:72:9 */
  always @(posedge clk_50m)
    n3110 <= n2904;
  initial
    n3110 = 48'b000000000000000000000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:72:9 */
  always @(posedge clk_50m)
    n3111 <= n2905;
  initial
    n3111 = 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:173:9 */
  always @(posedge clk_50m)
    n3112 <= n3096;
  initial
    n3112 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:173:9 */
  always @(posedge clk_50m)
    n3113 <= n3098;
  initial
    n3113 = 6'b000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/arp_responder.vhd:72:9 */
  always @(posedge clk_50m)
    n3114 <= n2907;
  initial
    n3114 = 1'b0;
endmodule
