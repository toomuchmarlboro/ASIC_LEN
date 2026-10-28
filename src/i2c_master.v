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
  wire n2673;
  wire n2676;
  wire [31:0] n2677;
  wire n2679;
  wire [31:0] n2680;
  wire [31:0] n2682;
  wire [7:0] n2683;
  wire [31:0] n2684;
  wire n2686;
  wire [31:0] n2687;
  wire [31:0] n2689;
  wire [1:0] n2690;
  wire [1:0] n2692;
  wire n2694;
  wire n2695;
  wire n2697;
  wire n2699;
  wire n2700;
  wire n2702;
  wire n2704;
  wire n2706;
  wire n2707;
  wire n2708;
  wire [31:0] n2709;
  wire n2711;
  wire [31:0] n2712;
  wire [31:0] n2714;
  wire [7:0] n2715;
  wire n2717;
  wire [7:0] n2718;
  wire n2720;
  wire [7:0] n2722;
  wire n2723;
  wire [31:0] n2724;
  wire n2726;
  wire [31:0] n2727;
  wire [31:0] n2729;
  wire [7:0] n2730;
  wire n2732;
  wire [7:0] n2733;
  wire n2735;
  wire [7:0] n2737;
  wire n2738;
  wire n2739;
  wire n2740;
  wire n2741;
  wire [7:0] n2742;
  wire [7:0] n2743;
  wire n2744;
  wire n2745;
  wire n2746;
  wire [31:0] n2747;
  wire n2749;
  wire n2750;
  wire [31:0] n2751;
  wire [31:0] n2753;
  wire [3:0] n2754;
  wire [7:0] n2756;
  wire [7:0] n2758;
  wire n2759;
  wire n2762;
  wire [4:0] n2764;
  wire [7:0] n2765;
  wire n2766;
  wire n2768;
  wire n2769;
  wire n2771;
  wire n2773;
  wire [7:0] n2774;
  wire n2775;
  wire [4:0] n2777;
  wire [7:0] n2778;
  wire n2779;
  wire n2780;
  wire n2781;
  wire [3:0] n2783;
  wire [3:0] n2784;
  wire n2786;
  wire n2787;
  wire n2788;
  wire n2790;
  wire [31:0] n2791;
  wire n2793;
  wire [31:0] n2794;
  wire n2796;
  wire [31:0] n2797;
  wire n2799;
  wire [31:0] n2800;
  wire [31:0] n2802;
  wire [3:0] n2803;
  wire [4:0] n2805;
  wire [3:0] n2806;
  wire n2807;
  wire n2809;
  wire [3:0] n2810;
  wire [4:0] n2811;
  wire n2813;
  wire [3:0] n2814;
  wire n2816;
  wire [31:0] n2817;
  wire n2819;
  wire [31:0] n2820;
  wire n2822;
  wire [31:0] n2823;
  wire n2825;
  wire [31:0] n2826;
  wire n2828;
  wire [4:0] n2830;
  wire n2832;
  wire [2:0] n2834;
  wire [4:0] n2835;
  wire n2836;
  wire [2:0] n2837;
  wire [4:0] n2838;
  wire n2840;
  wire n2841;
  wire [2:0] n2842;
  wire [4:0] n2843;
  wire n2845;
  wire n2847;
  wire [2:0] n2848;
  wire n2850;
  wire [31:0] n2851;
  wire n2853;
  wire [31:0] n2856;
  wire n2858;
  wire [31:0] n2859;
  wire n2861;
  wire [31:0] n2862;
  wire n2864;
  wire [31:0] n2865;
  wire [31:0] n2867;
  wire [2:0] n2868;
  wire [4:0] n2870;
  wire [2:0] n2871;
  wire n2872;
  wire n2874;
  wire [2:0] n2875;
  wire [4:0] n2876;
  wire n2878;
  wire [2:0] n2879;
  wire [4:0] n2880;
  wire n2881;
  wire n2882;
  wire [2:0] n2883;
  wire n2885;
  wire [31:0] n2886;
  wire n2888;
  wire [31:0] n2889;
  wire n2891;
  wire [31:0] n2892;
  wire n2894;
  wire n2896;
  wire n2898;
  wire n2900;
  wire [31:0] n2901;
  wire n2903;
  wire [4:0] n2906;
  wire [2:0] n2908;
  wire [7:0] n2909;
  wire [4:0] n2910;
  wire n2912;
  wire [2:0] n2913;
  wire [7:0] n2914;
  wire [4:0] n2915;
  wire n2916;
  wire [2:0] n2917;
  wire [7:0] n2918;
  wire n2919;
  wire n2920;
  wire [4:0] n2921;
  wire n2923;
  wire [2:0] n2924;
  wire [7:0] n2925;
  wire n2926;
  wire n2927;
  wire [4:0] n2928;
  wire n2930;
  wire n2931;
  wire [2:0] n2932;
  wire [7:0] n2933;
  wire n2934;
  wire n2935;
  wire n2937;
  wire [31:0] n2938;
  wire n2940;
  wire [31:0] n2943;
  wire n2945;
  wire [31:0] n2946;
  wire n2948;
  wire [31:0] n2949;
  wire n2951;
  wire [31:0] n2952;
  wire [31:0] n2954;
  wire [2:0] n2955;
  wire [4:0] n2957;
  wire [2:0] n2958;
  wire n2959;
  wire n2961;
  wire [2:0] n2962;
  wire [4:0] n2963;
  wire n2965;
  wire [2:0] n2966;
  wire [4:0] n2967;
  wire n2968;
  wire n2969;
  wire [2:0] n2970;
  wire n2972;
  wire [31:0] n2973;
  wire n2975;
  wire [31:0] n2976;
  wire n2978;
  wire [31:0] n2979;
  wire n2981;
  wire n2983;
  wire n2985;
  wire [31:0] n2986;
  wire n2988;
  wire [4:0] n2991;
  wire [2:0] n2993;
  wire [7:0] n2994;
  wire [4:0] n2995;
  wire n2997;
  wire [2:0] n2998;
  wire [7:0] n2999;
  wire [4:0] n3000;
  wire n3001;
  wire [2:0] n3002;
  wire [7:0] n3003;
  wire n3004;
  wire [4:0] n3005;
  wire n3007;
  wire [2:0] n3008;
  wire [7:0] n3009;
  wire n3010;
  wire [4:0] n3011;
  wire n3013;
  wire n3014;
  wire [2:0] n3015;
  wire [7:0] n3016;
  wire n3017;
  wire n3019;
  wire [31:0] n3020;
  wire n3022;
  wire [31:0] n3025;
  wire n3027;
  wire [31:0] n3028;
  wire n3030;
  wire [31:0] n3031;
  wire n3033;
  wire [31:0] n3034;
  wire [31:0] n3036;
  wire [2:0] n3037;
  wire [4:0] n3039;
  wire [2:0] n3040;
  wire n3041;
  wire n3043;
  wire [2:0] n3044;
  wire [4:0] n3045;
  wire n3047;
  wire [2:0] n3048;
  wire [4:0] n3049;
  wire n3050;
  wire n3051;
  wire [2:0] n3052;
  wire n3054;
  wire [31:0] n3055;
  wire n3057;
  wire [31:0] n3058;
  wire n3060;
  wire [31:0] n3061;
  wire n3063;
  wire n3065;
  wire n3067;
  wire [31:0] n3068;
  wire n3070;
  wire [4:0] n3072;
  wire n3074;
  wire [4:0] n3075;
  wire n3076;
  wire n3077;
  wire [4:0] n3078;
  wire n3080;
  wire n3081;
  wire [4:0] n3082;
  wire n3084;
  wire n3085;
  wire n3086;
  wire n3088;
  wire [31:0] n3089;
  wire n3091;
  wire [31:0] n3092;
  wire n3094;
  wire [31:0] n3095;
  wire n3097;
  wire [31:0] n3098;
  wire n3100;
  wire [7:0] n3102;
  wire [4:0] n3104;
  wire n3106;
  wire [2:0] n3108;
  wire [7:0] n3109;
  wire [4:0] n3110;
  wire n3112;
  wire n3113;
  wire [2:0] n3114;
  wire [7:0] n3115;
  wire [4:0] n3116;
  wire n3117;
  wire n3118;
  wire [2:0] n3119;
  wire [7:0] n3120;
  wire [4:0] n3121;
  wire n3123;
  wire n3125;
  wire [2:0] n3126;
  wire [7:0] n3127;
  wire n3129;
  wire [31:0] n3130;
  wire n3132;
  wire [31:0] n3135;
  wire n3137;
  wire [31:0] n3138;
  wire n3140;
  wire [31:0] n3141;
  wire n3143;
  wire [31:0] n3144;
  wire [31:0] n3146;
  wire [2:0] n3147;
  wire [4:0] n3149;
  wire [2:0] n3150;
  wire n3151;
  wire n3153;
  wire [2:0] n3154;
  wire [4:0] n3155;
  wire n3157;
  wire [2:0] n3158;
  wire [4:0] n3159;
  wire n3160;
  wire n3161;
  wire [2:0] n3162;
  wire n3164;
  wire [31:0] n3165;
  wire n3167;
  wire [31:0] n3168;
  wire n3170;
  wire [31:0] n3171;
  wire n3173;
  wire n3175;
  wire n3177;
  wire [31:0] n3178;
  wire n3180;
  wire [4:0] n3182;
  wire n3184;
  wire [2:0] n3186;
  wire [4:0] n3187;
  wire n3188;
  wire [2:0] n3189;
  wire n3190;
  wire [4:0] n3191;
  wire n3193;
  wire [2:0] n3194;
  wire n3195;
  wire [4:0] n3196;
  wire n3198;
  wire n3199;
  wire [2:0] n3200;
  wire n3201;
  wire n3203;
  wire [31:0] n3204;
  wire n3206;
  wire [31:0] n3207;
  wire n3209;
  wire [31:0] n3210;
  wire n3212;
  wire n3213;
  wire [7:0] n3220;
  wire [31:0] n3221;
  wire n3223;
  wire [31:0] n3224;
  wire n3226;
  wire [31:0] n3227;
  wire [31:0] n3229;
  wire [2:0] n3230;
  wire [4:0] n3232;
  wire [2:0] n3233;
  wire n3234;
  wire n3236;
  wire [2:0] n3237;
  wire [4:0] n3238;
  wire n3239;
  wire [2:0] n3240;
  wire [7:0] n3241;
  wire [4:0] n3242;
  wire n3244;
  wire [2:0] n3245;
  wire [7:0] n3246;
  wire [4:0] n3247;
  wire n3249;
  wire n3250;
  wire [2:0] n3251;
  wire [7:0] n3252;
  wire n3254;
  wire [31:0] n3255;
  wire n3257;
  wire [31:0] n3258;
  wire n3260;
  wire [31:0] n3261;
  wire n3263;
  wire [7:0] n3264;
  wire [4:0] n3266;
  wire n3268;
  wire [7:0] n3269;
  wire [4:0] n3270;
  wire n3272;
  wire [7:0] n3273;
  wire [4:0] n3274;
  wire n3276;
  wire n3277;
  wire n3279;
  wire [31:0] n3280;
  wire n3282;
  wire [31:0] n3283;
  wire n3285;
  wire [31:0] n3286;
  wire n3288;
  wire [31:0] n3289;
  wire n3291;
  wire n3293;
  wire [4:0] n3295;
  wire n3297;
  wire n3298;
  wire [4:0] n3299;
  wire n3300;
  wire n3301;
  wire [4:0] n3302;
  wire n3303;
  wire n3305;
  wire n3306;
  wire [4:0] n3307;
  wire n3309;
  wire n3310;
  wire n3312;
  wire [18:0] n3313;
  reg [7:0] n3314;
  reg n3315;
  reg [4:0] n3321;
  reg n3327;
  reg n3331;
  reg [1:0] n3333;
  reg [2:0] n3334;
  reg [7:0] n3335;
  reg [7:0] n3336;
  reg n3337;
  reg n3338;
  reg n3339;
  reg n3340;
  reg n3342;
  reg n3343;
  reg [3:0] n3345;
  reg [3:0] n3346;
  reg n3347;
  reg n3348;
  reg n3349;
  reg n3350;
  reg n3351;
  reg n3352;
  reg [7:0] n3353;
  reg [7:0] n3354;
  wire [7:0] n3355;
  wire n3356;
  wire [4:0] n3357;
  wire n3358;
  wire n3359;
  wire [7:0] n3361;
  wire [1:0] n3362;
  wire [2:0] n3363;
  wire [7:0] n3364;
  wire [7:0] n3365;
  wire n3366;
  wire n3367;
  wire n3368;
  wire n3369;
  wire n3370;
  wire n3371;
  wire [3:0] n3372;
  wire [3:0] n3373;
  wire n3374;
  wire n3375;
  wire n3376;
  wire n3377;
  wire n3378;
  wire n3379;
  wire [7:0] n3380;
  wire [7:0] n3381;
  reg [7:0] n3459;
  reg n3460;
  reg [4:0] n3461;
  reg n3462;
  reg n3463;
  reg [7:0] n3464;
  reg [1:0] n3465;
  reg [2:0] n3466;
  reg [7:0] n3467;
  reg [7:0] n3468;
  reg n3469;
  reg n3470;
  reg n3471;
  reg n3472;
  reg n3473;
  wire n3474;
  wire n3475;
  reg n3476;
  reg [3:0] n3477;
  reg [3:0] n3478;
  reg n3479;
  wire n3480;
  wire n3481;
  reg n3482;
  reg n3483;
  reg n3484;
  reg n3485;
  reg n3486;
  reg [7:0] n3487;
  reg [7:0] n3488;
  wire n3489;
  wire n3490;
  wire n3491;
  wire n3492;
  wire n3493;
  wire n3494;
  wire n3495;
  wire n3496;
  wire n3497;
  wire n3498;
  wire n3499;
  wire n3500;
  wire n3501;
  wire n3502;
  wire n3503;
  wire n3504;
  wire n3505;
  wire n3506;
  wire n3507;
  wire n3508;
  wire n3509;
  wire n3510;
  wire n3511;
  wire n3512;
  wire n3513;
  wire n3514;
  wire n3515;
  wire n3516;
  wire n3517;
  wire n3518;
  wire n3519;
  wire n3520;
  wire n3521;
  wire n3522;
  wire n3523;
  wire n3524;
  wire n3525;
  wire n3526;
  wire [7:0] n3527;
  wire n3528;
  wire n3529;
  wire n3530;
  wire n3531;
  wire n3532;
  wire n3533;
  wire n3534;
  wire n3535;
  wire n3536;
  wire n3537;
  wire n3538;
  wire n3539;
  wire n3540;
  wire n3541;
  wire n3542;
  wire n3543;
  wire n3544;
  wire n3545;
  wire n3546;
  wire n3547;
  wire n3548;
  wire n3549;
  wire n3550;
  wire n3551;
  wire n3552;
  wire n3553;
  wire n3554;
  wire n3555;
  wire n3556;
  wire n3557;
  wire n3558;
  wire n3559;
  wire n3560;
  wire n3561;
  wire [7:0] n3562;
  assign data_rd = n3459; //(module output)
  assign busy = n3460; //(module output)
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
  assign state = n3461; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:82:12 */
  assign sda_int = n3462; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:83:12 */
  assign scl_int = n3463; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:86:12 */
  assign clk_cnt = n3464; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:87:12 */
  assign phase = n3465; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:88:12 */
  always @*
    bit_cnt = n3466; // (isignal)
  initial
    bit_cnt = 3'b000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:90:12 */
  assign tx_shift = n3467; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:91:12 */
  always @*
    rx_shift = n3468; // (isignal)
  initial
    rx_shift = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:92:12 */
  always @*
    is_read = n3469; // (isignal)
  initial
    is_read = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:98:12 */
  always @*
    ena_latched = n3470; // (isignal)
  initial
    ena_latched = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:99:12 */
  always @*
    scl_drv = n3471; // (isignal)
  initial
    scl_drv = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:99:21 */
  always @*
    sda_drv = n3472; // (isignal)
  initial
    sda_drv = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:99:30 */
  always @*
    st_done = n3473; // (isignal)
  initial
    st_done = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:100:12 */
  always @*
    is_probe = n3476; // (isignal)
  initial
    is_probe = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:104:12 */
  always @*
    rec_cnt = n3477; // (isignal)
  initial
    rec_cnt = 4'b0000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:105:12 */
  always @*
    rec_tries = n3478; // (isignal)
  initial
    rec_tries = 4'b0000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:106:12 */
  always @*
    recovered_i = n3479; // (isignal)
  initial
    recovered_i = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:107:12 */
  always @*
    anack = n3482; // (isignal)
  initial
    anack = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:110:12 */
  always @*
    nack_flag = n3483; // (isignal)
  initial
    nack_flag = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:112:12 */
  always @*
    stuck_flag = n3484; // (isignal)
  initial
    stuck_flag = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:113:12 */
  always @*
    scl_low = n3485; // (isignal)
  initial
    scl_low = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:114:12 */
  always @*
    sda_low = n3486; // (isignal)
  initial
    sda_low = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:121:12 */
  always @*
    scl_low_cnt = n3487; // (isignal)
  initial
    scl_low_cnt = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:122:12 */
  always @*
    sda_low_cnt = n3488; // (isignal)
  initial
    sda_low_cnt = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:141:18 */
  assign n2673 = ~rst_n;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:170:13 */
  assign n2676 = ena ? 1'b1 : ena_latched;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:24 */
  assign n2677 = {24'b0, clk_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:24 */
  assign n2679 = $signed(n2677) < $signed(32'b00000000000000000000000011111010);
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:175:36 */
  assign n2680 = {24'b0, clk_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:175:36 */
  assign n2682 = n2680 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:175:28 */
  assign n2683 = n2682[7:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:179:26 */
  assign n2684 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:179:26 */
  assign n2686 = n2684 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:182:36 */
  assign n2687 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:182:36 */
  assign n2689 = n2687 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:182:30 */
  assign n2690 = n2689[1:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:179:17 */
  assign n2692 = n2686 ? 2'b00 : n2690;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:188:21 */
  assign n2694 = state == 5'b00000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:196:34 */
  assign n2695 = ~scl_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:196:25 */
  assign n2697 = n2695 ? 1'b1 : scl_drv;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:193:21 */
  assign n2699 = state == 5'b00001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:204:34 */
  assign n2700 = ~sda_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:204:25 */
  assign n2702 = n2700 ? 1'b1 : sda_drv;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:203:21 */
  assign n2704 = state == 5'b00010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:210:21 */
  assign n2706 = state == 5'b00011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:227:42 */
  assign n2707 = scl_int & sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:232:38 */
  assign n2708 = ~sda_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:233:48 */
  assign n2709 = {24'b0, sda_low_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:233:48 */
  assign n2711 = n2709 == 32'b00000000000000000000000011001000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:236:64 */
  assign n2712 = {24'b0, sda_low_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:236:64 */
  assign n2714 = n2712 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:236:52 */
  assign n2715 = n2714[7:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:233:33 */
  assign n2717 = n2711 ? 1'b1 : sda_low;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:233:33 */
  assign n2718 = n2711 ? sda_low_cnt : n2715;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:232:29 */
  assign n2720 = n2708 ? n2717 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:232:29 */
  assign n2722 = n2708 ? n2718 : 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:243:38 */
  assign n2723 = ~scl_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:244:48 */
  assign n2724 = {24'b0, scl_low_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:244:48 */
  assign n2726 = n2724 == 32'b00000000000000000000000011001000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:247:64 */
  assign n2727 = {24'b0, scl_low_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:247:64 */
  assign n2729 = n2727 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:247:52 */
  assign n2730 = n2729[7:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:244:33 */
  assign n2732 = n2726 ? 1'b1 : scl_low;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:244:33 */
  assign n2733 = n2726 ? scl_low_cnt : n2730;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:243:29 */
  assign n2735 = n2723 ? n2732 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:243:29 */
  assign n2737 = n2723 ? n2733 : 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:254:51 */
  assign n2738 = scl_low | sda_low;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:227:25 */
  assign n2739 = n2707 ? n2738 : stuck_flag;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:227:25 */
  assign n2740 = n2707 ? n2735 : scl_low;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:227:25 */
  assign n2741 = n2707 ? n2720 : sda_low;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:227:25 */
  assign n2742 = n2707 ? n2737 : scl_low_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:227:25 */
  assign n2743 = n2707 ? n2722 : sda_low_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:35 */
  assign n2744 = ~sda_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:50 */
  assign n2745 = ~scl_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:41 */
  assign n2746 = n2744 | n2745;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:71 */
  assign n2747 = {28'b0, rec_tries};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:71 */
  assign n2749 = $signed(n2747) < $signed(32'b00000000000000000000000000001111);
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:57 */
  assign n2750 = n2749 & n2746;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:267:54 */
  assign n2751 = {28'b0, rec_tries};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:267:54 */
  assign n2753 = n2751 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:267:44 */
  assign n2754 = n2753[3:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:271:25 */
  assign n2756 = n2759 ? 8'b11111111 : n3459;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:288:47 */
  assign n2758 = {addr, 1'b0};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:271:25 */
  assign n2759 = rd_mode & ena_latched;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:271:25 */
  assign n2762 = ena_latched ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:271:25 */
  assign n2764 = ena_latched ? 5'b00110 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:271:25 */
  assign n2765 = ena_latched ? n2758 : tx_shift;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:271:25 */
  assign n2766 = ena_latched ? rd_mode : is_read;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:271:25 */
  assign n2768 = ena_latched ? 1'b0 : n2676;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:271:25 */
  assign n2769 = ena_latched ? probe_mode : is_probe;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:271:25 */
  assign n2771 = ena_latched ? 1'b0 : anack;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:271:25 */
  assign n2773 = ena_latched ? 1'b0 : nack_flag;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n2774 = n2750 ? n3459 : n2756;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n2775 = n2750 ? n3460 : n2762;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n2777 = n2750 ? 5'b00100 : n2764;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n2778 = n2750 ? tx_shift : n2765;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n2779 = n2750 ? is_read : n2766;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n2780 = n2750 ? n2676 : n2768;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n2781 = n2750 ? is_probe : n2769;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n2783 = n2750 ? 4'b0000 : rec_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n2784 = n2750 ? n2754 : rec_tries;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n2786 = n2750 ? 1'b1 : recovered_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n2787 = n2750 ? anack : n2771;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n2788 = n2750 ? nack_flag : n2773;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:220:21 */
  assign n2790 = state == 5'b00101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:296:34 */
  assign n2791 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:296:34 */
  assign n2793 = n2791 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:298:37 */
  assign n2794 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:298:37 */
  assign n2796 = n2794 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:300:40 */
  assign n2797 = {28'b0, rec_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:300:40 */
  assign n2799 = n2797 == 32'b00000000000000000000000000001001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:303:52 */
  assign n2800 = {28'b0, rec_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:303:52 */
  assign n2802 = n2800 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:303:44 */
  assign n2803 = n2802[3:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:298:25 */
  assign n2805 = n2807 ? 5'b10010 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:300:29 */
  assign n2806 = n2799 ? rec_cnt : n2803;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:298:25 */
  assign n2807 = n2799 & n2796;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:298:25 */
  assign n2809 = n2796 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:298:25 */
  assign n2810 = n2796 ? n2806 : rec_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:296:25 */
  assign n2811 = n2793 ? state : n2805;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:296:25 */
  assign n2813 = n2793 ? 1'b1 : n2809;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:296:25 */
  assign n2814 = n2793 ? rec_cnt : n2810;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:294:21 */
  assign n2816 = state == 5'b00100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:316:34 */
  assign n2817 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:316:34 */
  assign n2819 = n2817 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:319:37 */
  assign n2820 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:319:37 */
  assign n2822 = n2820 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:321:37 */
  assign n2823 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:321:37 */
  assign n2825 = n2823 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:323:37 */
  assign n2826 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:323:37 */
  assign n2828 = n2826 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:323:25 */
  assign n2830 = n2828 ? 5'b00111 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:323:25 */
  assign n2832 = n2828 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:323:25 */
  assign n2834 = n2828 ? 3'b111 : bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:321:25 */
  assign n2835 = n2825 ? state : n2830;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:321:25 */
  assign n2836 = n2825 ? scl_int : n2832;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:321:25 */
  assign n2837 = n2825 ? bit_cnt : n2834;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:319:25 */
  assign n2838 = n2822 ? state : n2835;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:319:25 */
  assign n2840 = n2822 ? 1'b0 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:319:25 */
  assign n2841 = n2822 ? scl_int : n2836;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:319:25 */
  assign n2842 = n2822 ? bit_cnt : n2837;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:316:25 */
  assign n2843 = n2819 ? state : n2838;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:316:25 */
  assign n2845 = n2819 ? 1'b1 : n2840;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:316:25 */
  assign n2847 = n2819 ? 1'b1 : n2841;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:316:25 */
  assign n2848 = n2819 ? bit_cnt : n2842;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:307:21 */
  assign n2850 = state == 5'b00110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:330:34 */
  assign n2851 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:330:34 */
  assign n2853 = n2851 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:332:37 */
  assign n2856 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:332:37 */
  assign n2858 = n2856 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:334:37 */
  assign n2859 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:334:37 */
  assign n2861 = n2859 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:336:40 */
  assign n2862 = {29'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:336:40 */
  assign n2864 = n2862 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:339:52 */
  assign n2865 = {29'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:339:52 */
  assign n2867 = n2865 - 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:339:44 */
  assign n2868 = n2867[2:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:334:25 */
  assign n2870 = n2872 ? 5'b01000 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:336:29 */
  assign n2871 = n2864 ? bit_cnt : n2868;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:334:25 */
  assign n2872 = n2864 & n2861;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:334:25 */
  assign n2874 = n2861 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:334:25 */
  assign n2875 = n2861 ? n2871 : bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:332:25 */
  assign n2876 = n2858 ? state : n2870;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:332:25 */
  assign n2878 = n2858 ? 1'b1 : n2874;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:332:25 */
  assign n2879 = n2858 ? bit_cnt : n2875;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:330:25 */
  assign n2880 = n2853 ? state : n2876;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:330:25 */
  assign n2881 = n2853 ? n3489 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:330:25 */
  assign n2882 = n2853 ? scl_int : n2878;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:330:25 */
  assign n2883 = n2853 ? bit_cnt : n2879;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:329:21 */
  assign n2885 = state == 5'b00111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:344:34 */
  assign n2886 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:344:34 */
  assign n2888 = n2886 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:346:37 */
  assign n2889 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:346:37 */
  assign n2891 = n2889 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:348:37 */
  assign n2892 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:348:37 */
  assign n2894 = n2892 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:349:38 */
  assign n2896 = sda_i != 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:348:25 */
  assign n2898 = n2919 ? 1'b1 : anack;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:348:25 */
  assign n2900 = n2920 ? 1'b1 : nack_flag;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:353:37 */
  assign n2901 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:353:37 */
  assign n2903 = n2901 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:355:29 */
  assign n2906 = is_probe ? 5'b10010 : 5'b01001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:355:29 */
  assign n2908 = is_probe ? bit_cnt : 3'b111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:355:29 */
  assign n2909 = is_probe ? tx_shift : reg_addr;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:353:25 */
  assign n2910 = n2903 ? n2906 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:353:25 */
  assign n2912 = n2903 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:353:25 */
  assign n2913 = n2903 ? n2908 : bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:353:25 */
  assign n2914 = n2903 ? n2909 : tx_shift;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:348:25 */
  assign n2915 = n2894 ? state : n2910;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:348:25 */
  assign n2916 = n2894 ? scl_int : n2912;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:348:25 */
  assign n2917 = n2894 ? bit_cnt : n2913;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:348:25 */
  assign n2918 = n2894 ? tx_shift : n2914;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:348:25 */
  assign n2919 = n2896 & n2894;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:348:25 */
  assign n2920 = n2896 & n2894;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:346:25 */
  assign n2921 = n2891 ? state : n2915;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:346:25 */
  assign n2923 = n2891 ? 1'b1 : n2916;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:346:25 */
  assign n2924 = n2891 ? bit_cnt : n2917;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:346:25 */
  assign n2925 = n2891 ? tx_shift : n2918;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:346:25 */
  assign n2926 = n2891 ? anack : n2898;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:346:25 */
  assign n2927 = n2891 ? nack_flag : n2900;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:344:25 */
  assign n2928 = n2888 ? state : n2921;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:344:25 */
  assign n2930 = n2888 ? 1'b1 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:344:25 */
  assign n2931 = n2888 ? scl_int : n2923;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:344:25 */
  assign n2932 = n2888 ? bit_cnt : n2924;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:344:25 */
  assign n2933 = n2888 ? tx_shift : n2925;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:344:25 */
  assign n2934 = n2888 ? anack : n2926;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:344:25 */
  assign n2935 = n2888 ? nack_flag : n2927;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:343:21 */
  assign n2937 = state == 5'b01000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:365:34 */
  assign n2938 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:365:34 */
  assign n2940 = n2938 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:367:37 */
  assign n2943 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:367:37 */
  assign n2945 = n2943 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:369:37 */
  assign n2946 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:369:37 */
  assign n2948 = n2946 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:371:40 */
  assign n2949 = {29'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:371:40 */
  assign n2951 = n2949 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:374:52 */
  assign n2952 = {29'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:374:52 */
  assign n2954 = n2952 - 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:374:44 */
  assign n2955 = n2954[2:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:369:25 */
  assign n2957 = n2959 ? 5'b01010 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:371:29 */
  assign n2958 = n2951 ? bit_cnt : n2955;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:369:25 */
  assign n2959 = n2951 & n2948;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:369:25 */
  assign n2961 = n2948 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:369:25 */
  assign n2962 = n2948 ? n2958 : bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:367:25 */
  assign n2963 = n2945 ? state : n2957;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:367:25 */
  assign n2965 = n2945 ? 1'b1 : n2961;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:367:25 */
  assign n2966 = n2945 ? bit_cnt : n2962;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:365:25 */
  assign n2967 = n2940 ? state : n2963;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:365:25 */
  assign n2968 = n2940 ? n3490 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:365:25 */
  assign n2969 = n2940 ? scl_int : n2965;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:365:25 */
  assign n2970 = n2940 ? bit_cnt : n2966;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:364:21 */
  assign n2972 = state == 5'b01001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:379:34 */
  assign n2973 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:379:34 */
  assign n2975 = n2973 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:381:37 */
  assign n2976 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:381:37 */
  assign n2978 = n2976 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:383:37 */
  assign n2979 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:383:37 */
  assign n2981 = n2979 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:384:38 */
  assign n2983 = sda_i != 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:383:25 */
  assign n2985 = n3004 ? 1'b1 : nack_flag;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:387:37 */
  assign n2986 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:387:37 */
  assign n2988 = n2986 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:389:29 */
  assign n2991 = is_read ? 5'b01101 : 5'b01011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:389:29 */
  assign n2993 = is_read ? bit_cnt : 3'b111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:389:29 */
  assign n2994 = is_read ? tx_shift : data_wr;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:387:25 */
  assign n2995 = n2988 ? n2991 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:387:25 */
  assign n2997 = n2988 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:387:25 */
  assign n2998 = n2988 ? n2993 : bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:387:25 */
  assign n2999 = n2988 ? n2994 : tx_shift;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:383:25 */
  assign n3000 = n2981 ? state : n2995;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:383:25 */
  assign n3001 = n2981 ? scl_int : n2997;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:383:25 */
  assign n3002 = n2981 ? bit_cnt : n2998;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:383:25 */
  assign n3003 = n2981 ? tx_shift : n2999;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:383:25 */
  assign n3004 = n2983 & n2981;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:381:25 */
  assign n3005 = n2978 ? state : n3000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:381:25 */
  assign n3007 = n2978 ? 1'b1 : n3001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:381:25 */
  assign n3008 = n2978 ? bit_cnt : n3002;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:381:25 */
  assign n3009 = n2978 ? tx_shift : n3003;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:381:25 */
  assign n3010 = n2978 ? nack_flag : n2985;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:379:25 */
  assign n3011 = n2975 ? state : n3005;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:379:25 */
  assign n3013 = n2975 ? 1'b1 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:379:25 */
  assign n3014 = n2975 ? scl_int : n3007;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:379:25 */
  assign n3015 = n2975 ? bit_cnt : n3008;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:379:25 */
  assign n3016 = n2975 ? tx_shift : n3009;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:379:25 */
  assign n3017 = n2975 ? nack_flag : n3010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:378:21 */
  assign n3019 = state == 5'b01010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:400:34 */
  assign n3020 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:400:34 */
  assign n3022 = n3020 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:402:37 */
  assign n3025 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:402:37 */
  assign n3027 = n3025 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:404:37 */
  assign n3028 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:404:37 */
  assign n3030 = n3028 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:406:40 */
  assign n3031 = {29'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:406:40 */
  assign n3033 = n3031 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:409:52 */
  assign n3034 = {29'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:409:52 */
  assign n3036 = n3034 - 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:409:44 */
  assign n3037 = n3036[2:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:404:25 */
  assign n3039 = n3041 ? 5'b01100 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:406:29 */
  assign n3040 = n3033 ? bit_cnt : n3037;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:404:25 */
  assign n3041 = n3033 & n3030;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:404:25 */
  assign n3043 = n3030 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:404:25 */
  assign n3044 = n3030 ? n3040 : bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:402:25 */
  assign n3045 = n3027 ? state : n3039;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:402:25 */
  assign n3047 = n3027 ? 1'b1 : n3043;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:402:25 */
  assign n3048 = n3027 ? bit_cnt : n3044;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:400:25 */
  assign n3049 = n3022 ? state : n3045;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:400:25 */
  assign n3050 = n3022 ? n3491 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:400:25 */
  assign n3051 = n3022 ? scl_int : n3047;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:400:25 */
  assign n3052 = n3022 ? bit_cnt : n3048;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:399:21 */
  assign n3054 = state == 5'b01011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:414:34 */
  assign n3055 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:414:34 */
  assign n3057 = n3055 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:416:37 */
  assign n3058 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:416:37 */
  assign n3060 = n3058 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:418:37 */
  assign n3061 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:418:37 */
  assign n3063 = n3061 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:419:38 */
  assign n3065 = sda_i != 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:418:25 */
  assign n3067 = n3077 ? 1'b1 : nack_flag;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:422:37 */
  assign n3068 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:422:37 */
  assign n3070 = n3068 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:422:25 */
  assign n3072 = n3070 ? 5'b10010 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:422:25 */
  assign n3074 = n3070 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:418:25 */
  assign n3075 = n3063 ? state : n3072;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:418:25 */
  assign n3076 = n3063 ? scl_int : n3074;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:418:25 */
  assign n3077 = n3065 & n3063;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:416:25 */
  assign n3078 = n3060 ? state : n3075;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:416:25 */
  assign n3080 = n3060 ? 1'b1 : n3076;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:416:25 */
  assign n3081 = n3060 ? nack_flag : n3067;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:414:25 */
  assign n3082 = n3057 ? state : n3078;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:414:25 */
  assign n3084 = n3057 ? 1'b1 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:414:25 */
  assign n3085 = n3057 ? scl_int : n3080;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:414:25 */
  assign n3086 = n3057 ? nack_flag : n3081;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:413:21 */
  assign n3088 = state == 5'b01100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:432:34 */
  assign n3089 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:432:34 */
  assign n3091 = n3089 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:435:37 */
  assign n3092 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:435:37 */
  assign n3094 = n3092 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:437:37 */
  assign n3095 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:437:37 */
  assign n3097 = n3095 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:439:37 */
  assign n3098 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:439:37 */
  assign n3100 = n3098 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:441:46 */
  assign n3102 = {addr, 1'b1};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:439:25 */
  assign n3104 = n3100 ? 5'b01110 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:439:25 */
  assign n3106 = n3100 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:439:25 */
  assign n3108 = n3100 ? 3'b111 : bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:439:25 */
  assign n3109 = n3100 ? n3102 : tx_shift;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:437:25 */
  assign n3110 = n3097 ? state : n3104;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:437:25 */
  assign n3112 = n3097 ? 1'b0 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:437:25 */
  assign n3113 = n3097 ? scl_int : n3106;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:437:25 */
  assign n3114 = n3097 ? bit_cnt : n3108;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:437:25 */
  assign n3115 = n3097 ? tx_shift : n3109;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:435:25 */
  assign n3116 = n3094 ? state : n3110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:435:25 */
  assign n3117 = n3094 ? sda_int : n3112;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:435:25 */
  assign n3118 = n3094 ? scl_int : n3113;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:435:25 */
  assign n3119 = n3094 ? bit_cnt : n3114;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:435:25 */
  assign n3120 = n3094 ? tx_shift : n3115;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:432:25 */
  assign n3121 = n3091 ? state : n3116;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:432:25 */
  assign n3123 = n3091 ? 1'b1 : n3117;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:432:25 */
  assign n3125 = n3091 ? 1'b1 : n3118;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:432:25 */
  assign n3126 = n3091 ? bit_cnt : n3119;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:432:25 */
  assign n3127 = n3091 ? tx_shift : n3120;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:428:21 */
  assign n3129 = state == 5'b01101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:447:34 */
  assign n3130 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:447:34 */
  assign n3132 = n3130 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:449:37 */
  assign n3135 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:449:37 */
  assign n3137 = n3135 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:451:37 */
  assign n3138 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:451:37 */
  assign n3140 = n3138 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:453:40 */
  assign n3141 = {29'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:453:40 */
  assign n3143 = n3141 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:456:52 */
  assign n3144 = {29'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:456:52 */
  assign n3146 = n3144 - 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:456:44 */
  assign n3147 = n3146[2:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:451:25 */
  assign n3149 = n3151 ? 5'b01111 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:453:29 */
  assign n3150 = n3143 ? bit_cnt : n3147;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:451:25 */
  assign n3151 = n3143 & n3140;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:451:25 */
  assign n3153 = n3140 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:451:25 */
  assign n3154 = n3140 ? n3150 : bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:449:25 */
  assign n3155 = n3137 ? state : n3149;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:449:25 */
  assign n3157 = n3137 ? 1'b1 : n3153;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:449:25 */
  assign n3158 = n3137 ? bit_cnt : n3154;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:447:25 */
  assign n3159 = n3132 ? state : n3155;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:447:25 */
  assign n3160 = n3132 ? n3492 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:447:25 */
  assign n3161 = n3132 ? scl_int : n3157;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:447:25 */
  assign n3162 = n3132 ? bit_cnt : n3158;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:446:21 */
  assign n3164 = state == 5'b01110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:461:34 */
  assign n3165 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:461:34 */
  assign n3167 = n3165 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:463:37 */
  assign n3168 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:463:37 */
  assign n3170 = n3168 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:465:37 */
  assign n3171 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:465:37 */
  assign n3173 = n3171 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:466:38 */
  assign n3175 = sda_i != 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:465:25 */
  assign n3177 = n3190 ? 1'b1 : nack_flag;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:469:37 */
  assign n3178 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:469:37 */
  assign n3180 = n3178 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:469:25 */
  assign n3182 = n3180 ? 5'b10000 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:469:25 */
  assign n3184 = n3180 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:469:25 */
  assign n3186 = n3180 ? 3'b111 : bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:465:25 */
  assign n3187 = n3173 ? state : n3182;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:465:25 */
  assign n3188 = n3173 ? scl_int : n3184;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:465:25 */
  assign n3189 = n3173 ? bit_cnt : n3186;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:465:25 */
  assign n3190 = n3175 & n3173;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:463:25 */
  assign n3191 = n3170 ? state : n3187;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:463:25 */
  assign n3193 = n3170 ? 1'b1 : n3188;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:463:25 */
  assign n3194 = n3170 ? bit_cnt : n3189;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:463:25 */
  assign n3195 = n3170 ? nack_flag : n3177;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:461:25 */
  assign n3196 = n3167 ? state : n3191;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:461:25 */
  assign n3198 = n3167 ? 1'b1 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:461:25 */
  assign n3199 = n3167 ? scl_int : n3193;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:461:25 */
  assign n3200 = n3167 ? bit_cnt : n3194;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:461:25 */
  assign n3201 = n3167 ? nack_flag : n3195;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:460:21 */
  assign n3203 = state == 5'b01111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:477:34 */
  assign n3204 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:477:34 */
  assign n3206 = n3204 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:479:37 */
  assign n3207 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:479:37 */
  assign n3209 = n3207 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:481:37 */
  assign n3210 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:481:37 */
  assign n3212 = n3210 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:482:38 */
  assign n3213 = ~sda_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:482:29 */
  assign n3220 = n3213 ? n3527 : n3562;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:487:37 */
  assign n3221 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:487:37 */
  assign n3223 = n3221 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:489:40 */
  assign n3224 = {29'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:489:40 */
  assign n3226 = n3224 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:492:52 */
  assign n3227 = {29'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:492:52 */
  assign n3229 = n3227 - 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:492:44 */
  assign n3230 = n3229[2:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:487:25 */
  assign n3232 = n3234 ? 5'b10001 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:489:29 */
  assign n3233 = n3226 ? bit_cnt : n3230;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:487:25 */
  assign n3234 = n3226 & n3223;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:487:25 */
  assign n3236 = n3223 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:487:25 */
  assign n3237 = n3223 ? n3233 : bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:481:25 */
  assign n3238 = n3212 ? state : n3232;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:481:25 */
  assign n3239 = n3212 ? scl_int : n3236;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:481:25 */
  assign n3240 = n3212 ? bit_cnt : n3237;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:481:25 */
  assign n3241 = n3212 ? n3220 : rx_shift;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:479:25 */
  assign n3242 = n3209 ? state : n3238;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:479:25 */
  assign n3244 = n3209 ? 1'b1 : n3239;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:479:25 */
  assign n3245 = n3209 ? bit_cnt : n3240;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:479:25 */
  assign n3246 = n3209 ? rx_shift : n3241;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:477:25 */
  assign n3247 = n3206 ? state : n3242;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:477:25 */
  assign n3249 = n3206 ? 1'b1 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:477:25 */
  assign n3250 = n3206 ? scl_int : n3244;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:477:25 */
  assign n3251 = n3206 ? bit_cnt : n3245;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:477:25 */
  assign n3252 = n3206 ? rx_shift : n3246;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:475:21 */
  assign n3254 = state == 5'b10000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:498:34 */
  assign n3255 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:498:34 */
  assign n3257 = n3255 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:500:37 */
  assign n3258 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:500:37 */
  assign n3260 = n3258 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:502:37 */
  assign n3261 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:502:37 */
  assign n3263 = n3261 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:502:25 */
  assign n3264 = n3263 ? rx_shift : n3459;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:502:25 */
  assign n3266 = n3263 ? 5'b10010 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:502:25 */
  assign n3268 = n3263 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:500:25 */
  assign n3269 = n3260 ? n3459 : n3264;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:500:25 */
  assign n3270 = n3260 ? state : n3266;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:500:25 */
  assign n3272 = n3260 ? 1'b1 : n3268;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:498:25 */
  assign n3273 = n3257 ? n3459 : n3269;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:498:25 */
  assign n3274 = n3257 ? state : n3270;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:498:25 */
  assign n3276 = n3257 ? 1'b1 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:498:25 */
  assign n3277 = n3257 ? scl_int : n3272;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:496:21 */
  assign n3279 = state == 5'b10001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:512:34 */
  assign n3280 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:512:34 */
  assign n3282 = n3280 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:514:37 */
  assign n3283 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:514:37 */
  assign n3285 = n3283 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:516:37 */
  assign n3286 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:516:37 */
  assign n3288 = n3286 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:518:37 */
  assign n3289 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:518:37 */
  assign n3291 = n3289 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:518:25 */
  assign n3293 = n3291 ? 1'b0 : n3460;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:518:25 */
  assign n3295 = n3291 ? 5'b00101 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:518:25 */
  assign n3297 = n3291 ? 1'b1 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:516:25 */
  assign n3298 = n3288 ? n3460 : n3293;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:516:25 */
  assign n3299 = n3288 ? state : n3295;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:516:25 */
  assign n3300 = n3288 ? sda_int : n3297;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:514:25 */
  assign n3301 = n3285 ? n3460 : n3298;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:514:25 */
  assign n3302 = n3285 ? state : n3299;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:514:25 */
  assign n3303 = n3285 ? sda_int : n3300;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:514:25 */
  assign n3305 = n3285 ? 1'b1 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:512:25 */
  assign n3306 = n3282 ? n3460 : n3301;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:512:25 */
  assign n3307 = n3282 ? state : n3302;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:512:25 */
  assign n3309 = n3282 ? 1'b0 : n3303;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:512:25 */
  assign n3310 = n3282 ? scl_int : n3305;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:508:21 */
  assign n3312 = state == 5'b10010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  assign n3313 = {n3312, n3279, n3254, n3203, n3164, n3129, n3088, n3054, n3019, n2972, n2937, n2885, n2850, n2816, n2790, n2706, n2704, n2699, n2694};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3313)
      19'b1000000000000000000: n3314 = n3459;
      19'b0100000000000000000: n3314 = n3273;
      19'b0010000000000000000: n3314 = n3459;
      19'b0001000000000000000: n3314 = n3459;
      19'b0000100000000000000: n3314 = n3459;
      19'b0000010000000000000: n3314 = n3459;
      19'b0000001000000000000: n3314 = n3459;
      19'b0000000100000000000: n3314 = n3459;
      19'b0000000010000000000: n3314 = n3459;
      19'b0000000001000000000: n3314 = n3459;
      19'b0000000000100000000: n3314 = n3459;
      19'b0000000000010000000: n3314 = n3459;
      19'b0000000000001000000: n3314 = n3459;
      19'b0000000000000100000: n3314 = n3459;
      19'b0000000000000010000: n3314 = n2774;
      19'b0000000000000001000: n3314 = n3459;
      19'b0000000000000000100: n3314 = n3459;
      19'b0000000000000000010: n3314 = n3459;
      19'b0000000000000000001: n3314 = n3459;
      default: n3314 = n3459;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3313)
      19'b1000000000000000000: n3315 = n3306;
      19'b0100000000000000000: n3315 = n3460;
      19'b0010000000000000000: n3315 = n3460;
      19'b0001000000000000000: n3315 = n3460;
      19'b0000100000000000000: n3315 = n3460;
      19'b0000010000000000000: n3315 = n3460;
      19'b0000001000000000000: n3315 = n3460;
      19'b0000000100000000000: n3315 = n3460;
      19'b0000000010000000000: n3315 = n3460;
      19'b0000000001000000000: n3315 = n3460;
      19'b0000000000100000000: n3315 = n3460;
      19'b0000000000010000000: n3315 = n3460;
      19'b0000000000001000000: n3315 = n3460;
      19'b0000000000000100000: n3315 = n3460;
      19'b0000000000000010000: n3315 = n2775;
      19'b0000000000000001000: n3315 = n3460;
      19'b0000000000000000100: n3315 = n3460;
      19'b0000000000000000010: n3315 = n3460;
      19'b0000000000000000001: n3315 = n3460;
      default: n3315 = n3460;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3313)
      19'b1000000000000000000: n3321 = n3307;
      19'b0100000000000000000: n3321 = n3274;
      19'b0010000000000000000: n3321 = n3247;
      19'b0001000000000000000: n3321 = n3196;
      19'b0000100000000000000: n3321 = n3159;
      19'b0000010000000000000: n3321 = n3121;
      19'b0000001000000000000: n3321 = n3082;
      19'b0000000100000000000: n3321 = n3049;
      19'b0000000010000000000: n3321 = n3011;
      19'b0000000001000000000: n3321 = n2967;
      19'b0000000000100000000: n3321 = n2928;
      19'b0000000000010000000: n3321 = n2880;
      19'b0000000000001000000: n3321 = n2843;
      19'b0000000000000100000: n3321 = n2811;
      19'b0000000000000010000: n3321 = n2777;
      19'b0000000000000001000: n3321 = 5'b00100;
      19'b0000000000000000100: n3321 = 5'b00011;
      19'b0000000000000000010: n3321 = 5'b00010;
      19'b0000000000000000001: n3321 = 5'b00001;
      default: n3321 = 5'b00101;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3313)
      19'b1000000000000000000: n3327 = n3309;
      19'b0100000000000000000: n3327 = n3276;
      19'b0010000000000000000: n3327 = n3249;
      19'b0001000000000000000: n3327 = n3198;
      19'b0000100000000000000: n3327 = n3160;
      19'b0000010000000000000: n3327 = n3123;
      19'b0000001000000000000: n3327 = n3084;
      19'b0000000100000000000: n3327 = n3050;
      19'b0000000010000000000: n3327 = n3013;
      19'b0000000001000000000: n3327 = n2968;
      19'b0000000000100000000: n3327 = n2930;
      19'b0000000000010000000: n3327 = n2881;
      19'b0000000000001000000: n3327 = n2845;
      19'b0000000000000100000: n3327 = 1'b1;
      19'b0000000000000010000: n3327 = 1'b1;
      19'b0000000000000001000: n3327 = sda_int;
      19'b0000000000000000100: n3327 = 1'b1;
      19'b0000000000000000010: n3327 = 1'b0;
      19'b0000000000000000001: n3327 = 1'b1;
      default: n3327 = sda_int;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3313)
      19'b1000000000000000000: n3331 = n3310;
      19'b0100000000000000000: n3331 = n3277;
      19'b0010000000000000000: n3331 = n3250;
      19'b0001000000000000000: n3331 = n3199;
      19'b0000100000000000000: n3331 = n3161;
      19'b0000010000000000000: n3331 = n3125;
      19'b0000001000000000000: n3331 = n3085;
      19'b0000000100000000000: n3331 = n3051;
      19'b0000000010000000000: n3331 = n3014;
      19'b0000000001000000000: n3331 = n2969;
      19'b0000000000100000000: n3331 = n2931;
      19'b0000000000010000000: n3331 = n2882;
      19'b0000000000001000000: n3331 = n2847;
      19'b0000000000000100000: n3331 = n2813;
      19'b0000000000000010000: n3331 = 1'b1;
      19'b0000000000000001000: n3331 = scl_int;
      19'b0000000000000000100: n3331 = scl_int;
      19'b0000000000000000010: n3331 = 1'b1;
      19'b0000000000000000001: n3331 = 1'b0;
      default: n3331 = scl_int;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3313)
      19'b1000000000000000000: n3333 = n2692;
      19'b0100000000000000000: n3333 = n2692;
      19'b0010000000000000000: n3333 = n2692;
      19'b0001000000000000000: n3333 = n2692;
      19'b0000100000000000000: n3333 = n2692;
      19'b0000010000000000000: n3333 = n2692;
      19'b0000001000000000000: n3333 = n2692;
      19'b0000000100000000000: n3333 = n2692;
      19'b0000000010000000000: n3333 = n2692;
      19'b0000000001000000000: n3333 = n2692;
      19'b0000000000100000000: n3333 = n2692;
      19'b0000000000010000000: n3333 = n2692;
      19'b0000000000001000000: n3333 = n2692;
      19'b0000000000000100000: n3333 = n2692;
      19'b0000000000000010000: n3333 = 2'b00;
      19'b0000000000000001000: n3333 = n2692;
      19'b0000000000000000100: n3333 = n2692;
      19'b0000000000000000010: n3333 = n2692;
      19'b0000000000000000001: n3333 = n2692;
      default: n3333 = n2692;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3313)
      19'b1000000000000000000: n3334 = bit_cnt;
      19'b0100000000000000000: n3334 = bit_cnt;
      19'b0010000000000000000: n3334 = n3251;
      19'b0001000000000000000: n3334 = n3200;
      19'b0000100000000000000: n3334 = n3162;
      19'b0000010000000000000: n3334 = n3126;
      19'b0000001000000000000: n3334 = bit_cnt;
      19'b0000000100000000000: n3334 = n3052;
      19'b0000000010000000000: n3334 = n3015;
      19'b0000000001000000000: n3334 = n2970;
      19'b0000000000100000000: n3334 = n2932;
      19'b0000000000010000000: n3334 = n2883;
      19'b0000000000001000000: n3334 = n2848;
      19'b0000000000000100000: n3334 = bit_cnt;
      19'b0000000000000010000: n3334 = bit_cnt;
      19'b0000000000000001000: n3334 = bit_cnt;
      19'b0000000000000000100: n3334 = bit_cnt;
      19'b0000000000000000010: n3334 = bit_cnt;
      19'b0000000000000000001: n3334 = bit_cnt;
      default: n3334 = bit_cnt;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3313)
      19'b1000000000000000000: n3335 = tx_shift;
      19'b0100000000000000000: n3335 = tx_shift;
      19'b0010000000000000000: n3335 = tx_shift;
      19'b0001000000000000000: n3335 = tx_shift;
      19'b0000100000000000000: n3335 = tx_shift;
      19'b0000010000000000000: n3335 = n3127;
      19'b0000001000000000000: n3335 = tx_shift;
      19'b0000000100000000000: n3335 = tx_shift;
      19'b0000000010000000000: n3335 = n3016;
      19'b0000000001000000000: n3335 = tx_shift;
      19'b0000000000100000000: n3335 = n2933;
      19'b0000000000010000000: n3335 = tx_shift;
      19'b0000000000001000000: n3335 = tx_shift;
      19'b0000000000000100000: n3335 = tx_shift;
      19'b0000000000000010000: n3335 = n2778;
      19'b0000000000000001000: n3335 = tx_shift;
      19'b0000000000000000100: n3335 = tx_shift;
      19'b0000000000000000010: n3335 = tx_shift;
      19'b0000000000000000001: n3335 = tx_shift;
      default: n3335 = tx_shift;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3313)
      19'b1000000000000000000: n3336 = rx_shift;
      19'b0100000000000000000: n3336 = rx_shift;
      19'b0010000000000000000: n3336 = n3252;
      19'b0001000000000000000: n3336 = rx_shift;
      19'b0000100000000000000: n3336 = rx_shift;
      19'b0000010000000000000: n3336 = rx_shift;
      19'b0000001000000000000: n3336 = rx_shift;
      19'b0000000100000000000: n3336 = rx_shift;
      19'b0000000010000000000: n3336 = rx_shift;
      19'b0000000001000000000: n3336 = rx_shift;
      19'b0000000000100000000: n3336 = rx_shift;
      19'b0000000000010000000: n3336 = rx_shift;
      19'b0000000000001000000: n3336 = rx_shift;
      19'b0000000000000100000: n3336 = rx_shift;
      19'b0000000000000010000: n3336 = rx_shift;
      19'b0000000000000001000: n3336 = rx_shift;
      19'b0000000000000000100: n3336 = rx_shift;
      19'b0000000000000000010: n3336 = rx_shift;
      19'b0000000000000000001: n3336 = rx_shift;
      default: n3336 = rx_shift;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3313)
      19'b1000000000000000000: n3337 = is_read;
      19'b0100000000000000000: n3337 = is_read;
      19'b0010000000000000000: n3337 = is_read;
      19'b0001000000000000000: n3337 = is_read;
      19'b0000100000000000000: n3337 = is_read;
      19'b0000010000000000000: n3337 = is_read;
      19'b0000001000000000000: n3337 = is_read;
      19'b0000000100000000000: n3337 = is_read;
      19'b0000000010000000000: n3337 = is_read;
      19'b0000000001000000000: n3337 = is_read;
      19'b0000000000100000000: n3337 = is_read;
      19'b0000000000010000000: n3337 = is_read;
      19'b0000000000001000000: n3337 = is_read;
      19'b0000000000000100000: n3337 = is_read;
      19'b0000000000000010000: n3337 = n2779;
      19'b0000000000000001000: n3337 = is_read;
      19'b0000000000000000100: n3337 = is_read;
      19'b0000000000000000010: n3337 = is_read;
      19'b0000000000000000001: n3337 = is_read;
      default: n3337 = is_read;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3313)
      19'b1000000000000000000: n3338 = n2676;
      19'b0100000000000000000: n3338 = n2676;
      19'b0010000000000000000: n3338 = n2676;
      19'b0001000000000000000: n3338 = n2676;
      19'b0000100000000000000: n3338 = n2676;
      19'b0000010000000000000: n3338 = n2676;
      19'b0000001000000000000: n3338 = n2676;
      19'b0000000100000000000: n3338 = n2676;
      19'b0000000010000000000: n3338 = n2676;
      19'b0000000001000000000: n3338 = n2676;
      19'b0000000000100000000: n3338 = n2676;
      19'b0000000000010000000: n3338 = n2676;
      19'b0000000000001000000: n3338 = n2676;
      19'b0000000000000100000: n3338 = n2676;
      19'b0000000000000010000: n3338 = n2780;
      19'b0000000000000001000: n3338 = n2676;
      19'b0000000000000000100: n3338 = n2676;
      19'b0000000000000000010: n3338 = n2676;
      19'b0000000000000000001: n3338 = n2676;
      default: n3338 = n2676;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3313)
      19'b1000000000000000000: n3339 = scl_drv;
      19'b0100000000000000000: n3339 = scl_drv;
      19'b0010000000000000000: n3339 = scl_drv;
      19'b0001000000000000000: n3339 = scl_drv;
      19'b0000100000000000000: n3339 = scl_drv;
      19'b0000010000000000000: n3339 = scl_drv;
      19'b0000001000000000000: n3339 = scl_drv;
      19'b0000000100000000000: n3339 = scl_drv;
      19'b0000000010000000000: n3339 = scl_drv;
      19'b0000000001000000000: n3339 = scl_drv;
      19'b0000000000100000000: n3339 = scl_drv;
      19'b0000000000010000000: n3339 = scl_drv;
      19'b0000000000001000000: n3339 = scl_drv;
      19'b0000000000000100000: n3339 = scl_drv;
      19'b0000000000000010000: n3339 = scl_drv;
      19'b0000000000000001000: n3339 = scl_drv;
      19'b0000000000000000100: n3339 = scl_drv;
      19'b0000000000000000010: n3339 = n2697;
      19'b0000000000000000001: n3339 = scl_drv;
      default: n3339 = scl_drv;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3313)
      19'b1000000000000000000: n3340 = sda_drv;
      19'b0100000000000000000: n3340 = sda_drv;
      19'b0010000000000000000: n3340 = sda_drv;
      19'b0001000000000000000: n3340 = sda_drv;
      19'b0000100000000000000: n3340 = sda_drv;
      19'b0000010000000000000: n3340 = sda_drv;
      19'b0000001000000000000: n3340 = sda_drv;
      19'b0000000100000000000: n3340 = sda_drv;
      19'b0000000010000000000: n3340 = sda_drv;
      19'b0000000001000000000: n3340 = sda_drv;
      19'b0000000000100000000: n3340 = sda_drv;
      19'b0000000000010000000: n3340 = sda_drv;
      19'b0000000000001000000: n3340 = sda_drv;
      19'b0000000000000100000: n3340 = sda_drv;
      19'b0000000000000010000: n3340 = sda_drv;
      19'b0000000000000001000: n3340 = sda_drv;
      19'b0000000000000000100: n3340 = n2702;
      19'b0000000000000000010: n3340 = sda_drv;
      19'b0000000000000000001: n3340 = sda_drv;
      default: n3340 = sda_drv;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3313)
      19'b1000000000000000000: n3342 = st_done;
      19'b0100000000000000000: n3342 = st_done;
      19'b0010000000000000000: n3342 = st_done;
      19'b0001000000000000000: n3342 = st_done;
      19'b0000100000000000000: n3342 = st_done;
      19'b0000010000000000000: n3342 = st_done;
      19'b0000001000000000000: n3342 = st_done;
      19'b0000000100000000000: n3342 = st_done;
      19'b0000000010000000000: n3342 = st_done;
      19'b0000000001000000000: n3342 = st_done;
      19'b0000000000100000000: n3342 = st_done;
      19'b0000000000010000000: n3342 = st_done;
      19'b0000000000001000000: n3342 = st_done;
      19'b0000000000000100000: n3342 = st_done;
      19'b0000000000000010000: n3342 = st_done;
      19'b0000000000000001000: n3342 = 1'b1;
      19'b0000000000000000100: n3342 = st_done;
      19'b0000000000000000010: n3342 = st_done;
      19'b0000000000000000001: n3342 = st_done;
      default: n3342 = st_done;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3313)
      19'b1000000000000000000: n3343 = is_probe;
      19'b0100000000000000000: n3343 = is_probe;
      19'b0010000000000000000: n3343 = is_probe;
      19'b0001000000000000000: n3343 = is_probe;
      19'b0000100000000000000: n3343 = is_probe;
      19'b0000010000000000000: n3343 = is_probe;
      19'b0000001000000000000: n3343 = is_probe;
      19'b0000000100000000000: n3343 = is_probe;
      19'b0000000010000000000: n3343 = is_probe;
      19'b0000000001000000000: n3343 = is_probe;
      19'b0000000000100000000: n3343 = is_probe;
      19'b0000000000010000000: n3343 = is_probe;
      19'b0000000000001000000: n3343 = is_probe;
      19'b0000000000000100000: n3343 = is_probe;
      19'b0000000000000010000: n3343 = n2781;
      19'b0000000000000001000: n3343 = is_probe;
      19'b0000000000000000100: n3343 = is_probe;
      19'b0000000000000000010: n3343 = is_probe;
      19'b0000000000000000001: n3343 = is_probe;
      default: n3343 = is_probe;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3313)
      19'b1000000000000000000: n3345 = rec_cnt;
      19'b0100000000000000000: n3345 = rec_cnt;
      19'b0010000000000000000: n3345 = rec_cnt;
      19'b0001000000000000000: n3345 = rec_cnt;
      19'b0000100000000000000: n3345 = rec_cnt;
      19'b0000010000000000000: n3345 = rec_cnt;
      19'b0000001000000000000: n3345 = rec_cnt;
      19'b0000000100000000000: n3345 = rec_cnt;
      19'b0000000010000000000: n3345 = rec_cnt;
      19'b0000000001000000000: n3345 = rec_cnt;
      19'b0000000000100000000: n3345 = rec_cnt;
      19'b0000000000010000000: n3345 = rec_cnt;
      19'b0000000000001000000: n3345 = rec_cnt;
      19'b0000000000000100000: n3345 = n2814;
      19'b0000000000000010000: n3345 = n2783;
      19'b0000000000000001000: n3345 = 4'b0000;
      19'b0000000000000000100: n3345 = rec_cnt;
      19'b0000000000000000010: n3345 = rec_cnt;
      19'b0000000000000000001: n3345 = rec_cnt;
      default: n3345 = rec_cnt;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3313)
      19'b1000000000000000000: n3346 = rec_tries;
      19'b0100000000000000000: n3346 = rec_tries;
      19'b0010000000000000000: n3346 = rec_tries;
      19'b0001000000000000000: n3346 = rec_tries;
      19'b0000100000000000000: n3346 = rec_tries;
      19'b0000010000000000000: n3346 = rec_tries;
      19'b0000001000000000000: n3346 = rec_tries;
      19'b0000000100000000000: n3346 = rec_tries;
      19'b0000000010000000000: n3346 = rec_tries;
      19'b0000000001000000000: n3346 = rec_tries;
      19'b0000000000100000000: n3346 = rec_tries;
      19'b0000000000010000000: n3346 = rec_tries;
      19'b0000000000001000000: n3346 = rec_tries;
      19'b0000000000000100000: n3346 = rec_tries;
      19'b0000000000000010000: n3346 = n2784;
      19'b0000000000000001000: n3346 = rec_tries;
      19'b0000000000000000100: n3346 = rec_tries;
      19'b0000000000000000010: n3346 = rec_tries;
      19'b0000000000000000001: n3346 = rec_tries;
      default: n3346 = rec_tries;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3313)
      19'b1000000000000000000: n3347 = recovered_i;
      19'b0100000000000000000: n3347 = recovered_i;
      19'b0010000000000000000: n3347 = recovered_i;
      19'b0001000000000000000: n3347 = recovered_i;
      19'b0000100000000000000: n3347 = recovered_i;
      19'b0000010000000000000: n3347 = recovered_i;
      19'b0000001000000000000: n3347 = recovered_i;
      19'b0000000100000000000: n3347 = recovered_i;
      19'b0000000010000000000: n3347 = recovered_i;
      19'b0000000001000000000: n3347 = recovered_i;
      19'b0000000000100000000: n3347 = recovered_i;
      19'b0000000000010000000: n3347 = recovered_i;
      19'b0000000000001000000: n3347 = recovered_i;
      19'b0000000000000100000: n3347 = recovered_i;
      19'b0000000000000010000: n3347 = n2786;
      19'b0000000000000001000: n3347 = recovered_i;
      19'b0000000000000000100: n3347 = recovered_i;
      19'b0000000000000000010: n3347 = recovered_i;
      19'b0000000000000000001: n3347 = recovered_i;
      default: n3347 = recovered_i;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3313)
      19'b1000000000000000000: n3348 = anack;
      19'b0100000000000000000: n3348 = anack;
      19'b0010000000000000000: n3348 = anack;
      19'b0001000000000000000: n3348 = anack;
      19'b0000100000000000000: n3348 = anack;
      19'b0000010000000000000: n3348 = anack;
      19'b0000001000000000000: n3348 = anack;
      19'b0000000100000000000: n3348 = anack;
      19'b0000000010000000000: n3348 = anack;
      19'b0000000001000000000: n3348 = anack;
      19'b0000000000100000000: n3348 = n2934;
      19'b0000000000010000000: n3348 = anack;
      19'b0000000000001000000: n3348 = anack;
      19'b0000000000000100000: n3348 = anack;
      19'b0000000000000010000: n3348 = n2787;
      19'b0000000000000001000: n3348 = anack;
      19'b0000000000000000100: n3348 = anack;
      19'b0000000000000000010: n3348 = anack;
      19'b0000000000000000001: n3348 = anack;
      default: n3348 = anack;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3313)
      19'b1000000000000000000: n3349 = nack_flag;
      19'b0100000000000000000: n3349 = nack_flag;
      19'b0010000000000000000: n3349 = nack_flag;
      19'b0001000000000000000: n3349 = n3201;
      19'b0000100000000000000: n3349 = nack_flag;
      19'b0000010000000000000: n3349 = nack_flag;
      19'b0000001000000000000: n3349 = n3086;
      19'b0000000100000000000: n3349 = nack_flag;
      19'b0000000010000000000: n3349 = n3017;
      19'b0000000001000000000: n3349 = nack_flag;
      19'b0000000000100000000: n3349 = n2935;
      19'b0000000000010000000: n3349 = nack_flag;
      19'b0000000000001000000: n3349 = nack_flag;
      19'b0000000000000100000: n3349 = nack_flag;
      19'b0000000000000010000: n3349 = n2788;
      19'b0000000000000001000: n3349 = nack_flag;
      19'b0000000000000000100: n3349 = nack_flag;
      19'b0000000000000000010: n3349 = nack_flag;
      19'b0000000000000000001: n3349 = nack_flag;
      default: n3349 = nack_flag;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3313)
      19'b1000000000000000000: n3350 = stuck_flag;
      19'b0100000000000000000: n3350 = stuck_flag;
      19'b0010000000000000000: n3350 = stuck_flag;
      19'b0001000000000000000: n3350 = stuck_flag;
      19'b0000100000000000000: n3350 = stuck_flag;
      19'b0000010000000000000: n3350 = stuck_flag;
      19'b0000001000000000000: n3350 = stuck_flag;
      19'b0000000100000000000: n3350 = stuck_flag;
      19'b0000000010000000000: n3350 = stuck_flag;
      19'b0000000001000000000: n3350 = stuck_flag;
      19'b0000000000100000000: n3350 = stuck_flag;
      19'b0000000000010000000: n3350 = stuck_flag;
      19'b0000000000001000000: n3350 = stuck_flag;
      19'b0000000000000100000: n3350 = stuck_flag;
      19'b0000000000000010000: n3350 = n2739;
      19'b0000000000000001000: n3350 = stuck_flag;
      19'b0000000000000000100: n3350 = stuck_flag;
      19'b0000000000000000010: n3350 = stuck_flag;
      19'b0000000000000000001: n3350 = stuck_flag;
      default: n3350 = stuck_flag;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3313)
      19'b1000000000000000000: n3351 = scl_low;
      19'b0100000000000000000: n3351 = scl_low;
      19'b0010000000000000000: n3351 = scl_low;
      19'b0001000000000000000: n3351 = scl_low;
      19'b0000100000000000000: n3351 = scl_low;
      19'b0000010000000000000: n3351 = scl_low;
      19'b0000001000000000000: n3351 = scl_low;
      19'b0000000100000000000: n3351 = scl_low;
      19'b0000000010000000000: n3351 = scl_low;
      19'b0000000001000000000: n3351 = scl_low;
      19'b0000000000100000000: n3351 = scl_low;
      19'b0000000000010000000: n3351 = scl_low;
      19'b0000000000001000000: n3351 = scl_low;
      19'b0000000000000100000: n3351 = scl_low;
      19'b0000000000000010000: n3351 = n2740;
      19'b0000000000000001000: n3351 = scl_low;
      19'b0000000000000000100: n3351 = scl_low;
      19'b0000000000000000010: n3351 = scl_low;
      19'b0000000000000000001: n3351 = scl_low;
      default: n3351 = scl_low;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3313)
      19'b1000000000000000000: n3352 = sda_low;
      19'b0100000000000000000: n3352 = sda_low;
      19'b0010000000000000000: n3352 = sda_low;
      19'b0001000000000000000: n3352 = sda_low;
      19'b0000100000000000000: n3352 = sda_low;
      19'b0000010000000000000: n3352 = sda_low;
      19'b0000001000000000000: n3352 = sda_low;
      19'b0000000100000000000: n3352 = sda_low;
      19'b0000000010000000000: n3352 = sda_low;
      19'b0000000001000000000: n3352 = sda_low;
      19'b0000000000100000000: n3352 = sda_low;
      19'b0000000000010000000: n3352 = sda_low;
      19'b0000000000001000000: n3352 = sda_low;
      19'b0000000000000100000: n3352 = sda_low;
      19'b0000000000000010000: n3352 = n2741;
      19'b0000000000000001000: n3352 = sda_low;
      19'b0000000000000000100: n3352 = sda_low;
      19'b0000000000000000010: n3352 = sda_low;
      19'b0000000000000000001: n3352 = sda_low;
      default: n3352 = sda_low;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3313)
      19'b1000000000000000000: n3353 = scl_low_cnt;
      19'b0100000000000000000: n3353 = scl_low_cnt;
      19'b0010000000000000000: n3353 = scl_low_cnt;
      19'b0001000000000000000: n3353 = scl_low_cnt;
      19'b0000100000000000000: n3353 = scl_low_cnt;
      19'b0000010000000000000: n3353 = scl_low_cnt;
      19'b0000001000000000000: n3353 = scl_low_cnt;
      19'b0000000100000000000: n3353 = scl_low_cnt;
      19'b0000000010000000000: n3353 = scl_low_cnt;
      19'b0000000001000000000: n3353 = scl_low_cnt;
      19'b0000000000100000000: n3353 = scl_low_cnt;
      19'b0000000000010000000: n3353 = scl_low_cnt;
      19'b0000000000001000000: n3353 = scl_low_cnt;
      19'b0000000000000100000: n3353 = scl_low_cnt;
      19'b0000000000000010000: n3353 = n2742;
      19'b0000000000000001000: n3353 = scl_low_cnt;
      19'b0000000000000000100: n3353 = scl_low_cnt;
      19'b0000000000000000010: n3353 = scl_low_cnt;
      19'b0000000000000000001: n3353 = scl_low_cnt;
      default: n3353 = scl_low_cnt;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n3313)
      19'b1000000000000000000: n3354 = sda_low_cnt;
      19'b0100000000000000000: n3354 = sda_low_cnt;
      19'b0010000000000000000: n3354 = sda_low_cnt;
      19'b0001000000000000000: n3354 = sda_low_cnt;
      19'b0000100000000000000: n3354 = sda_low_cnt;
      19'b0000010000000000000: n3354 = sda_low_cnt;
      19'b0000001000000000000: n3354 = sda_low_cnt;
      19'b0000000100000000000: n3354 = sda_low_cnt;
      19'b0000000010000000000: n3354 = sda_low_cnt;
      19'b0000000001000000000: n3354 = sda_low_cnt;
      19'b0000000000100000000: n3354 = sda_low_cnt;
      19'b0000000000010000000: n3354 = sda_low_cnt;
      19'b0000000000001000000: n3354 = sda_low_cnt;
      19'b0000000000000100000: n3354 = sda_low_cnt;
      19'b0000000000000010000: n3354 = n2743;
      19'b0000000000000001000: n3354 = sda_low_cnt;
      19'b0000000000000000100: n3354 = sda_low_cnt;
      19'b0000000000000000010: n3354 = sda_low_cnt;
      19'b0000000000000000001: n3354 = sda_low_cnt;
      default: n3354 = sda_low_cnt;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3355 = n2679 ? n3459 : n3314;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3356 = n2679 ? n3460 : n3315;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3357 = n2679 ? state : n3321;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3358 = n2679 ? sda_int : n3327;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3359 = n2679 ? scl_int : n3331;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3361 = n2679 ? n2683 : 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3362 = n2679 ? phase : n3333;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3363 = n2679 ? bit_cnt : n3334;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3364 = n2679 ? tx_shift : n3335;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3365 = n2679 ? rx_shift : n3336;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3366 = n2679 ? is_read : n3337;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3367 = n2679 ? n2676 : n3338;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3368 = n2679 ? scl_drv : n3339;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3369 = n2679 ? sda_drv : n3340;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3370 = n2679 ? st_done : n3342;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3371 = n2679 ? is_probe : n3343;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3372 = n2679 ? rec_cnt : n3345;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3373 = n2679 ? rec_tries : n3346;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3374 = n2679 ? recovered_i : n3347;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3375 = n2679 ? anack : n3348;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3376 = n2679 ? nack_flag : n3349;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3377 = n2679 ? stuck_flag : n3350;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3378 = n2679 ? scl_low : n3351;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3379 = n2679 ? sda_low : n3352;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3380 = n2679 ? scl_low_cnt : n3353;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n3381 = n2679 ? sda_low_cnt : n3354;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2673)
    if (n2673)
      n3459 <= 8'b00000000;
    else
      n3459 <= n3355;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2673)
    if (n2673)
      n3460 <= 1'b0;
    else
      n3460 <= n3356;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2673)
    if (n2673)
      n3461 <= 5'b00000;
    else
      n3461 <= n3357;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2673)
    if (n2673)
      n3462 <= 1'b1;
    else
      n3462 <= n3358;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2673)
    if (n2673)
      n3463 <= 1'b1;
    else
      n3463 <= n3359;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2673)
    if (n2673)
      n3464 <= 8'b00000000;
    else
      n3464 <= n3361;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2673)
    if (n2673)
      n3465 <= 2'b00;
    else
      n3465 <= n3362;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2673)
    if (n2673)
      n3466 <= 3'b111;
    else
      n3466 <= n3363;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2673)
    if (n2673)
      n3467 <= 8'b00000000;
    else
      n3467 <= n3364;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2673)
    if (n2673)
      n3468 <= 8'b00000000;
    else
      n3468 <= n3365;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2673)
    if (n2673)
      n3469 <= 1'b0;
    else
      n3469 <= n3366;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2673)
    if (n2673)
      n3470 <= 1'b0;
    else
      n3470 <= n3367;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2673)
    if (n2673)
      n3471 <= 1'b0;
    else
      n3471 <= n3368;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2673)
    if (n2673)
      n3472 <= 1'b0;
    else
      n3472 <= n3369;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2673)
    if (n2673)
      n3473 <= 1'b0;
    else
      n3473 <= n3370;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:100:12 */
  assign n3474 = ~n2673;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  assign n3475 = n3474 ? n3371 : is_probe;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk)
    n3476 <= n3475;
  initial
    n3476 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2673)
    if (n2673)
      n3477 <= 4'b0000;
    else
      n3477 <= n3372;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2673)
    if (n2673)
      n3478 <= 4'b0000;
    else
      n3478 <= n3373;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2673)
    if (n2673)
      n3479 <= 1'b0;
    else
      n3479 <= n3374;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:107:12 */
  assign n3480 = ~n2673;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  assign n3481 = n3480 ? n3375 : anack;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk)
    n3482 <= n3481;
  initial
    n3482 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2673)
    if (n2673)
      n3483 <= 1'b0;
    else
      n3483 <= n3376;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2673)
    if (n2673)
      n3484 <= 1'b0;
    else
      n3484 <= n3377;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2673)
    if (n2673)
      n3485 <= 1'b0;
    else
      n3485 <= n3378;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2673)
    if (n2673)
      n3486 <= 1'b0;
    else
      n3486 <= n3379;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2673)
    if (n2673)
      n3487 <= 8'b00000000;
    else
      n3487 <= n3380;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n2673)
    if (n2673)
      n3488 <= 8'b00000000;
    else
      n3488 <= n3381;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:331:49 */
  assign n3489 = tx_shift[bit_cnt * 1 +: 1]; //(Bmux)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:366:49 */
  assign n3490 = tx_shift[bit_cnt * 1 +: 1]; //(Bmux)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:401:49 */
  assign n3491 = tx_shift[bit_cnt * 1 +: 1]; //(Bmux)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:448:49 */
  assign n3492 = tx_shift[bit_cnt * 1 +: 1]; //(Bmux)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3493 = bit_cnt[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3494 = ~n3493;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3495 = bit_cnt[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3496 = ~n3495;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3497 = n3494 & n3496;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3498 = n3494 & n3495;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3499 = n3493 & n3496;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3500 = n3493 & n3495;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3501 = bit_cnt[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3502 = ~n3501;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3503 = n3497 & n3502;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3504 = n3497 & n3501;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3505 = n3498 & n3502;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3506 = n3498 & n3501;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3507 = n3499 & n3502;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3508 = n3499 & n3501;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3509 = n3500 & n3502;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3510 = n3500 & n3501;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3511 = rx_shift[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3512 = n3503 ? 1'b0 : n3511;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3513 = rx_shift[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3514 = n3504 ? 1'b0 : n3513;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3515 = rx_shift[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3516 = n3505 ? 1'b0 : n3515;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3517 = rx_shift[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3518 = n3506 ? 1'b0 : n3517;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3519 = rx_shift[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3520 = n3507 ? 1'b0 : n3519;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3521 = rx_shift[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3522 = n3508 ? 1'b0 : n3521;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3523 = rx_shift[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3524 = n3509 ? 1'b0 : n3523;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3525 = rx_shift[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3526 = n3510 ? 1'b0 : n3525;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n3527 = {n3526, n3524, n3522, n3520, n3518, n3516, n3514, n3512};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3528 = bit_cnt[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3529 = ~n3528;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3530 = bit_cnt[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3531 = ~n3530;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3532 = n3529 & n3531;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3533 = n3529 & n3530;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3534 = n3528 & n3531;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3535 = n3528 & n3530;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3536 = bit_cnt[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3537 = ~n3536;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3538 = n3532 & n3537;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3539 = n3532 & n3536;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3540 = n3533 & n3537;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3541 = n3533 & n3536;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3542 = n3534 & n3537;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3543 = n3534 & n3536;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3544 = n3535 & n3537;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3545 = n3535 & n3536;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3546 = rx_shift[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3547 = n3538 ? 1'b1 : n3546;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3548 = rx_shift[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3549 = n3539 ? 1'b1 : n3548;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3550 = rx_shift[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3551 = n3540 ? 1'b1 : n3550;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3552 = rx_shift[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3553 = n3541 ? 1'b1 : n3552;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3554 = rx_shift[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3555 = n3542 ? 1'b1 : n3554;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3556 = rx_shift[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3557 = n3543 ? 1'b1 : n3556;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3558 = rx_shift[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3559 = n3544 ? 1'b1 : n3558;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3560 = rx_shift[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3561 = n3545 ? 1'b1 : n3560;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n3562 = {n3561, n3559, n3557, n3555, n3553, n3551, n3549, n3547};
endmodule
