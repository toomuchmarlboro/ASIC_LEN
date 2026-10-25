// DO NOT EDIT. Regenerate with synth/convert_vhdl.sh; see notes/conversion.md.
// Generated from legacy/rtl/i2c_master.vhd,
// by `ghdl --synth --std=08 --latches --out=verilog top_system`, which converts
// the whole hierarchy in one pass so the top's generic values are applied.
// Source: UATR_TDM commit c1fc108c68fad7cef11b884a3e889c5dd4281cc6, vendored in legacy/rtl.
// GHDL 6.0.0 (mcode). Module names are the VHDL entity names; GHDL's
// architecture/generic suffixes are stripped.

module i2c_master
  (input  clk,
   input  rst_n,
   input  ena,
   input  rd_mode,
   input  probe_mode,
   input  [6:0] addr,
   input  [7:0] reg_addr,
   input  [7:0] data_wr,
   output [7:0] data_rd,
   output busy,
   output ack_error,
   output addr_nack,
   output bus_stuck,
   output scl_stuck,
   output sda_stuck,
   output scl_drv_ok,
   output sda_drv_ok,
   output selftest_done,
   output recovered,
   output scl_o,
   output sda_o,
   input  scl_i,
   input  sda_i);
  wire [4:0] state;
  wire sda_int;
  wire scl_int;
  wire [7:0] clk_cnt;
  wire [1:0] phase;
  reg [2:0] bit_cnt;
  wire [7:0] tx_shift;
  reg [7:0] rx_shift;
  reg is_read;
  reg ena_latched;
  reg scl_drv;
  reg sda_drv;
  reg st_done;
  reg is_probe;
  reg [3:0] rec_cnt;
  reg [3:0] rec_tries;
  reg recovered_i;
  reg anack;
  reg nack_flag;
  reg stuck_flag;
  reg scl_low;
  reg sda_low;
  reg [7:0] scl_low_cnt;
  reg [7:0] sda_low_cnt;
  wire n2548;
  wire n2551;
  wire [31:0] n2552;
  wire n2554;
  wire [31:0] n2555;
  wire [31:0] n2557;
  wire [7:0] n2558;
  wire [31:0] n2559;
  wire n2561;
  wire [31:0] n2562;
  wire [31:0] n2564;
  wire [1:0] n2565;
  wire [1:0] n2567;
  wire n2569;
  wire n2570;
  wire n2572;
  wire n2574;
  wire n2575;
  wire n2577;
  wire n2579;
  wire n2581;
  wire n2582;
  wire n2583;
  wire [31:0] n2584;
  wire n2586;
  wire [31:0] n2587;
  wire [31:0] n2589;
  wire [7:0] n2590;
  wire n2592;
  wire [7:0] n2593;
  wire n2595;
  wire [7:0] n2597;
  wire n2598;
  wire [31:0] n2599;
  wire n2601;
  wire [31:0] n2602;
  wire [31:0] n2604;
  wire [7:0] n2605;
  wire n2607;
  wire [7:0] n2608;
  wire n2610;
  wire [7:0] n2612;
  wire n2613;
  wire n2614;
  wire n2615;
  wire n2616;
  wire [7:0] n2617;
  wire [7:0] n2618;
  wire n2619;
  wire n2620;
  wire n2621;
  wire [31:0] n2622;
  wire n2624;
  wire n2625;
  wire [31:0] n2626;
  wire [31:0] n2628;
  wire [3:0] n2629;
  wire [7:0] n2631;
  wire [7:0] n2633;
  wire n2634;
  wire n2637;
  wire [4:0] n2639;
  wire [7:0] n2640;
  wire n2641;
  wire n2643;
  wire n2644;
  wire n2646;
  wire n2648;
  wire [7:0] n2649;
  wire n2650;
  wire [4:0] n2652;
  wire [7:0] n2653;
  wire n2654;
  wire n2655;
  wire n2656;
  wire [3:0] n2658;
  wire [3:0] n2659;
  wire n2661;
  wire n2662;
  wire n2663;
  wire n2665;
  wire [31:0] n2666;
  wire n2668;
  wire [31:0] n2669;
  wire n2671;
  wire [31:0] n2672;
  wire n2674;
  wire [31:0] n2675;
  wire [31:0] n2677;
  wire [3:0] n2678;
  wire [4:0] n2680;
  wire [3:0] n2681;
  wire n2682;
  wire n2684;
  wire [3:0] n2685;
  wire [4:0] n2686;
  wire n2688;
  wire [3:0] n2689;
  wire n2691;
  wire [31:0] n2692;
  wire n2694;
  wire [31:0] n2695;
  wire n2697;
  wire [31:0] n2698;
  wire n2700;
  wire [31:0] n2701;
  wire n2703;
  wire [4:0] n2705;
  wire n2707;
  wire [2:0] n2709;
  wire [4:0] n2710;
  wire n2711;
  wire [2:0] n2712;
  wire [4:0] n2713;
  wire n2715;
  wire n2716;
  wire [2:0] n2717;
  wire [4:0] n2718;
  wire n2720;
  wire n2722;
  wire [2:0] n2723;
  wire n2725;
  wire [31:0] n2726;
  wire n2728;
  wire [31:0] n2731;
  wire n2733;
  wire [31:0] n2734;
  wire n2736;
  wire [31:0] n2737;
  wire n2739;
  wire [31:0] n2740;
  wire [31:0] n2742;
  wire [2:0] n2743;
  wire [4:0] n2745;
  wire [2:0] n2746;
  wire n2747;
  wire n2749;
  wire [2:0] n2750;
  wire [4:0] n2751;
  wire n2753;
  wire [2:0] n2754;
  wire [4:0] n2755;
  wire n2756;
  wire n2757;
  wire [2:0] n2758;
  wire n2760;
  wire [31:0] n2761;
  wire n2763;
  wire [31:0] n2764;
  wire n2766;
  wire [31:0] n2767;
  wire n2769;
  wire n2771;
  wire n2773;
  wire n2775;
  wire [31:0] n2776;
  wire n2778;
  wire [4:0] n2781;
  wire [2:0] n2783;
  wire [7:0] n2784;
  wire [4:0] n2785;
  wire n2787;
  wire [2:0] n2788;
  wire [7:0] n2789;
  wire [4:0] n2790;
  wire n2791;
  wire [2:0] n2792;
  wire [7:0] n2793;
  wire n2794;
  wire n2795;
  wire [4:0] n2796;
  wire n2798;
  wire [2:0] n2799;
  wire [7:0] n2800;
  wire n2801;
  wire n2802;
  wire [4:0] n2803;
  wire n2805;
  wire n2806;
  wire [2:0] n2807;
  wire [7:0] n2808;
  wire n2809;
  wire n2810;
  wire n2812;
  wire [31:0] n2813;
  wire n2815;
  wire [31:0] n2818;
  wire n2820;
  wire [31:0] n2821;
  wire n2823;
  wire [31:0] n2824;
  wire n2826;
  wire [31:0] n2827;
  wire [31:0] n2829;
  wire [2:0] n2830;
  wire [4:0] n2832;
  wire [2:0] n2833;
  wire n2834;
  wire n2836;
  wire [2:0] n2837;
  wire [4:0] n2838;
  wire n2840;
  wire [2:0] n2841;
  wire [4:0] n2842;
  wire n2843;
  wire n2844;
  wire [2:0] n2845;
  wire n2847;
  wire [31:0] n2848;
  wire n2850;
  wire [31:0] n2851;
  wire n2853;
  wire [31:0] n2854;
  wire n2856;
  wire n2858;
  wire n2860;
  wire [31:0] n2861;
  wire n2863;
  wire [4:0] n2866;
  wire [2:0] n2868;
  wire [7:0] n2869;
  wire [4:0] n2870;
  wire n2872;
  wire [2:0] n2873;
  wire [7:0] n2874;
  wire [4:0] n2875;
  wire n2876;
  wire [2:0] n2877;
  wire [7:0] n2878;
  wire n2879;
  wire [4:0] n2880;
  wire n2882;
  wire [2:0] n2883;
  wire [7:0] n2884;
  wire n2885;
  wire [4:0] n2886;
  wire n2888;
  wire n2889;
  wire [2:0] n2890;
  wire [7:0] n2891;
  wire n2892;
  wire n2894;
  wire [31:0] n2895;
  wire n2897;
  wire [31:0] n2900;
  wire n2902;
  wire [31:0] n2903;
  wire n2905;
  wire [31:0] n2906;
  wire n2908;
  wire [31:0] n2909;
  wire [31:0] n2911;
  wire [2:0] n2912;
  wire [4:0] n2914;
  wire [2:0] n2915;
  wire n2916;
  wire n2918;
  wire [2:0] n2919;
  wire [4:0] n2920;
  wire n2922;
  wire [2:0] n2923;
  wire [4:0] n2924;
  wire n2925;
  wire n2926;
  wire [2:0] n2927;
  wire n2929;
  wire [31:0] n2930;
  wire n2932;
  wire [31:0] n2933;
  wire n2935;
  wire [31:0] n2936;
  wire n2938;
  wire n2940;
  wire n2942;
  wire [31:0] n2943;
  wire n2945;
  wire [4:0] n2947;
  wire n2949;
  wire [4:0] n2950;
  wire n2951;
  wire n2952;
  wire [4:0] n2953;
  wire n2955;
  wire n2956;
  wire [4:0] n2957;
  wire n2959;
  wire n2960;
  wire n2961;
  wire n2963;
  wire [31:0] n2964;
  wire n2966;
  wire [31:0] n2967;
  wire n2969;
  wire [31:0] n2970;
  wire n2972;
  wire [31:0] n2973;
  wire n2975;
  wire [7:0] n2977;
  wire [4:0] n2979;
  wire n2981;
  wire [2:0] n2983;
  wire [7:0] n2984;
  wire [4:0] n2985;
  wire n2987;
  wire n2988;
  wire [2:0] n2989;
  wire [7:0] n2990;
  wire [4:0] n2991;
  wire n2992;
  wire n2993;
  wire [2:0] n2994;
  wire [7:0] n2995;
  wire [4:0] n2996;
  wire n2998;
  wire n3000;
  wire [2:0] n3001;
  wire [7:0] n3002;
  wire n3004;
  wire [31:0] n3005;
  wire n3007;
  wire [31:0] n3010;
  wire n3012;
  wire [31:0] n3013;
  wire n3015;
  wire [31:0] n3016;
  wire n3018;
  wire [31:0] n3019;
  wire [31:0] n3021;
  wire [2:0] n3022;
  wire [4:0] n3024;
  wire [2:0] n3025;
  wire n3026;
  wire n3028;
  wire [2:0] n3029;
  wire [4:0] n3030;
  wire n3032;
  wire [2:0] n3033;
  wire [4:0] n3034;
  wire n3035;
  wire n3036;
  wire [2:0] n3037;
  wire n3039;
  wire [31:0] n3040;
  wire n3042;
  wire [31:0] n3043;
  wire n3045;
  wire [31:0] n3046;
  wire n3048;
  wire n3050;
  wire n3052;
  wire [31:0] n3053;
  wire n3055;
  wire [4:0] n3057;
  wire n3059;
  wire [2:0] n3061;
  wire [4:0] n3062;
  wire n3063;
  wire [2:0] n3064;
  wire n3065;
  wire [4:0] n3066;
  wire n3068;
  wire [2:0] n3069;
  wire n3070;
  wire [4:0] n3071;
  wire n3073;
  wire n3074;
  wire [2:0] n3075;
  wire n3076;
  wire n3078;
  wire [31:0] n3079;
  wire n3081;
  wire [31:0] n3082;
  wire n3084;
  wire [31:0] n3085;
  wire n3087;
  wire n3088;
  wire [7:0] n3095;
  wire [31:0] n3096;
  wire n3098;
  wire [31:0] n3099;
  wire n3101;
  wire [31:0] n3102;
  wire [31:0] n3104;
  wire [2:0] n3105;
  wire [4:0] n3107;
  wire [2:0] n3108;
  wire n3109;
  wire n3111;
  wire [2:0] n3112;
  wire [4:0] n3113;
  wire n3114;
  wire [2:0] n3115;
  wire [7:0] n3116;
  wire [4:0] n3117;
  wire n3119;
  wire [2:0] n3120;
  wire [7:0] n3121;
  wire [4:0] n3122;
  wire n3124;
  wire n3125;
  wire [2:0] n3126;
  wire [7:0] n3127;
  wire n3129;
  wire [31:0] n3130;
  wire n3132;
  wire [31:0] n3133;
  wire n3135;
  wire [31:0] n3136;
  wire n3138;
  wire [7:0] n3139;
  wire [4:0] n3141;
  wire n3143;
  wire [7:0] n3144;
  wire [4:0] n3145;
  wire n3147;
  wire [7:0] n3148;
  wire [4:0] n3149;
  wire n3151;
  wire n3152;
  wire n3154;
  wire [31:0] n3155;
  wire n3157;
  wire [31:0] n3158;
  wire n3160;
  wire [31:0] n3161;
  wire n3163;
  wire [31:0] n3164;
  wire n3166;
  wire n3168;
  wire [4:0] n3170;
  wire n3172;
  wire n3173;
  wire [4:0] n3174;
  wire n3175;
  wire n3176;
  wire [4:0] n3177;
  wire n3178;
  wire n3180;
  wire n3181;
  wire [4:0] n3182;
  wire n3184;
  wire n3185;
  wire n3187;
  wire [18:0] n3188;
  reg [7:0] n3189;
  reg n3190;
  reg [4:0] n3196;
  reg n3202;
  reg n3206;
  reg [1:0] n3208;
  reg [2:0] n3209;
  reg [7:0] n3210;
  reg [7:0] n3211;
  reg n3212;
  reg n3213;
  reg n3214;
  reg n3215;
  reg n3217;
  reg n3218;
  reg [3:0] n3220;
  reg [3:0] n3221;
  reg n3222;
  reg n3223;
  reg n3224;
  reg n3225;
  reg n3226;
  reg n3227;
  reg [7:0] n3228;
  reg [7:0] n3229;
  wire [7:0] n3230;
  wire n3231;
  wire [4:0] n3232;
  wire n3233;
  wire n3234;
  wire [7:0] n3236;
  wire [1:0] n3237;
  wire [2:0] n3238;
  wire [7:0] n3239;
  wire [7:0] n3240;
  wire n3241;
  wire n3242;
  wire n3243;
  wire n3244;
  wire n3245;
  wire n3246;
  wire [3:0] n3247;
  wire [3:0] n3248;
  wire n3249;
  wire n3250;
  wire n3251;
  wire n3252;
  wire n3253;
  wire n3254;
  wire [7:0] n3255;
  wire [7:0] n3256;
  reg [7:0] n3334;
  reg n3335;
  reg [4:0] n3336;
  reg n3337;
  reg n3338;
  reg [7:0] n3339;
  reg [1:0] n3340;
  reg [2:0] n3341;
  reg [7:0] n3342;
  reg [7:0] n3343;
  reg n3344;
  reg n3345;
  reg n3346;
  reg n3347;
  reg n3348;
  wire n3349;
  wire n3350;
  reg n3351;
  reg [3:0] n3352;
  reg [3:0] n3353;
  reg n3354;
  wire n3355;
  wire n3356;
  reg n3357;
  reg n3358;
  reg n3359;
  reg n3360;
  reg n3361;
  reg [7:0] n3362;
  reg [7:0] n3363;
  wire n3364;
  wire n3365;
  wire n3366;
  wire n3367;
  wire n3368;
  wire n3369;
  wire n3370;
  wire n3371;
  wire n3372;
  wire n3373;
  wire n3374;
  wire n3375;
  wire n3376;
  wire n3377;
  wire n3378;
  wire n3379;
  wire n3380;
  wire n3381;
  wire n3382;
  wire n3383;
  wire n3384;
  wire n3385;
  wire n3386;
  wire n3387;
  wire n3388;
  wire n3389;
  wire n3390;
  wire n3391;
  wire n3392;
  wire n3393;
  wire n3394;
  wire n3395;
  wire n3396;
  wire n3397;
  wire n3398;
  wire n3399;
  wire n3400;
  wire n3401;
  wire [7:0] n3402;
  wire n3403;
  wire n3404;
  wire n3405;
  wire n3406;
  wire n3407;
  wire n3408;
  wire n3409;
  wire n3410;
  wire n3411;
  wire n3412;
  wire n3413;
  wire n3414;
  wire n3415;
  wire n3416;
  wire n3417;
  wire n3418;
  wire n3419;
  wire n3420;
  wire n3421;
  wire n3422;
  wire n3423;
  wire n3424;
  wire n3425;
  wire n3426;
  wire n3427;
  wire n3428;
  wire n3429;
  wire n3430;
  wire n3431;
  wire n3432;
  wire n3433;
  wire n3434;
  wire n3435;
  wire n3436;
  wire [7:0] n3437;
  assign data_rd = n3334; //(module output)
  assign busy = n3335; //(module output)
  assign ack_error = nack_flag; //(module output)
  assign addr_nack = anack; //(module output)
  assign bus_stuck = stuck_flag; //(module output)
  assign scl_stuck = scl_low; //(module output)
  assign sda_stuck = sda_low; //(module output)
  assign scl_drv_ok = scl_drv; //(module output)
  assign sda_drv_ok = sda_drv; //(module output)
  assign selftest_done = st_done; //(module output)
  assign recovered = recovered_i; //(module output)
  assign scl_o = scl_int; //(module output)
  assign sda_o = sda_int; //(module output)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:79:12 */
  assign state = n3336; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:82:12 */
  assign sda_int = n3337; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:83:12 */
  assign scl_int = n3338; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:86:12 */
  assign clk_cnt = n3339; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:87:12 */
  assign phase = n3340; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:88:12 */
  always @*
    bit_cnt = n3341; // (isignal)
  initial
    bit_cnt = 3'b000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:90:12 */
  assign tx_shift = n3342; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:91:12 */
  always @*
    rx_shift = n3343; // (isignal)
  initial
    rx_shift = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:92:12 */
  always @*
    is_read = n3344; // (isignal)
  initial
    is_read = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:98:12 */
  always @*
    ena_latched = n3345; // (isignal)
  initial
    ena_latched = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:99:12 */
  always @*
    scl_drv = n3346; // (isignal)
  initial
    scl_drv = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:99:21 */
  always @*
    sda_drv = n3347; // (isignal)
  initial
    sda_drv = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:99:30 */
  always @*
    st_done = n3348; // (isignal)
  initial
    st_done = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:100:12 */
  always @*
    is_probe = n3351; // (isignal)
  initial
    is_probe = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:104:12 */
  always @*
    rec_cnt = n3352; // (isignal)
  initial
    rec_cnt = 4'b0000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:105:12 */
  always @*
    rec_tries = n3353; // (isignal)
  initial
    rec_tries = 4'b0000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:106:12 */
  always @*
    recovered_i = n3354; // (isignal)
  initial
    recovered_i = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:107:12 */
  always @*
    anack = n3357; // (isignal)
  initial
    anack = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:110:12 */
  always @*
    nack_flag = n3358; // (isignal)
  initial
    nack_flag = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:112:12 */
  always @*
    stuck_flag = n3359; // (isignal)
  initial
    stuck_flag = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:113:12 */
  always @*
    scl_low = n3360; // (isignal)
  initial
    scl_low = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:114:12 */
  always @*
    sda_low = n3361; // (isignal)
  initial
    sda_low = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:121:12 */
  always @*
    scl_low_cnt = n3362; // (isignal)
  initial
    scl_low_cnt = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:122:12 */
  always @*
    sda_low_cnt = n3363; // (isignal)
  initial
    sda_low_cnt = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:141:18 */
  assign n2548 = ~rst_n;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:170:13 */
  assign n2551 = ena ? 1'b1 : ena_latched;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:24 */
  assign n2552 = {24'b0, clk_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:24 */
  assign n2554 = $signed(n2552) < $signed(32'b00000000000000000000000011111010);
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:175:36 */
  assign n2555 = {24'b0, clk_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:175:36 */
  assign n2557 = n2555 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:175:28 */
  assign n2558 = n2557[7:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:179:26 */
  assign n2559 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:179:26 */
  assign n2561 = n2559 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:182:36 */
  assign n2562 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:182:36 */
  assign n2564 = n2562 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:182:30 */
  assign n2565 = n2564[1:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:179:17 */
  assign n2567 = n2561 ? 2'b00 : n2565;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:188:21 */
  assign n2569 = state == 5'b00000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:196:34 */
  assign n2570 = ~scl_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:196:25 */
  assign n2572 = n2570 ? 1'b1 : scl_drv;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:193:21 */
  assign n2574 = state == 5'b00001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:204:34 */
  assign n2575 = ~sda_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:204:25 */
  assign n2577 = n2575 ? 1'b1 : sda_drv;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:203:21 */
  assign n2579 = state == 5'b00010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:210:21 */
  assign n2581 = state == 5'b00011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:227:42 */
  assign n2582 = scl_int & sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:232:38 */
  assign n2583 = ~sda_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:233:48 */
  assign n2584 = {24'b0, sda_low_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:233:48 */
  assign n2586 = n2584 == 32'b00000000000000000000000011001000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:236:64 */
  assign n2587 = {24'b0, sda_low_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:236:64 */
  assign n2589 = n2587 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:236:52 */
  assign n2590 = n2589[7:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:233:33 */
  assign n2592 = n2586 ? 1'b1 : sda_low;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:233:33 */
  assign n2593 = n2586 ? sda_low_cnt : n2590;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:232:29 */
  assign n2595 = n2583 ? n2592 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:232:29 */
  assign n2597 = n2583 ? n2593 : 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:243:38 */
  assign n2598 = ~scl_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:244:48 */
  assign n2599 = {24'b0, scl_low_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:244:48 */
  assign n2601 = n2599 == 32'b00000000000000000000000011001000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:247:64 */
  assign n2602 = {24'b0, scl_low_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:247:64 */
  assign n2604 = n2602 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:247:52 */
  assign n2605 = n2604[7:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:244:33 */
  assign n2607 = n2601 ? 1'b1 : scl_low;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:244:33 */
  assign n2608 = n2601 ? scl_low_cnt : n2605;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:243:29 */
  assign n2610 = n2598 ? n2607 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:243:29 */
  assign n2612 = n2598 ? n2608 : 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:254:51 */
  assign n2613 = scl_low | sda_low;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:227:25 */
  assign n2614 = n2582 ? n2613 : stuck_flag;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:227:25 */
  assign n2615 = n2582 ? n2610 : scl_low;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:227:25 */
  assign n2616 = n2582 ? n2595 : sda_low;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:227:25 */
  assign n2617 = n2582 ? n2612 : scl_low_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:227:25 */
  assign n2618 = n2582 ? n2597 : sda_low_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:35 */
  assign n2619 = ~sda_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:50 */
  assign n2620 = ~scl_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:41 */
  assign n2621 = n2619 | n2620;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:71 */
  assign n2622 = {28'b0, rec_tries};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:71 */
  assign n2624 = $signed(n2622) < $signed(32'b00000000000000000000000000001111);
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:57 */
  assign n2625 = n2624 & n2621;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:267:54 */
  assign n2626 = {28'b0, rec_tries};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:267:54 */
  assign n2628 = n2626 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:267:44 */
  assign n2629 = n2628[3:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:271:25 */
  assign n2631 = n2634 ? 8'b11111111 : n3334;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:288:47 */
  assign n2633 = {addr, 1'b0};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:271:25 */
  assign n2634 = rd_mode & ena_latched;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:271:25 */
  assign n2637 = ena_latched ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:271:25 */
  assign n2639 = ena_latched ? 5'b00110 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:271:25 */
  assign n2640 = ena_latched ? n2633 : tx_shift;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:271:25 */
  assign n2641 = ena_latched ? rd_mode : is_read;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:271:25 */
  assign n2643 = ena_latched ? 1'b0 : n2551;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:271:25 */
  assign n2644 = ena_latched ? probe_mode : is_probe;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:271:25 */
  assign n2646 = ena_latched ? 1'b0 : anack;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:271:25 */
  assign n2648 = ena_latched ? 1'b0 : nack_flag;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n2649 = n2625 ? n3334 : n2631;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n2650 = n2625 ? n3335 : n2637;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n2652 = n2625 ? 5'b00100 : n2639;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n2653 = n2625 ? tx_shift : n2640;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n2654 = n2625 ? is_read : n2641;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n2655 = n2625 ? n2551 : n2643;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n2656 = n2625 ? is_probe : n2644;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n2658 = n2625 ? 4'b0000 : rec_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n2659 = n2625 ? n2629 : rec_tries;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n2661 = n2625 ? 1'b1 : recovered_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n2662 = n2625 ? anack : n2646;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n2663 = n2625 ? nack_flag : n2648;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:220:21 */
  assign n2665 = state == 5'b00101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:296:34 */
  assign n2666 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:296:34 */
  assign n2668 = n2666 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:298:37 */
  assign n2669 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:298:37 */
  assign n2671 = n2669 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:300:40 */
  assign n2672 = {28'b0, rec_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:300:40 */
  assign n2674 = n2672 == 32'b00000000000000000000000000001001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:303:52 */
  assign n2675 = {28'b0, rec_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:303:52 */
  assign n2677 = n2675 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:303:44 */
  assign n2678 = n2677[3:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:298:25 */
  assign n2680 = n2682 ? 5'b10010 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:300:29 */
  assign n2681 = n2674 ? rec_cnt : n2678;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:298:25 */
  assign n2682 = n2674 & n2671;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:298:25 */
  assign n2684 = n2671 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:298:25 */
  assign n2685 = n2671 ? n2681 : rec_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:296:25 */
  assign n2686 = n2668 ? state : n2680;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:296:25 */
  assign n2688 = n2668 ? 1'b1 : n2684;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:296:25 */
  assign n2689 = n2668 ? rec_cnt : n2685;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:294:21 */
  assign n2691 = state == 5'b00100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:316:34 */
  assign n2692 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:316:34 */
  assign n2694 = n2692 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:319:37 */
  assign n2695 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:319:37 */
  assign n2697 = n2695 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:321:37 */
  assign n2698 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:321:37 */
  assign n2700 = n2698 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:323:37 */
  assign n2701 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:323:37 */
  assign n2703 = n2701 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:323:25 */
  assign n2705 = n2703 ? 5'b00111 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:323:25 */
  assign n2707 = n2703 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:323:25 */
  assign n2709 = n2703 ? 3'b111 : bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:321:25 */
  assign n2710 = n2700 ? state : n2705;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:321:25 */
  assign n2711 = n2700 ? scl_int : n2707;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:321:25 */
  assign n2712 = n2700 ? bit_cnt : n2709;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:319:25 */
  assign n2713 = n2697 ? state : n2710;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:319:25 */
  assign n2715 = n2697 ? 1'b0 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:319:25 */
  assign n2716 = n2697 ? scl_int : n2711;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:319:25 */
  assign n2717 = n2697 ? bit_cnt : n2712;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:316:25 */
  assign n2718 = n2694 ? state : n2713;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:316:25 */
  assign n2720 = n2694 ? 1'b1 : n2715;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:316:25 */
  assign n2722 = n2694 ? 1'b1 : n2716;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:316:25 */
  assign n2723 = n2694 ? bit_cnt : n2717;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:307:21 */
  assign n2725 = state == 5'b00110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:330:34 */
  assign n2726 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:330:34 */
  assign n2728 = n2726 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:332:37 */
  assign n2731 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:332:37 */
  assign n2733 = n2731 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:334:37 */
  assign n2734 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:334:37 */
  assign n2736 = n2734 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:336:40 */
  assign n2737 = {29'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:336:40 */
  assign n2739 = n2737 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:339:52 */
  assign n2740 = {29'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:339:52 */
  assign n2742 = n2740 - 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:339:44 */
  assign n2743 = n2742[2:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:334:25 */
  assign n2745 = n2747 ? 5'b01000 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:336:29 */
  assign n2746 = n2739 ? bit_cnt : n2743;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:334:25 */
  assign n2747 = n2739 & n2736;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:334:25 */
  assign n2749 = n2736 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:334:25 */
  assign n2750 = n2736 ? n2746 : bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:332:25 */
  assign n2751 = n2733 ? state : n2745;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:332:25 */
  assign n2753 = n2733 ? 1'b1 : n2749;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:332:25 */
  assign n2754 = n2733 ? bit_cnt : n2750;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:330:25 */
  assign n2755 = n2728 ? state : n2751;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:330:25 */
  assign n2756 = n2728 ? n3364 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:330:25 */
  assign n2757 = n2728 ? scl_int : n2753;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:330:25 */
  assign n2758 = n2728 ? bit_cnt : n2754;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:329:21 */
  assign n2760 = state == 5'b00111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:344:34 */
  assign n2761 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:344:34 */
  assign n2763 = n2761 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:346:37 */
  assign n2764 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:346:37 */
  assign n2766 = n2764 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:348:37 */
  assign n2767 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:348:37 */
  assign n2769 = n2767 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:349:38 */
  assign n2771 = sda_i != 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:348:25 */
  assign n2773 = n2794 ? 1'b1 : anack;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:348:25 */
  assign n2775 = n2795 ? 1'b1 : nack_flag;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:353:37 */
  assign n2776 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:353:37 */
  assign n2778 = n2776 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:355:29 */
  assign n2781 = is_probe ? 5'b10010 : 5'b01001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:355:29 */
  assign n2783 = is_probe ? bit_cnt : 3'b111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:355:29 */
  assign n2784 = is_probe ? tx_shift : reg_addr;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:353:25 */
  assign n2785 = n2778 ? n2781 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:353:25 */
  assign n2787 = n2778 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:353:25 */
  assign n2788 = n2778 ? n2783 : bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:353:25 */
  assign n2789 = n2778 ? n2784 : tx_shift;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:348:25 */
  assign n2790 = n2769 ? state : n2785;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:348:25 */
  assign n2791 = n2769 ? scl_int : n2787;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:348:25 */
  assign n2792 = n2769 ? bit_cnt : n2788;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:348:25 */
  assign n2793 = n2769 ? tx_shift : n2789;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:348:25 */
  assign n2794 = n2771 & n2769;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:348:25 */
  assign n2795 = n2771 & n2769;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:346:25 */
  assign n2796 = n2766 ? state : n2790;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:346:25 */
  assign n2798 = n2766 ? 1'b1 : n2791;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:346:25 */
  assign n2799 = n2766 ? bit_cnt : n2792;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:346:25 */
  assign n2800 = n2766 ? tx_shift : n2793;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:346:25 */
  assign n2801 = n2766 ? anack : n2773;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:346:25 */
  assign n2802 = n2766 ? nack_flag : n2775;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:344:25 */
  assign n2803 = n2763 ? state : n2796;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:344:25 */
  assign n2805 = n2763 ? 1'b1 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:344:25 */
  assign n2806 = n2763 ? scl_int : n2798;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:344:25 */
  assign n2807 = n2763 ? bit_cnt : n2799;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:344:25 */
  assign n2808 = n2763 ? tx_shift : n2800;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:344:25 */
  assign n2809 = n2763 ? anack : n2801;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:344:25 */
  assign n2810 = n2763 ? nack_flag : n2802;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:343:21 */
  assign n2812 = state == 5'b01000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:365:34 */
  assign n2813 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:365:34 */
  assign n2815 = n2813 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:367:37 */
  assign n2818 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:367:37 */
  assign n2820 = n2818 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:369:37 */
  assign n2821 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:369:37 */
  assign n2823 = n2821 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:371:40 */
  assign n2824 = {29'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:371:40 */
  assign n2826 = n2824 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:374:52 */
  assign n2827 = {29'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:374:52 */
  assign n2829 = n2827 - 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:374:44 */
  assign n2830 = n2829[2:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:369:25 */
  assign n2832 = n2834 ? 5'b01010 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:371:29 */
  assign n2833 = n2826 ? bit_cnt : n2830;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:369:25 */
  assign n2834 = n2826 & n2823;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:369:25 */
  assign n2836 = n2823 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:369:25 */
  assign n2837 = n2823 ? n2833 : bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:367:25 */
  assign n2838 = n2820 ? state : n2832;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:367:25 */
  assign n2840 = n2820 ? 1'b1 : n2836;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:367:25 */
  assign n2841 = n2820 ? bit_cnt : n2837;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:365:25 */
  assign n2842 = n2815 ? state : n2838;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:365:25 */
  assign n2843 = n2815 ? n3365 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:365:25 */
  assign n2844 = n2815 ? scl_int : n2840;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:365:25 */
  assign n2845 = n2815 ? bit_cnt : n2841;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:364:21 */
  assign n2847 = state == 5'b01001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:379:34 */
  assign n2848 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:379:34 */
  assign n2850 = n2848 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:381:37 */
  assign n2851 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:381:37 */
  assign n2853 = n2851 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:383:37 */
  assign n2854 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:383:37 */
  assign n2856 = n2854 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:384:38 */
  assign n2858 = sda_i != 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:383:25 */
  assign n2860 = n2879 ? 1'b1 : nack_flag;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:387:37 */
  assign n2861 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:387:37 */
  assign n2863 = n2861 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:389:29 */
  assign n2866 = is_read ? 5'b01101 : 5'b01011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:389:29 */
  assign n2868 = is_read ? bit_cnt : 3'b111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:389:29 */
  assign n2869 = is_read ? tx_shift : data_wr;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:387:25 */
  assign n2870 = n2863 ? n2866 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:387:25 */
  assign n2872 = n2863 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:387:25 */
  assign n2873 = n2863 ? n2868 : bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:387:25 */
  assign n2874 = n2863 ? n2869 : tx_shift;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:383:25 */
  assign n2875 = n2856 ? state : n2870;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:383:25 */
  assign n2876 = n2856 ? scl_int : n2872;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:383:25 */
  assign n2877 = n2856 ? bit_cnt : n2873;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:383:25 */
  assign n2878 = n2856 ? tx_shift : n2874;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:383:25 */
  assign n2879 = n2858 & n2856;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:381:25 */
  assign n2880 = n2853 ? state : n2875;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:381:25 */
  assign n2882 = n2853 ? 1'b1 : n2876;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:381:25 */
  assign n2883 = n2853 ? bit_cnt : n2877;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:381:25 */
  assign n2884 = n2853 ? tx_shift : n2878;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:381:25 */
  assign n2885 = n2853 ? nack_flag : n2860;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:379:25 */
  assign n2886 = n2850 ? state : n2880;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:379:25 */
  assign n2888 = n2850 ? 1'b1 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:379:25 */
  assign n2889 = n2850 ? scl_int : n2882;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:379:25 */
  assign n2890 = n2850 ? bit_cnt : n2883;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:379:25 */
  assign n2891 = n2850 ? tx_shift : n2884;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:379:25 */
  assign n2892 = n2850 ? nack_flag : n2885;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:378:21 */
  assign n2894 = state == 5'b01010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:400:34 */
  assign n2895 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:400:34 */
  assign n2897 = n2895 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:402:37 */
  assign n2900 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:402:37 */
  assign n2902 = n2900 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:404:37 */
  assign n2903 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:404:37 */
  assign n2905 = n2903 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:406:40 */
  assign n2906 = {29'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:406:40 */
  assign n2908 = n2906 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:409:52 */
  assign n2909 = {29'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:409:52 */
  assign n2911 = n2909 - 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:409:44 */
  assign n2912 = n2911[2:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:404:25 */
  assign n2914 = n2916 ? 5'b01100 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:406:29 */
  assign n2915 = n2908 ? bit_cnt : n2912;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:404:25 */
  assign n2916 = n2908 & n2905;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:404:25 */
  assign n2918 = n2905 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:404:25 */
  assign n2919 = n2905 ? n2915 : bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:402:25 */
  assign n2920 = n2902 ? state : n2914;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:402:25 */
  assign n2922 = n2902 ? 1'b1 : n2918;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:402:25 */
  assign n2923 = n2902 ? bit_cnt : n2919;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:400:25 */
  assign n2924 = n2897 ? state : n2920;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:400:25 */
  assign n2925 = n2897 ? n3366 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:400:25 */
  assign n2926 = n2897 ? scl_int : n2922;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:400:25 */
  assign n2927 = n2897 ? bit_cnt : n2923;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:399:21 */
  assign n2929 = state == 5'b01011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:414:34 */
  assign n2930 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:414:34 */
  assign n2932 = n2930 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:416:37 */
  assign n2933 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:416:37 */
  assign n2935 = n2933 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:418:37 */
  assign n2936 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:418:37 */
  assign n2938 = n2936 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:419:38 */
  assign n2940 = sda_i != 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:418:25 */
  assign n2942 = n2952 ? 1'b1 : nack_flag;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:422:37 */
  assign n2943 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:422:37 */
  assign n2945 = n2943 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:422:25 */
  assign n2947 = n2945 ? 5'b10010 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:422:25 */
  assign n2949 = n2945 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:418:25 */
  assign n2950 = n2938 ? state : n2947;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:418:25 */
  assign n2951 = n2938 ? scl_int : n2949;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:418:25 */
  assign n2952 = n2940 & n2938;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:416:25 */
  assign n2953 = n2935 ? state : n2950;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:416:25 */
  assign n2955 = n2935 ? 1'b1 : n2951;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:416:25 */
  assign n2956 = n2935 ? nack_flag : n2942;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:414:25 */
  assign n2957 = n2932 ? state : n2953;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:414:25 */
  assign n2959 = n2932 ? 1'b1 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:414:25 */
  assign n2960 = n2932 ? scl_int : n2955;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:414:25 */
  assign n2961 = n2932 ? nack_flag : n2956;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:413:21 */
  assign n2963 = state == 5'b01100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:432:34 */
  assign n2964 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:432:34 */
  assign n2966 = n2964 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:435:37 */
  assign n2967 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:435:37 */
  assign n2969 = n2967 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:437:37 */
  assign n2970 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:437:37 */
  assign n2972 = n2970 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:439:37 */
  assign n2973 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:439:37 */
  assign n2975 = n2973 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:441:46 */
  assign n2977 = {addr, 1'b1};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:439:25 */
  assign n2979 = n2975 ? 5'b01110 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:439:25 */
  assign n2981 = n2975 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:439:25 */
  assign n2983 = n2975 ? 3'b111 : bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:439:25 */
  assign n2984 = n2975 ? n2977 : tx_shift;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:437:25 */
  assign n2985 = n2972 ? state : n2979;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:437:25 */
  assign n2987 = n2972 ? 1'b0 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:437:25 */
  assign n2988 = n2972 ? scl_int : n2981;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:437:25 */
  assign n2989 = n2972 ? bit_cnt : n2983;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:437:25 */
  assign n2990 = n2972 ? tx_shift : n2984;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:435:25 */
  assign n2991 = n2969 ? state : n2985;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:435:25 */
  assign n2992 = n2969 ? sda_int : n2987;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:435:25 */
  assign n2993 = n2969 ? scl_int : n2988;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:435:25 */
  assign n2994 = n2969 ? bit_cnt : n2989;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:435:25 */
  assign n2995 = n2969 ? tx_shift : n2990;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:432:25 */
  assign n2996 = n2966 ? state : n2991;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:432:25 */
  assign n2998 = n2966 ? 1'b1 : n2992;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:432:25 */
  assign n3000 = n2966 ? 1'b1 : n2993;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:432:25 */
  assign n3001 = n2966 ? bit_cnt : n2994;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:432:25 */
  assign n3002 = n2966 ? tx_shift : n2995;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:428:21 */
  assign n3004 = state == 5'b01101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:447:34 */
  assign n3005 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:447:34 */
  assign n3007 = n3005 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:449:37 */
  assign n3010 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:449:37 */
  assign n3012 = n3010 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:451:37 */
  assign n3013 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:451:37 */
  assign n3015 = n3013 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:453:40 */
  assign n3016 = {29'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:453:40 */
  assign n3018 = n3016 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:456:52 */
  assign n3019 = {29'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:456:52 */
  assign n3021 = n3019 - 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:456:44 */
  assign n3022 = n3021[2:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:451:25 */
  assign n3024 = n3026 ? 5'b01111 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:453:29 */
  assign n3025 = n3018 ? bit_cnt : n3022;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:451:25 */
  assign n3026 = n3018 & n3015;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:451:25 */
  assign n3028 = n3015 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:451:25 */
  assign n3029 = n3015 ? n3025 : bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:449:25 */
  assign n3030 = n3012 ? state : n3024;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:449:25 */
  assign n3032 = n3012 ? 1'b1 : n3028;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:449:25 */
  assign n3033 = n3012 ? bit_cnt : n3029;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:447:25 */
  assign n3034 = n3007 ? state : n3030;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:447:25 */
  assign n3035 = n3007 ? n3367 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:447:25 */
  assign n3036 = n3007 ? scl_int : n3032;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:447:25 */
  assign n3037 = n3007 ? bit_cnt : n3033;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:446:21 */
  assign n3039 = state == 5'b01110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:461:34 */
  assign n3040 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:461:34 */
  assign n3042 = n3040 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:463:37 */
  assign n3043 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:463:37 */
  assign n3045 = n3043 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:465:37 */
  assign n3046 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:465:37 */
  assign n3048 = n3046 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:466:38 */
  assign n3050 = sda_i != 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:465:25 */
  assign n3052 = n3065 ? 1'b1 : nack_flag;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:469:37 */
  assign n3053 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:469:37 */
  assign n3055 = n3053 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:469:25 */
  assign n3057 = n3055 ? 5'b10000 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:469:25 */
  assign n3059 = n3055 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:469:25 */
  assign n3061 = n3055 ? 3'b111 : bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:465:25 */
  assign n3062 = n3048 ? state : n3057;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:465:25 */
  assign n3063 = n3048 ? scl_int : n3059;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:465:25 */
  assign n3064 = n3048 ? bit_cnt : n3061;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:465:25 */
  assign n3065 = n3050 & n3048;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:463:25 */
  assign n3066 = n3045 ? state : n3062;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:463:25 */
  assign n3068 = n3045 ? 1'b1 : n3063;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:463:25 */
  assign n3069 = n3045 ? bit_cnt : n3064;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:463:25 */
  assign n3070 = n3045 ? nack_flag : n3052;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:461:25 */
  assign n3071 = n3042 ? state : n3066;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:461:25 */
  assign n3073 = n3042 ? 1'b1 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:461:25 */
  assign n3074 = n3042 ? scl_int : n3068;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:461:25 */
  assign n3075 = n3042 ? bit_cnt : n3069;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:461:25 */
  assign n3076 = n3042 ? nack_flag : n3070;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:460:21 */
  assign n3078 = state == 5'b01111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:477:34 */
  assign n3079 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:477:34 */
  assign n3081 = n3079 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:479:37 */
  assign n3082 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:479:37 */
  assign n3084 = n3082 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:481:37 */
  assign n3085 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:481:37 */
  assign n3087 = n3085 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:482:38 */
  assign n3088 = ~sda_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:482:29 */
  assign n3095 = n3088 ? n3402 : n3437;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:487:37 */
  assign n3096 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:487:37 */
  assign n3098 = n3096 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:489:40 */
  assign n3099 = {29'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:489:40 */
  assign n3101 = n3099 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:492:52 */
  assign n3102 = {29'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:492:52 */
  assign n3104 = n3102 - 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:492:44 */
  assign n3105 = n3104[2:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:487:25 */
  assign n3107 = n3109 ? 5'b10001 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:489:29 */
  assign n3108 = n3101 ? bit_cnt : n3105;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:487:25 */
  assign n3109 = n3101 & n3098;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:487:25 */
  assign n3111 = n3098 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:487:25 */
  assign n3112 = n3098 ? n3108 : bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:481:25 */
  assign n3113 = n3087 ? state : n3107;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:481:25 */
  assign n3114 = n3087 ? scl_int : n3111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:481:25 */
  assign n3115 = n3087 ? bit_cnt : n3112;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:481:25 */
  assign n3116 = n3087 ? n3095 : rx_shift;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:479:25 */
  assign n3117 = n3084 ? state : n3113;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:479:25 */
  assign n3119 = n3084 ? 1'b1 : n3114;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:479:25 */
  assign n3120 = n3084 ? bit_cnt : n3115;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:479:25 */
  assign n3121 = n3084 ? rx_shift : n3116;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:477:25 */
  assign n3122 = n3081 ? state : n3117;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:477:25 */
  assign n3124 = n3081 ? 1'b1 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:477:25 */
  assign n3125 = n3081 ? scl_int : n3119;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:477:25 */
  assign n3126 = n3081 ? bit_cnt : n3120;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:477:25 */
  assign n3127 = n3081 ? rx_shift : n3121;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:475:21 */
  assign n3129 = state == 5'b10000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:498:34 */
  assign n3130 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:498:34 */
  assign n3132 = n3130 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:500:37 */
  assign n3133 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:500:37 */
  assign n3135 = n3133 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:502:37 */
  assign n3136 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:502:37 */
  assign n3138 = n3136 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:502:25 */
  assign n3139 = n3138 ? rx_shift : n3334;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:502:25 */
  assign n3141 = n3138 ? 5'b10010 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:502:25 */
  assign n3143 = n3138 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:500:25 */
  assign n3144 = n3135 ? n3334 : n3139;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:500:25 */
  assign n3145 = n3135 ? state : n3141;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:500:25 */
  assign n3147 = n3135 ? 1'b1 : n3143;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:498:25 */
  assign n3148 = n3132 ? n3334 : n3144;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:498:25 */
  assign n3149 = n3132 ? state : n3145;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:498:25 */
  assign n3151 = n3132 ? 1'b1 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:498:25 */
  assign n3152 = n3132 ? scl_int : n3147;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:496:21 */
  assign n3154 = state == 5'b10001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:512:34 */
  assign n3155 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:512:34 */
  assign n3157 = n3155 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:514:37 */
  assign n3158 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:514:37 */
  assign n3160 = n3158 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:516:37 */
  assign n3161 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:516:37 */
  assign n3163 = n3161 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:518:37 */
  assign n3164 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:518:37 */
  assign n3166 = n3164 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:518:25 */
  assign n3168 = n3166 ? 1'b0 : n3335;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:518:25 */
  assign n3170 = n3166 ? 5'b00101 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:518:25 */
  assign n3172 = n3166 ? 1'b1 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:516:25 */
  assign n3173 = n3163 ? n3335 : n3168;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:516:25 */
  assign n3174 = n3163 ? state : n3170;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:516:25 */
  assign n3175 = n3163 ? sda_int : n3172;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:514:25 */
  assign n3176 = n3160 ? n3335 : n3173;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:514:25 */
  assign n3177 = n3160 ? state : n3174;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:514:25 */
  assign n3178 = n3160 ? sda_int : n3175;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:514:25 */
  assign n3180 = n3160 ? 1'b1 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:512:25 */
  assign n3181 = n3157 ? n3335 : n3176;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:512:25 */
  assign n3182 = n3157 ? state : n3177;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:512:25 */
  assign n3184 = n3157 ? 1'b0 : n3178;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:512:25 */
  assign n3185 = n3157 ? scl_int : n3180;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:508:21 */
  assign n3187 = state == 5'b10010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  assign n3188 = {n3187, n3154, n3129, n3078, n3039, n3004, n2963, n2929, n2894, n2847, n2812, n2760, n2725, n2691, n2665, n2581, n2579, n2574, n2569};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3188)
      19'b1000000000000000000: n3189 = n3334;
      19'b0100000000000000000: n3189 = n3148;
      19'b0010000000000000000: n3189 = n3334;
      19'b0001000000000000000: n3189 = n3334;
      19'b0000100000000000000: n3189 = n3334;
      19'b0000010000000000000: n3189 = n3334;
      19'b0000001000000000000: n3189 = n3334;
      19'b0000000100000000000: n3189 = n3334;
      19'b0000000010000000000: n3189 = n3334;
      19'b0000000001000000000: n3189 = n3334;
      19'b0000000000100000000: n3189 = n3334;
      19'b0000000000010000000: n3189 = n3334;
      19'b0000000000001000000: n3189 = n3334;
      19'b0000000000000100000: n3189 = n3334;
      19'b0000000000000010000: n3189 = n2649;
      19'b0000000000000001000: n3189 = n3334;
      19'b0000000000000000100: n3189 = n3334;
      19'b0000000000000000010: n3189 = n3334;
      19'b0000000000000000001: n3189 = n3334;
      default: n3189 = n3334;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3188)
      19'b1000000000000000000: n3190 = n3181;
      19'b0100000000000000000: n3190 = n3335;
      19'b0010000000000000000: n3190 = n3335;
      19'b0001000000000000000: n3190 = n3335;
      19'b0000100000000000000: n3190 = n3335;
      19'b0000010000000000000: n3190 = n3335;
      19'b0000001000000000000: n3190 = n3335;
      19'b0000000100000000000: n3190 = n3335;
      19'b0000000010000000000: n3190 = n3335;
      19'b0000000001000000000: n3190 = n3335;
      19'b0000000000100000000: n3190 = n3335;
      19'b0000000000010000000: n3190 = n3335;
      19'b0000000000001000000: n3190 = n3335;
      19'b0000000000000100000: n3190 = n3335;
      19'b0000000000000010000: n3190 = n2650;
      19'b0000000000000001000: n3190 = n3335;
      19'b0000000000000000100: n3190 = n3335;
      19'b0000000000000000010: n3190 = n3335;
      19'b0000000000000000001: n3190 = n3335;
      default: n3190 = n3335;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3188)
      19'b1000000000000000000: n3196 = n3182;
      19'b0100000000000000000: n3196 = n3149;
      19'b0010000000000000000: n3196 = n3122;
      19'b0001000000000000000: n3196 = n3071;
      19'b0000100000000000000: n3196 = n3034;
      19'b0000010000000000000: n3196 = n2996;
      19'b0000001000000000000: n3196 = n2957;
      19'b0000000100000000000: n3196 = n2924;
      19'b0000000010000000000: n3196 = n2886;
      19'b0000000001000000000: n3196 = n2842;
      19'b0000000000100000000: n3196 = n2803;
      19'b0000000000010000000: n3196 = n2755;
      19'b0000000000001000000: n3196 = n2718;
      19'b0000000000000100000: n3196 = n2686;
      19'b0000000000000010000: n3196 = n2652;
      19'b0000000000000001000: n3196 = 5'b00100;
      19'b0000000000000000100: n3196 = 5'b00011;
      19'b0000000000000000010: n3196 = 5'b00010;
      19'b0000000000000000001: n3196 = 5'b00001;
      default: n3196 = 5'b00101;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3188)
      19'b1000000000000000000: n3202 = n3184;
      19'b0100000000000000000: n3202 = n3151;
      19'b0010000000000000000: n3202 = n3124;
      19'b0001000000000000000: n3202 = n3073;
      19'b0000100000000000000: n3202 = n3035;
      19'b0000010000000000000: n3202 = n2998;
      19'b0000001000000000000: n3202 = n2959;
      19'b0000000100000000000: n3202 = n2925;
      19'b0000000010000000000: n3202 = n2888;
      19'b0000000001000000000: n3202 = n2843;
      19'b0000000000100000000: n3202 = n2805;
      19'b0000000000010000000: n3202 = n2756;
      19'b0000000000001000000: n3202 = n2720;
      19'b0000000000000100000: n3202 = 1'b1;
      19'b0000000000000010000: n3202 = 1'b1;
      19'b0000000000000001000: n3202 = sda_int;
      19'b0000000000000000100: n3202 = 1'b1;
      19'b0000000000000000010: n3202 = 1'b0;
      19'b0000000000000000001: n3202 = 1'b1;
      default: n3202 = sda_int;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3188)
      19'b1000000000000000000: n3206 = n3185;
      19'b0100000000000000000: n3206 = n3152;
      19'b0010000000000000000: n3206 = n3125;
      19'b0001000000000000000: n3206 = n3074;
      19'b0000100000000000000: n3206 = n3036;
      19'b0000010000000000000: n3206 = n3000;
      19'b0000001000000000000: n3206 = n2960;
      19'b0000000100000000000: n3206 = n2926;
      19'b0000000010000000000: n3206 = n2889;
      19'b0000000001000000000: n3206 = n2844;
      19'b0000000000100000000: n3206 = n2806;
      19'b0000000000010000000: n3206 = n2757;
      19'b0000000000001000000: n3206 = n2722;
      19'b0000000000000100000: n3206 = n2688;
      19'b0000000000000010000: n3206 = 1'b1;
      19'b0000000000000001000: n3206 = scl_int;
      19'b0000000000000000100: n3206 = scl_int;
      19'b0000000000000000010: n3206 = 1'b1;
      19'b0000000000000000001: n3206 = 1'b0;
      default: n3206 = scl_int;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3188)
      19'b1000000000000000000: n3208 = n2567;
      19'b0100000000000000000: n3208 = n2567;
      19'b0010000000000000000: n3208 = n2567;
      19'b0001000000000000000: n3208 = n2567;
      19'b0000100000000000000: n3208 = n2567;
      19'b0000010000000000000: n3208 = n2567;
      19'b0000001000000000000: n3208 = n2567;
      19'b0000000100000000000: n3208 = n2567;
      19'b0000000010000000000: n3208 = n2567;
      19'b0000000001000000000: n3208 = n2567;
      19'b0000000000100000000: n3208 = n2567;
      19'b0000000000010000000: n3208 = n2567;
      19'b0000000000001000000: n3208 = n2567;
      19'b0000000000000100000: n3208 = n2567;
      19'b0000000000000010000: n3208 = 2'b00;
      19'b0000000000000001000: n3208 = n2567;
      19'b0000000000000000100: n3208 = n2567;
      19'b0000000000000000010: n3208 = n2567;
      19'b0000000000000000001: n3208 = n2567;
      default: n3208 = n2567;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3188)
      19'b1000000000000000000: n3209 = bit_cnt;
      19'b0100000000000000000: n3209 = bit_cnt;
      19'b0010000000000000000: n3209 = n3126;
      19'b0001000000000000000: n3209 = n3075;
      19'b0000100000000000000: n3209 = n3037;
      19'b0000010000000000000: n3209 = n3001;
      19'b0000001000000000000: n3209 = bit_cnt;
      19'b0000000100000000000: n3209 = n2927;
      19'b0000000010000000000: n3209 = n2890;
      19'b0000000001000000000: n3209 = n2845;
      19'b0000000000100000000: n3209 = n2807;
      19'b0000000000010000000: n3209 = n2758;
      19'b0000000000001000000: n3209 = n2723;
      19'b0000000000000100000: n3209 = bit_cnt;
      19'b0000000000000010000: n3209 = bit_cnt;
      19'b0000000000000001000: n3209 = bit_cnt;
      19'b0000000000000000100: n3209 = bit_cnt;
      19'b0000000000000000010: n3209 = bit_cnt;
      19'b0000000000000000001: n3209 = bit_cnt;
      default: n3209 = bit_cnt;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3188)
      19'b1000000000000000000: n3210 = tx_shift;
      19'b0100000000000000000: n3210 = tx_shift;
      19'b0010000000000000000: n3210 = tx_shift;
      19'b0001000000000000000: n3210 = tx_shift;
      19'b0000100000000000000: n3210 = tx_shift;
      19'b0000010000000000000: n3210 = n3002;
      19'b0000001000000000000: n3210 = tx_shift;
      19'b0000000100000000000: n3210 = tx_shift;
      19'b0000000010000000000: n3210 = n2891;
      19'b0000000001000000000: n3210 = tx_shift;
      19'b0000000000100000000: n3210 = n2808;
      19'b0000000000010000000: n3210 = tx_shift;
      19'b0000000000001000000: n3210 = tx_shift;
      19'b0000000000000100000: n3210 = tx_shift;
      19'b0000000000000010000: n3210 = n2653;
      19'b0000000000000001000: n3210 = tx_shift;
      19'b0000000000000000100: n3210 = tx_shift;
      19'b0000000000000000010: n3210 = tx_shift;
      19'b0000000000000000001: n3210 = tx_shift;
      default: n3210 = tx_shift;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3188)
      19'b1000000000000000000: n3211 = rx_shift;
      19'b0100000000000000000: n3211 = rx_shift;
      19'b0010000000000000000: n3211 = n3127;
      19'b0001000000000000000: n3211 = rx_shift;
      19'b0000100000000000000: n3211 = rx_shift;
      19'b0000010000000000000: n3211 = rx_shift;
      19'b0000001000000000000: n3211 = rx_shift;
      19'b0000000100000000000: n3211 = rx_shift;
      19'b0000000010000000000: n3211 = rx_shift;
      19'b0000000001000000000: n3211 = rx_shift;
      19'b0000000000100000000: n3211 = rx_shift;
      19'b0000000000010000000: n3211 = rx_shift;
      19'b0000000000001000000: n3211 = rx_shift;
      19'b0000000000000100000: n3211 = rx_shift;
      19'b0000000000000010000: n3211 = rx_shift;
      19'b0000000000000001000: n3211 = rx_shift;
      19'b0000000000000000100: n3211 = rx_shift;
      19'b0000000000000000010: n3211 = rx_shift;
      19'b0000000000000000001: n3211 = rx_shift;
      default: n3211 = rx_shift;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3188)
      19'b1000000000000000000: n3212 = is_read;
      19'b0100000000000000000: n3212 = is_read;
      19'b0010000000000000000: n3212 = is_read;
      19'b0001000000000000000: n3212 = is_read;
      19'b0000100000000000000: n3212 = is_read;
      19'b0000010000000000000: n3212 = is_read;
      19'b0000001000000000000: n3212 = is_read;
      19'b0000000100000000000: n3212 = is_read;
      19'b0000000010000000000: n3212 = is_read;
      19'b0000000001000000000: n3212 = is_read;
      19'b0000000000100000000: n3212 = is_read;
      19'b0000000000010000000: n3212 = is_read;
      19'b0000000000001000000: n3212 = is_read;
      19'b0000000000000100000: n3212 = is_read;
      19'b0000000000000010000: n3212 = n2654;
      19'b0000000000000001000: n3212 = is_read;
      19'b0000000000000000100: n3212 = is_read;
      19'b0000000000000000010: n3212 = is_read;
      19'b0000000000000000001: n3212 = is_read;
      default: n3212 = is_read;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3188)
      19'b1000000000000000000: n3213 = n2551;
      19'b0100000000000000000: n3213 = n2551;
      19'b0010000000000000000: n3213 = n2551;
      19'b0001000000000000000: n3213 = n2551;
      19'b0000100000000000000: n3213 = n2551;
      19'b0000010000000000000: n3213 = n2551;
      19'b0000001000000000000: n3213 = n2551;
      19'b0000000100000000000: n3213 = n2551;
      19'b0000000010000000000: n3213 = n2551;
      19'b0000000001000000000: n3213 = n2551;
      19'b0000000000100000000: n3213 = n2551;
      19'b0000000000010000000: n3213 = n2551;
      19'b0000000000001000000: n3213 = n2551;
      19'b0000000000000100000: n3213 = n2551;
      19'b0000000000000010000: n3213 = n2655;
      19'b0000000000000001000: n3213 = n2551;
      19'b0000000000000000100: n3213 = n2551;
      19'b0000000000000000010: n3213 = n2551;
      19'b0000000000000000001: n3213 = n2551;
      default: n3213 = n2551;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3188)
      19'b1000000000000000000: n3214 = scl_drv;
      19'b0100000000000000000: n3214 = scl_drv;
      19'b0010000000000000000: n3214 = scl_drv;
      19'b0001000000000000000: n3214 = scl_drv;
      19'b0000100000000000000: n3214 = scl_drv;
      19'b0000010000000000000: n3214 = scl_drv;
      19'b0000001000000000000: n3214 = scl_drv;
      19'b0000000100000000000: n3214 = scl_drv;
      19'b0000000010000000000: n3214 = scl_drv;
      19'b0000000001000000000: n3214 = scl_drv;
      19'b0000000000100000000: n3214 = scl_drv;
      19'b0000000000010000000: n3214 = scl_drv;
      19'b0000000000001000000: n3214 = scl_drv;
      19'b0000000000000100000: n3214 = scl_drv;
      19'b0000000000000010000: n3214 = scl_drv;
      19'b0000000000000001000: n3214 = scl_drv;
      19'b0000000000000000100: n3214 = scl_drv;
      19'b0000000000000000010: n3214 = n2572;
      19'b0000000000000000001: n3214 = scl_drv;
      default: n3214 = scl_drv;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3188)
      19'b1000000000000000000: n3215 = sda_drv;
      19'b0100000000000000000: n3215 = sda_drv;
      19'b0010000000000000000: n3215 = sda_drv;
      19'b0001000000000000000: n3215 = sda_drv;
      19'b0000100000000000000: n3215 = sda_drv;
      19'b0000010000000000000: n3215 = sda_drv;
      19'b0000001000000000000: n3215 = sda_drv;
      19'b0000000100000000000: n3215 = sda_drv;
      19'b0000000010000000000: n3215 = sda_drv;
      19'b0000000001000000000: n3215 = sda_drv;
      19'b0000000000100000000: n3215 = sda_drv;
      19'b0000000000010000000: n3215 = sda_drv;
      19'b0000000000001000000: n3215 = sda_drv;
      19'b0000000000000100000: n3215 = sda_drv;
      19'b0000000000000010000: n3215 = sda_drv;
      19'b0000000000000001000: n3215 = sda_drv;
      19'b0000000000000000100: n3215 = n2577;
      19'b0000000000000000010: n3215 = sda_drv;
      19'b0000000000000000001: n3215 = sda_drv;
      default: n3215 = sda_drv;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3188)
      19'b1000000000000000000: n3217 = st_done;
      19'b0100000000000000000: n3217 = st_done;
      19'b0010000000000000000: n3217 = st_done;
      19'b0001000000000000000: n3217 = st_done;
      19'b0000100000000000000: n3217 = st_done;
      19'b0000010000000000000: n3217 = st_done;
      19'b0000001000000000000: n3217 = st_done;
      19'b0000000100000000000: n3217 = st_done;
      19'b0000000010000000000: n3217 = st_done;
      19'b0000000001000000000: n3217 = st_done;
      19'b0000000000100000000: n3217 = st_done;
      19'b0000000000010000000: n3217 = st_done;
      19'b0000000000001000000: n3217 = st_done;
      19'b0000000000000100000: n3217 = st_done;
      19'b0000000000000010000: n3217 = st_done;
      19'b0000000000000001000: n3217 = 1'b1;
      19'b0000000000000000100: n3217 = st_done;
      19'b0000000000000000010: n3217 = st_done;
      19'b0000000000000000001: n3217 = st_done;
      default: n3217 = st_done;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3188)
      19'b1000000000000000000: n3218 = is_probe;
      19'b0100000000000000000: n3218 = is_probe;
      19'b0010000000000000000: n3218 = is_probe;
      19'b0001000000000000000: n3218 = is_probe;
      19'b0000100000000000000: n3218 = is_probe;
      19'b0000010000000000000: n3218 = is_probe;
      19'b0000001000000000000: n3218 = is_probe;
      19'b0000000100000000000: n3218 = is_probe;
      19'b0000000010000000000: n3218 = is_probe;
      19'b0000000001000000000: n3218 = is_probe;
      19'b0000000000100000000: n3218 = is_probe;
      19'b0000000000010000000: n3218 = is_probe;
      19'b0000000000001000000: n3218 = is_probe;
      19'b0000000000000100000: n3218 = is_probe;
      19'b0000000000000010000: n3218 = n2656;
      19'b0000000000000001000: n3218 = is_probe;
      19'b0000000000000000100: n3218 = is_probe;
      19'b0000000000000000010: n3218 = is_probe;
      19'b0000000000000000001: n3218 = is_probe;
      default: n3218 = is_probe;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3188)
      19'b1000000000000000000: n3220 = rec_cnt;
      19'b0100000000000000000: n3220 = rec_cnt;
      19'b0010000000000000000: n3220 = rec_cnt;
      19'b0001000000000000000: n3220 = rec_cnt;
      19'b0000100000000000000: n3220 = rec_cnt;
      19'b0000010000000000000: n3220 = rec_cnt;
      19'b0000001000000000000: n3220 = rec_cnt;
      19'b0000000100000000000: n3220 = rec_cnt;
      19'b0000000010000000000: n3220 = rec_cnt;
      19'b0000000001000000000: n3220 = rec_cnt;
      19'b0000000000100000000: n3220 = rec_cnt;
      19'b0000000000010000000: n3220 = rec_cnt;
      19'b0000000000001000000: n3220 = rec_cnt;
      19'b0000000000000100000: n3220 = n2689;
      19'b0000000000000010000: n3220 = n2658;
      19'b0000000000000001000: n3220 = 4'b0000;
      19'b0000000000000000100: n3220 = rec_cnt;
      19'b0000000000000000010: n3220 = rec_cnt;
      19'b0000000000000000001: n3220 = rec_cnt;
      default: n3220 = rec_cnt;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3188)
      19'b1000000000000000000: n3221 = rec_tries;
      19'b0100000000000000000: n3221 = rec_tries;
      19'b0010000000000000000: n3221 = rec_tries;
      19'b0001000000000000000: n3221 = rec_tries;
      19'b0000100000000000000: n3221 = rec_tries;
      19'b0000010000000000000: n3221 = rec_tries;
      19'b0000001000000000000: n3221 = rec_tries;
      19'b0000000100000000000: n3221 = rec_tries;
      19'b0000000010000000000: n3221 = rec_tries;
      19'b0000000001000000000: n3221 = rec_tries;
      19'b0000000000100000000: n3221 = rec_tries;
      19'b0000000000010000000: n3221 = rec_tries;
      19'b0000000000001000000: n3221 = rec_tries;
      19'b0000000000000100000: n3221 = rec_tries;
      19'b0000000000000010000: n3221 = n2659;
      19'b0000000000000001000: n3221 = rec_tries;
      19'b0000000000000000100: n3221 = rec_tries;
      19'b0000000000000000010: n3221 = rec_tries;
      19'b0000000000000000001: n3221 = rec_tries;
      default: n3221 = rec_tries;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3188)
      19'b1000000000000000000: n3222 = recovered_i;
      19'b0100000000000000000: n3222 = recovered_i;
      19'b0010000000000000000: n3222 = recovered_i;
      19'b0001000000000000000: n3222 = recovered_i;
      19'b0000100000000000000: n3222 = recovered_i;
      19'b0000010000000000000: n3222 = recovered_i;
      19'b0000001000000000000: n3222 = recovered_i;
      19'b0000000100000000000: n3222 = recovered_i;
      19'b0000000010000000000: n3222 = recovered_i;
      19'b0000000001000000000: n3222 = recovered_i;
      19'b0000000000100000000: n3222 = recovered_i;
      19'b0000000000010000000: n3222 = recovered_i;
      19'b0000000000001000000: n3222 = recovered_i;
      19'b0000000000000100000: n3222 = recovered_i;
      19'b0000000000000010000: n3222 = n2661;
      19'b0000000000000001000: n3222 = recovered_i;
      19'b0000000000000000100: n3222 = recovered_i;
      19'b0000000000000000010: n3222 = recovered_i;
      19'b0000000000000000001: n3222 = recovered_i;
      default: n3222 = recovered_i;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3188)
      19'b1000000000000000000: n3223 = anack;
      19'b0100000000000000000: n3223 = anack;
      19'b0010000000000000000: n3223 = anack;
      19'b0001000000000000000: n3223 = anack;
      19'b0000100000000000000: n3223 = anack;
      19'b0000010000000000000: n3223 = anack;
      19'b0000001000000000000: n3223 = anack;
      19'b0000000100000000000: n3223 = anack;
      19'b0000000010000000000: n3223 = anack;
      19'b0000000001000000000: n3223 = anack;
      19'b0000000000100000000: n3223 = n2809;
      19'b0000000000010000000: n3223 = anack;
      19'b0000000000001000000: n3223 = anack;
      19'b0000000000000100000: n3223 = anack;
      19'b0000000000000010000: n3223 = n2662;
      19'b0000000000000001000: n3223 = anack;
      19'b0000000000000000100: n3223 = anack;
      19'b0000000000000000010: n3223 = anack;
      19'b0000000000000000001: n3223 = anack;
      default: n3223 = anack;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3188)
      19'b1000000000000000000: n3224 = nack_flag;
      19'b0100000000000000000: n3224 = nack_flag;
      19'b0010000000000000000: n3224 = nack_flag;
      19'b0001000000000000000: n3224 = n3076;
      19'b0000100000000000000: n3224 = nack_flag;
      19'b0000010000000000000: n3224 = nack_flag;
      19'b0000001000000000000: n3224 = n2961;
      19'b0000000100000000000: n3224 = nack_flag;
      19'b0000000010000000000: n3224 = n2892;
      19'b0000000001000000000: n3224 = nack_flag;
      19'b0000000000100000000: n3224 = n2810;
      19'b0000000000010000000: n3224 = nack_flag;
      19'b0000000000001000000: n3224 = nack_flag;
      19'b0000000000000100000: n3224 = nack_flag;
      19'b0000000000000010000: n3224 = n2663;
      19'b0000000000000001000: n3224 = nack_flag;
      19'b0000000000000000100: n3224 = nack_flag;
      19'b0000000000000000010: n3224 = nack_flag;
      19'b0000000000000000001: n3224 = nack_flag;
      default: n3224 = nack_flag;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3188)
      19'b1000000000000000000: n3225 = stuck_flag;
      19'b0100000000000000000: n3225 = stuck_flag;
      19'b0010000000000000000: n3225 = stuck_flag;
      19'b0001000000000000000: n3225 = stuck_flag;
      19'b0000100000000000000: n3225 = stuck_flag;
      19'b0000010000000000000: n3225 = stuck_flag;
      19'b0000001000000000000: n3225 = stuck_flag;
      19'b0000000100000000000: n3225 = stuck_flag;
      19'b0000000010000000000: n3225 = stuck_flag;
      19'b0000000001000000000: n3225 = stuck_flag;
      19'b0000000000100000000: n3225 = stuck_flag;
      19'b0000000000010000000: n3225 = stuck_flag;
      19'b0000000000001000000: n3225 = stuck_flag;
      19'b0000000000000100000: n3225 = stuck_flag;
      19'b0000000000000010000: n3225 = n2614;
      19'b0000000000000001000: n3225 = stuck_flag;
      19'b0000000000000000100: n3225 = stuck_flag;
      19'b0000000000000000010: n3225 = stuck_flag;
      19'b0000000000000000001: n3225 = stuck_flag;
      default: n3225 = stuck_flag;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3188)
      19'b1000000000000000000: n3226 = scl_low;
      19'b0100000000000000000: n3226 = scl_low;
      19'b0010000000000000000: n3226 = scl_low;
      19'b0001000000000000000: n3226 = scl_low;
      19'b0000100000000000000: n3226 = scl_low;
      19'b0000010000000000000: n3226 = scl_low;
      19'b0000001000000000000: n3226 = scl_low;
      19'b0000000100000000000: n3226 = scl_low;
      19'b0000000010000000000: n3226 = scl_low;
      19'b0000000001000000000: n3226 = scl_low;
      19'b0000000000100000000: n3226 = scl_low;
      19'b0000000000010000000: n3226 = scl_low;
      19'b0000000000001000000: n3226 = scl_low;
      19'b0000000000000100000: n3226 = scl_low;
      19'b0000000000000010000: n3226 = n2615;
      19'b0000000000000001000: n3226 = scl_low;
      19'b0000000000000000100: n3226 = scl_low;
      19'b0000000000000000010: n3226 = scl_low;
      19'b0000000000000000001: n3226 = scl_low;
      default: n3226 = scl_low;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3188)
      19'b1000000000000000000: n3227 = sda_low;
      19'b0100000000000000000: n3227 = sda_low;
      19'b0010000000000000000: n3227 = sda_low;
      19'b0001000000000000000: n3227 = sda_low;
      19'b0000100000000000000: n3227 = sda_low;
      19'b0000010000000000000: n3227 = sda_low;
      19'b0000001000000000000: n3227 = sda_low;
      19'b0000000100000000000: n3227 = sda_low;
      19'b0000000010000000000: n3227 = sda_low;
      19'b0000000001000000000: n3227 = sda_low;
      19'b0000000000100000000: n3227 = sda_low;
      19'b0000000000010000000: n3227 = sda_low;
      19'b0000000000001000000: n3227 = sda_low;
      19'b0000000000000100000: n3227 = sda_low;
      19'b0000000000000010000: n3227 = n2616;
      19'b0000000000000001000: n3227 = sda_low;
      19'b0000000000000000100: n3227 = sda_low;
      19'b0000000000000000010: n3227 = sda_low;
      19'b0000000000000000001: n3227 = sda_low;
      default: n3227 = sda_low;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3188)
      19'b1000000000000000000: n3228 = scl_low_cnt;
      19'b0100000000000000000: n3228 = scl_low_cnt;
      19'b0010000000000000000: n3228 = scl_low_cnt;
      19'b0001000000000000000: n3228 = scl_low_cnt;
      19'b0000100000000000000: n3228 = scl_low_cnt;
      19'b0000010000000000000: n3228 = scl_low_cnt;
      19'b0000001000000000000: n3228 = scl_low_cnt;
      19'b0000000100000000000: n3228 = scl_low_cnt;
      19'b0000000010000000000: n3228 = scl_low_cnt;
      19'b0000000001000000000: n3228 = scl_low_cnt;
      19'b0000000000100000000: n3228 = scl_low_cnt;
      19'b0000000000010000000: n3228 = scl_low_cnt;
      19'b0000000000001000000: n3228 = scl_low_cnt;
      19'b0000000000000100000: n3228 = scl_low_cnt;
      19'b0000000000000010000: n3228 = n2617;
      19'b0000000000000001000: n3228 = scl_low_cnt;
      19'b0000000000000000100: n3228 = scl_low_cnt;
      19'b0000000000000000010: n3228 = scl_low_cnt;
      19'b0000000000000000001: n3228 = scl_low_cnt;
      default: n3228 = scl_low_cnt;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3188)
      19'b1000000000000000000: n3229 = sda_low_cnt;
      19'b0100000000000000000: n3229 = sda_low_cnt;
      19'b0010000000000000000: n3229 = sda_low_cnt;
      19'b0001000000000000000: n3229 = sda_low_cnt;
      19'b0000100000000000000: n3229 = sda_low_cnt;
      19'b0000010000000000000: n3229 = sda_low_cnt;
      19'b0000001000000000000: n3229 = sda_low_cnt;
      19'b0000000100000000000: n3229 = sda_low_cnt;
      19'b0000000010000000000: n3229 = sda_low_cnt;
      19'b0000000001000000000: n3229 = sda_low_cnt;
      19'b0000000000100000000: n3229 = sda_low_cnt;
      19'b0000000000010000000: n3229 = sda_low_cnt;
      19'b0000000000001000000: n3229 = sda_low_cnt;
      19'b0000000000000100000: n3229 = sda_low_cnt;
      19'b0000000000000010000: n3229 = n2618;
      19'b0000000000000001000: n3229 = sda_low_cnt;
      19'b0000000000000000100: n3229 = sda_low_cnt;
      19'b0000000000000000010: n3229 = sda_low_cnt;
      19'b0000000000000000001: n3229 = sda_low_cnt;
      default: n3229 = sda_low_cnt;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3230 = n2554 ? n3334 : n3189;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3231 = n2554 ? n3335 : n3190;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3232 = n2554 ? state : n3196;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3233 = n2554 ? sda_int : n3202;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3234 = n2554 ? scl_int : n3206;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3236 = n2554 ? n2558 : 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3237 = n2554 ? phase : n3208;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3238 = n2554 ? bit_cnt : n3209;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3239 = n2554 ? tx_shift : n3210;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3240 = n2554 ? rx_shift : n3211;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3241 = n2554 ? is_read : n3212;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3242 = n2554 ? n2551 : n3213;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3243 = n2554 ? scl_drv : n3214;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3244 = n2554 ? sda_drv : n3215;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3245 = n2554 ? st_done : n3217;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3246 = n2554 ? is_probe : n3218;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3247 = n2554 ? rec_cnt : n3220;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3248 = n2554 ? rec_tries : n3221;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3249 = n2554 ? recovered_i : n3222;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3250 = n2554 ? anack : n3223;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3251 = n2554 ? nack_flag : n3224;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3252 = n2554 ? stuck_flag : n3225;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3253 = n2554 ? scl_low : n3226;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3254 = n2554 ? sda_low : n3227;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3255 = n2554 ? scl_low_cnt : n3228;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3256 = n2554 ? sda_low_cnt : n3229;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2548)
    if (n2548)
      n3334 <= 8'b00000000;
    else
      n3334 <= n3230;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2548)
    if (n2548)
      n3335 <= 1'b0;
    else
      n3335 <= n3231;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2548)
    if (n2548)
      n3336 <= 5'b00000;
    else
      n3336 <= n3232;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2548)
    if (n2548)
      n3337 <= 1'b1;
    else
      n3337 <= n3233;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2548)
    if (n2548)
      n3338 <= 1'b1;
    else
      n3338 <= n3234;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2548)
    if (n2548)
      n3339 <= 8'b00000000;
    else
      n3339 <= n3236;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2548)
    if (n2548)
      n3340 <= 2'b00;
    else
      n3340 <= n3237;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2548)
    if (n2548)
      n3341 <= 3'b111;
    else
      n3341 <= n3238;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2548)
    if (n2548)
      n3342 <= 8'b00000000;
    else
      n3342 <= n3239;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2548)
    if (n2548)
      n3343 <= 8'b00000000;
    else
      n3343 <= n3240;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2548)
    if (n2548)
      n3344 <= 1'b0;
    else
      n3344 <= n3241;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2548)
    if (n2548)
      n3345 <= 1'b0;
    else
      n3345 <= n3242;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2548)
    if (n2548)
      n3346 <= 1'b0;
    else
      n3346 <= n3243;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2548)
    if (n2548)
      n3347 <= 1'b0;
    else
      n3347 <= n3244;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2548)
    if (n2548)
      n3348 <= 1'b0;
    else
      n3348 <= n3245;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:100:12 */
  assign n3349 = ~n2548;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  assign n3350 = n3349 ? n3246 : is_probe;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk)
    n3351 <= n3350;
  initial
    n3351 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2548)
    if (n2548)
      n3352 <= 4'b0000;
    else
      n3352 <= n3247;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2548)
    if (n2548)
      n3353 <= 4'b0000;
    else
      n3353 <= n3248;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2548)
    if (n2548)
      n3354 <= 1'b0;
    else
      n3354 <= n3249;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:107:12 */
  assign n3355 = ~n2548;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  assign n3356 = n3355 ? n3250 : anack;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk)
    n3357 <= n3356;
  initial
    n3357 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2548)
    if (n2548)
      n3358 <= 1'b0;
    else
      n3358 <= n3251;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2548)
    if (n2548)
      n3359 <= 1'b0;
    else
      n3359 <= n3252;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2548)
    if (n2548)
      n3360 <= 1'b0;
    else
      n3360 <= n3253;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2548)
    if (n2548)
      n3361 <= 1'b0;
    else
      n3361 <= n3254;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2548)
    if (n2548)
      n3362 <= 8'b00000000;
    else
      n3362 <= n3255;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2548)
    if (n2548)
      n3363 <= 8'b00000000;
    else
      n3363 <= n3256;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:331:49 */
  assign n3364 = tx_shift[bit_cnt * 1 +: 1]; //(Bmux)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:366:49 */
  assign n3365 = tx_shift[bit_cnt * 1 +: 1]; //(Bmux)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:401:49 */
  assign n3366 = tx_shift[bit_cnt * 1 +: 1]; //(Bmux)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:448:49 */
  assign n3367 = tx_shift[bit_cnt * 1 +: 1]; //(Bmux)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3368 = bit_cnt[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3369 = ~n3368;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3370 = bit_cnt[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3371 = ~n3370;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3372 = n3369 & n3371;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3373 = n3369 & n3370;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3374 = n3368 & n3371;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3375 = n3368 & n3370;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3376 = bit_cnt[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3377 = ~n3376;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3378 = n3372 & n3377;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3379 = n3372 & n3376;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3380 = n3373 & n3377;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3381 = n3373 & n3376;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3382 = n3374 & n3377;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3383 = n3374 & n3376;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3384 = n3375 & n3377;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3385 = n3375 & n3376;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3386 = rx_shift[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3387 = n3378 ? 1'b0 : n3386;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3388 = rx_shift[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3389 = n3379 ? 1'b0 : n3388;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3390 = rx_shift[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3391 = n3380 ? 1'b0 : n3390;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3392 = rx_shift[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3393 = n3381 ? 1'b0 : n3392;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3394 = rx_shift[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3395 = n3382 ? 1'b0 : n3394;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3396 = rx_shift[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3397 = n3383 ? 1'b0 : n3396;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3398 = rx_shift[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3399 = n3384 ? 1'b0 : n3398;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3400 = rx_shift[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3401 = n3385 ? 1'b0 : n3400;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3402 = {n3401, n3399, n3397, n3395, n3393, n3391, n3389, n3387};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3403 = bit_cnt[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3404 = ~n3403;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3405 = bit_cnt[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3406 = ~n3405;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3407 = n3404 & n3406;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3408 = n3404 & n3405;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3409 = n3403 & n3406;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3410 = n3403 & n3405;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3411 = bit_cnt[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3412 = ~n3411;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3413 = n3407 & n3412;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3414 = n3407 & n3411;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3415 = n3408 & n3412;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3416 = n3408 & n3411;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3417 = n3409 & n3412;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3418 = n3409 & n3411;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3419 = n3410 & n3412;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3420 = n3410 & n3411;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3421 = rx_shift[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3422 = n3413 ? 1'b1 : n3421;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3423 = rx_shift[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3424 = n3414 ? 1'b1 : n3423;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3425 = rx_shift[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3426 = n3415 ? 1'b1 : n3425;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3427 = rx_shift[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3428 = n3416 ? 1'b1 : n3427;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3429 = rx_shift[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3430 = n3417 ? 1'b1 : n3429;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3431 = rx_shift[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3432 = n3418 ? 1'b1 : n3431;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3433 = rx_shift[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3434 = n3419 ? 1'b1 : n3433;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3435 = rx_shift[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3436 = n3420 ? 1'b1 : n3435;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3437 = {n3436, n3434, n3432, n3430, n3428, n3426, n3424, n3422};
endmodule
