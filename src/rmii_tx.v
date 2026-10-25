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
  wire n3127;
  wire n3128;
  wire [31:0] u_crc_n3130;
  wire [2:0] n3137;
  wire [10:0] n3139;
  wire [1:0] n3141;
  wire [7:0] n3143;
  wire n3145;
  wire [31:0] n3146;
  wire n3148;
  wire [1:0] n3149;
  wire [31:0] n3150;
  wire n3152;
  wire [1:0] n3153;
  wire [31:0] n3154;
  wire n3156;
  wire [1:0] n3157;
  wire [31:0] n3158;
  wire n3160;
  wire [1:0] n3161;
  wire [1:0] n3162;
  wire [1:0] n3163;
  wire [1:0] n3164;
  wire [1:0] n3165;
  wire [31:0] n3166;
  wire n3168;
  wire [31:0] n3169;
  wire n3171;
  wire [31:0] n3172;
  wire [31:0] n3174;
  wire [10:0] n3175;
  wire [2:0] n3177;
  wire [10:0] n3178;
  wire [7:0] n3180;
  wire [31:0] n3181;
  wire [31:0] n3183;
  wire [1:0] n3184;
  wire n3185;
  wire [10:0] n3186;
  wire [1:0] n3188;
  wire n3189;
  wire n3191;
  wire [31:0] n3192;
  wire n3194;
  wire [1:0] n3195;
  wire [31:0] n3196;
  wire n3198;
  wire [1:0] n3199;
  wire [31:0] n3200;
  wire n3202;
  wire [1:0] n3203;
  wire [31:0] n3204;
  wire n3206;
  wire [1:0] n3207;
  wire [1:0] n3208;
  wire [1:0] n3209;
  wire [1:0] n3210;
  wire [1:0] n3211;
  wire [31:0] n3212;
  wire n3214;
  wire n3217;
  wire [31:0] n3218;
  wire n3220;
  wire [31:0] n3221;
  wire [31:0] n3223;
  wire [1:0] n3224;
  wire [2:0] n3226;
  wire [1:0] n3228;
  wire [7:0] n3229;
  wire n3232;
  wire [7:0] n3233;
  wire n3235;
  wire [31:0] n3236;
  wire n3238;
  wire [1:0] n3239;
  wire [31:0] n3240;
  wire n3242;
  wire [1:0] n3243;
  wire [31:0] n3244;
  wire n3246;
  wire [1:0] n3247;
  wire [31:0] n3248;
  wire n3250;
  wire [1:0] n3251;
  wire [1:0] n3252;
  wire [1:0] n3253;
  wire [1:0] n3254;
  wire [1:0] n3255;
  wire [31:0] n3256;
  wire n3258;
  wire n3261;
  wire [31:0] n3262;
  wire n3264;
  wire n3265;
  wire n3266;
  wire [1:0] n3267;
  wire n3268;
  wire [2:0] n3269;
  wire n3270;
  wire [3:0] n3271;
  wire n3272;
  wire [4:0] n3273;
  wire n3274;
  wire [5:0] n3275;
  wire n3276;
  wire [6:0] n3277;
  wire n3278;
  wire [7:0] n3279;
  wire [2:0] n3281;
  wire [10:0] n3283;
  wire [7:0] n3284;
  wire n3287;
  wire [7:0] n3288;
  wire [31:0] n3289;
  wire [31:0] n3291;
  wire [1:0] n3292;
  wire [2:0] n3293;
  wire [10:0] n3294;
  wire [1:0] n3296;
  wire [7:0] n3297;
  wire n3299;
  wire n3300;
  wire n3302;
  wire [31:0] n3303;
  wire n3305;
  wire [1:0] n3306;
  wire [31:0] n3307;
  wire n3309;
  wire [1:0] n3310;
  wire [31:0] n3311;
  wire n3313;
  wire [1:0] n3314;
  wire [31:0] n3315;
  wire n3317;
  wire [1:0] n3318;
  wire [1:0] n3319;
  wire [1:0] n3320;
  wire [1:0] n3321;
  wire [1:0] n3322;
  wire [31:0] n3323;
  wire n3325;
  wire [31:0] n3326;
  wire n3328;
  wire [31:0] n3329;
  wire [31:0] n3331;
  wire [10:0] n3332;
  wire [31:0] n3333;
  wire n3335;
  wire n3336;
  wire n3337;
  wire [1:0] n3338;
  wire n3339;
  wire [2:0] n3340;
  wire n3341;
  wire [3:0] n3342;
  wire n3343;
  wire [4:0] n3344;
  wire n3345;
  wire [5:0] n3346;
  wire n3347;
  wire [6:0] n3348;
  wire n3349;
  wire [7:0] n3350;
  wire [31:0] n3351;
  wire n3353;
  wire n3354;
  wire n3355;
  wire [1:0] n3356;
  wire n3357;
  wire [2:0] n3358;
  wire n3359;
  wire [3:0] n3360;
  wire n3361;
  wire [4:0] n3362;
  wire n3363;
  wire [5:0] n3364;
  wire n3365;
  wire [6:0] n3366;
  wire n3367;
  wire [7:0] n3368;
  wire [31:0] n3369;
  wire n3371;
  wire n3372;
  wire n3373;
  wire [1:0] n3374;
  wire n3375;
  wire [2:0] n3376;
  wire n3377;
  wire [3:0] n3378;
  wire n3379;
  wire [4:0] n3380;
  wire n3381;
  wire [5:0] n3382;
  wire n3383;
  wire [6:0] n3384;
  wire n3385;
  wire [7:0] n3386;
  wire [7:0] n3387;
  wire [7:0] n3388;
  wire [7:0] n3389;
  wire [2:0] n3391;
  wire [10:0] n3393;
  wire [7:0] n3394;
  wire [31:0] n3395;
  wire [31:0] n3397;
  wire [1:0] n3398;
  wire n3399;
  wire [10:0] n3400;
  wire [1:0] n3402;
  wire [7:0] n3403;
  wire n3405;
  wire [31:0] n3406;
  wire n3408;
  wire [31:0] n3409;
  wire [31:0] n3411;
  wire [10:0] n3412;
  wire [2:0] n3414;
  wire [10:0] n3415;
  wire n3417;
  wire [5:0] n3418;
  reg n3421;
  reg n3430;
  reg [1:0] n3434;
  reg [2:0] n3436;
  reg [10:0] n3438;
  reg [1:0] n3440;
  reg [7:0] n3442;
  reg n3446;
  reg n3450;
  reg [7:0] n3453;
  reg n3483;
  reg n3484;
  reg [1:0] n3485;
  reg [2:0] n3486;
  reg [10:0] n3487;
  reg [1:0] n3488;
  wire n3489;
  wire [7:0] n3490;
  reg [7:0] n3491;
  reg n3492;
  reg n3493;
  wire n3494;
  wire [7:0] n3495;
  reg [7:0] n3496;
  assign tx_ready = n3483; //(module output)
  assign tx_busy = n3128; //(module output)
  assign rmii_tx_en = n3484; //(module output)
  assign rmii_txd = n3485; //(module output)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:43:12 */
  always @*
    state = n3486; // (isignal)
  initial
    state = 3'b000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:45:12 */
  always @*
    byte_cnt = n3487; // (isignal)
  initial
    byte_cnt = 11'b00000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:46:12 */
  always @*
    di_bit_cnt = n3488; // (isignal)
  initial
    di_bit_cnt = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:48:12 */
  assign current_byte = n3491; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:50:12 */
  always @*
    crc_rst = n3492; // (isignal)
  initial
    crc_rst = 1'b1;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:51:12 */
  always @*
    crc_en = n3493; // (isignal)
  initial
    crc_en = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:52:12 */
  always @*
    crc_data = n3496; // (isignal)
  initial
    crc_data = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:53:12 */
  assign crc_value = u_crc_n3130; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:59:31 */
  assign n3127 = state == 3'b000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:59:20 */
  assign n3128 = n3127 ? 1'b0 : 1'b1;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:61:5 */
  crc32 u_crc (
    .clk(clk_50m),
    .rst(crc_rst),
    .en(crc_en),
    .data_in(crc_data),
    .crc_out(u_crc_n3130));
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:94:21 */
  assign n3137 = tx_start ? 3'b001 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:94:21 */
  assign n3139 = tx_start ? 11'b00000000000 : byte_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:94:21 */
  assign n3141 = tx_start ? 2'b00 : di_bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:94:21 */
  assign n3143 = tx_start ? 8'b01010101 : current_byte;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:90:17 */
  assign n3145 = state == 3'b000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:105:35 */
  assign n3146 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:105:35 */
  assign n3148 = n3146 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:105:68 */
  assign n3149 = current_byte[1:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:106:38 */
  assign n3150 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:106:38 */
  assign n3152 = n3150 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:106:71 */
  assign n3153 = current_byte[3:2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:107:38 */
  assign n3154 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:107:38 */
  assign n3156 = n3154 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:107:71 */
  assign n3157 = current_byte[5:4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:108:38 */
  assign n3158 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:108:38 */
  assign n3160 = n3158 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:108:71 */
  assign n3161 = current_byte[7:6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:108:21 */
  assign n3162 = n3160 ? n3161 : n3485;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:107:21 */
  assign n3163 = n3156 ? n3157 : n3162;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:106:21 */
  assign n3164 = n3152 ? n3153 : n3163;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:105:21 */
  assign n3165 = n3148 ? n3149 : n3164;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:111:35 */
  assign n3166 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:111:35 */
  assign n3168 = n3166 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:113:37 */
  assign n3169 = {21'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:113:37 */
  assign n3171 = n3169 == 32'b00000000000000000000000000000110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:118:50 */
  assign n3172 = {21'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:118:50 */
  assign n3174 = n3172 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:118:41 */
  assign n3175 = n3174[10:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:111:21 */
  assign n3177 = n3185 ? 3'b010 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:113:25 */
  assign n3178 = n3171 ? byte_cnt : n3175;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:111:21 */
  assign n3180 = n3189 ? 8'b11010101 : current_byte;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:121:50 */
  assign n3181 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:121:50 */
  assign n3183 = n3181 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:121:39 */
  assign n3184 = n3183[1:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:111:21 */
  assign n3185 = n3171 & n3168;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:111:21 */
  assign n3186 = n3168 ? n3178 : byte_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:111:21 */
  assign n3188 = n3168 ? 2'b00 : n3184;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:111:21 */
  assign n3189 = n3171 & n3168;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:101:17 */
  assign n3191 = state == 3'b001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:127:35 */
  assign n3192 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:127:35 */
  assign n3194 = n3192 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:127:68 */
  assign n3195 = current_byte[1:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:128:38 */
  assign n3196 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:128:38 */
  assign n3198 = n3196 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:128:71 */
  assign n3199 = current_byte[3:2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:129:38 */
  assign n3200 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:129:38 */
  assign n3202 = n3200 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:129:71 */
  assign n3203 = current_byte[5:4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:130:38 */
  assign n3204 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:130:38 */
  assign n3206 = n3204 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:130:71 */
  assign n3207 = current_byte[7:6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:130:21 */
  assign n3208 = n3206 ? n3207 : n3485;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:129:21 */
  assign n3209 = n3202 ? n3203 : n3208;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:128:21 */
  assign n3210 = n3198 ? n3199 : n3209;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:127:21 */
  assign n3211 = n3194 ? n3195 : n3210;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:134:35 */
  assign n3212 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:134:35 */
  assign n3214 = n3212 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:134:21 */
  assign n3217 = n3214 ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:138:35 */
  assign n3218 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:138:35 */
  assign n3220 = n3218 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:147:50 */
  assign n3221 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:147:50 */
  assign n3223 = n3221 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:147:39 */
  assign n3224 = n3223[1:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:138:21 */
  assign n3226 = n3220 ? 3'b011 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:138:21 */
  assign n3228 = n3220 ? 2'b00 : n3224;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:138:21 */
  assign n3229 = n3220 ? tx_data : current_byte;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:138:21 */
  assign n3232 = n3220 ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:138:21 */
  assign n3233 = n3220 ? tx_data : crc_data;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:124:17 */
  assign n3235 = state == 3'b010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:153:35 */
  assign n3236 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:153:35 */
  assign n3238 = n3236 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:153:68 */
  assign n3239 = current_byte[1:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:154:38 */
  assign n3240 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:154:38 */
  assign n3242 = n3240 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:154:71 */
  assign n3243 = current_byte[3:2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:155:38 */
  assign n3244 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:155:38 */
  assign n3246 = n3244 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:155:71 */
  assign n3247 = current_byte[5:4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:156:38 */
  assign n3248 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:156:38 */
  assign n3250 = n3248 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:156:71 */
  assign n3251 = current_byte[7:6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:156:21 */
  assign n3252 = n3250 ? n3251 : n3485;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:155:21 */
  assign n3253 = n3246 ? n3247 : n3252;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:154:21 */
  assign n3254 = n3242 ? n3243 : n3253;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:153:21 */
  assign n3255 = n3238 ? n3239 : n3254;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:160:35 */
  assign n3256 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:160:35 */
  assign n3258 = n3256 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:160:21 */
  assign n3261 = n3258 ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:164:35 */
  assign n3262 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:164:35 */
  assign n3264 = n3262 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:179:54 */
  assign n3265 = crc_value[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:179:70 */
  assign n3266 = crc_value[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:179:59 */
  assign n3267 = {n3265, n3266};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:179:86 */
  assign n3268 = crc_value[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:179:75 */
  assign n3269 = {n3267, n3268};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:179:102 */
  assign n3270 = crc_value[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:179:91 */
  assign n3271 = {n3269, n3270};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:180:54 */
  assign n3272 = crc_value[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:179:107 */
  assign n3273 = {n3271, n3272};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:180:70 */
  assign n3274 = crc_value[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:180:59 */
  assign n3275 = {n3273, n3274};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:180:86 */
  assign n3276 = crc_value[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:180:75 */
  assign n3277 = {n3275, n3276};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:180:102 */
  assign n3278 = crc_value[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:180:91 */
  assign n3279 = {n3277, n3278};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:167:25 */
  assign n3281 = tx_start ? state : 3'b100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:167:25 */
  assign n3283 = tx_start ? byte_cnt : 11'b00000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:167:25 */
  assign n3284 = tx_start ? tx_data : n3279;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:167:25 */
  assign n3287 = tx_start ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:164:21 */
  assign n3288 = n3300 ? tx_data : crc_data;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:183:50 */
  assign n3289 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:183:50 */
  assign n3291 = n3289 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:183:39 */
  assign n3292 = n3291[1:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:164:21 */
  assign n3293 = n3264 ? n3281 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:164:21 */
  assign n3294 = n3264 ? n3283 : byte_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:164:21 */
  assign n3296 = n3264 ? 2'b00 : n3292;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:164:21 */
  assign n3297 = n3264 ? n3284 : current_byte;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:164:21 */
  assign n3299 = n3264 ? n3287 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:164:21 */
  assign n3300 = tx_start & n3264;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:150:17 */
  assign n3302 = state == 3'b011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:189:35 */
  assign n3303 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:189:35 */
  assign n3305 = n3303 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:189:68 */
  assign n3306 = current_byte[1:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:190:38 */
  assign n3307 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:190:38 */
  assign n3309 = n3307 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:190:71 */
  assign n3310 = current_byte[3:2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:191:38 */
  assign n3311 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:191:38 */
  assign n3313 = n3311 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:191:71 */
  assign n3314 = current_byte[5:4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:192:38 */
  assign n3315 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:192:38 */
  assign n3317 = n3315 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:192:71 */
  assign n3318 = current_byte[7:6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:192:21 */
  assign n3319 = n3317 ? n3318 : n3485;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:191:21 */
  assign n3320 = n3313 ? n3314 : n3319;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:190:21 */
  assign n3321 = n3309 ? n3310 : n3320;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:189:21 */
  assign n3322 = n3305 ? n3306 : n3321;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:195:35 */
  assign n3323 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:195:35 */
  assign n3325 = n3323 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:197:37 */
  assign n3326 = {21'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:197:37 */
  assign n3328 = n3326 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:202:50 */
  assign n3329 = {21'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:202:50 */
  assign n3331 = n3329 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:202:41 */
  assign n3332 = n3331[10:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:204:41 */
  assign n3333 = {21'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:204:41 */
  assign n3335 = n3333 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:205:58 */
  assign n3336 = crc_value[16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:205:74 */
  assign n3337 = crc_value[17]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:205:63 */
  assign n3338 = {n3336, n3337};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:205:90 */
  assign n3339 = crc_value[18]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:205:79 */
  assign n3340 = {n3338, n3339};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:205:106 */
  assign n3341 = crc_value[19]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:205:95 */
  assign n3342 = {n3340, n3341};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:206:58 */
  assign n3343 = crc_value[20]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:205:111 */
  assign n3344 = {n3342, n3343};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:206:74 */
  assign n3345 = crc_value[21]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:206:63 */
  assign n3346 = {n3344, n3345};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:206:90 */
  assign n3347 = crc_value[22]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:206:79 */
  assign n3348 = {n3346, n3347};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:206:106 */
  assign n3349 = crc_value[23]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:206:95 */
  assign n3350 = {n3348, n3349};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:207:44 */
  assign n3351 = {21'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:207:44 */
  assign n3353 = n3351 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:208:58 */
  assign n3354 = crc_value[8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:208:73 */
  assign n3355 = crc_value[9]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:208:62 */
  assign n3356 = {n3354, n3355};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:208:88 */
  assign n3357 = crc_value[10]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:208:77 */
  assign n3358 = {n3356, n3357};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:208:104 */
  assign n3359 = crc_value[11]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:208:93 */
  assign n3360 = {n3358, n3359};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:209:58 */
  assign n3361 = crc_value[12]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:208:109 */
  assign n3362 = {n3360, n3361};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:209:74 */
  assign n3363 = crc_value[13]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:209:63 */
  assign n3364 = {n3362, n3363};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:209:90 */
  assign n3365 = crc_value[14]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:209:79 */
  assign n3366 = {n3364, n3365};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:209:106 */
  assign n3367 = crc_value[15]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:209:95 */
  assign n3368 = {n3366, n3367};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:210:44 */
  assign n3369 = {21'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:210:44 */
  assign n3371 = n3369 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:211:58 */
  assign n3372 = crc_value[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:211:73 */
  assign n3373 = crc_value[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:211:62 */
  assign n3374 = {n3372, n3373};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:211:88 */
  assign n3375 = crc_value[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:211:77 */
  assign n3376 = {n3374, n3375};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:211:103 */
  assign n3377 = crc_value[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:211:92 */
  assign n3378 = {n3376, n3377};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:212:58 */
  assign n3379 = crc_value[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:211:107 */
  assign n3380 = {n3378, n3379};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:212:73 */
  assign n3381 = crc_value[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:212:62 */
  assign n3382 = {n3380, n3381};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:212:88 */
  assign n3383 = crc_value[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:212:77 */
  assign n3384 = {n3382, n3383};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:212:103 */
  assign n3385 = crc_value[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:212:92 */
  assign n3386 = {n3384, n3385};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:210:29 */
  assign n3387 = n3371 ? n3386 : current_byte;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:207:29 */
  assign n3388 = n3353 ? n3368 : n3387;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:204:29 */
  assign n3389 = n3335 ? n3350 : n3388;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:195:21 */
  assign n3391 = n3399 ? 3'b101 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:197:25 */
  assign n3393 = n3328 ? 11'b00000000000 : n3332;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:197:25 */
  assign n3394 = n3328 ? current_byte : n3389;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:216:50 */
  assign n3395 = {30'b0, di_bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:216:50 */
  assign n3397 = n3395 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:216:39 */
  assign n3398 = n3397[1:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:195:21 */
  assign n3399 = n3328 & n3325;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:195:21 */
  assign n3400 = n3325 ? n3393 : byte_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:195:21 */
  assign n3402 = n3325 ? 2'b00 : n3398;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:195:21 */
  assign n3403 = n3325 ? n3394 : current_byte;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:186:17 */
  assign n3405 = state == 3'b100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:224:33 */
  assign n3406 = {21'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:224:33 */
  assign n3408 = n3406 == 32'b00000000000000000000000000110000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:227:46 */
  assign n3409 = {21'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:227:46 */
  assign n3411 = n3409 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:227:37 */
  assign n3412 = n3411[10:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:224:21 */
  assign n3414 = n3408 ? 3'b000 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:224:21 */
  assign n3415 = n3408 ? byte_cnt : n3412;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:219:17 */
  assign n3417 = state == 3'b101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  assign n3418 = {n3417, n3405, n3302, n3235, n3191, n3145};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  always @*
    case (n3418)
      6'b100000: n3421 = 1'b0;
      6'b010000: n3421 = 1'b0;
      6'b001000: n3421 = n3261;
      6'b000100: n3421 = n3217;
      6'b000010: n3421 = 1'b0;
      6'b000001: n3421 = 1'b0;
      default: n3421 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  always @*
    case (n3418)
      6'b100000: n3430 = 1'b0;
      6'b010000: n3430 = 1'b1;
      6'b001000: n3430 = 1'b1;
      6'b000100: n3430 = 1'b1;
      6'b000010: n3430 = 1'b1;
      6'b000001: n3430 = 1'b0;
      default: n3430 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  always @*
    case (n3418)
      6'b100000: n3434 = 2'b00;
      6'b010000: n3434 = n3322;
      6'b001000: n3434 = n3255;
      6'b000100: n3434 = n3211;
      6'b000010: n3434 = n3165;
      6'b000001: n3434 = 2'b00;
      default: n3434 = 2'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  always @*
    case (n3418)
      6'b100000: n3436 = n3414;
      6'b010000: n3436 = n3391;
      6'b001000: n3436 = n3293;
      6'b000100: n3436 = n3226;
      6'b000010: n3436 = n3177;
      6'b000001: n3436 = n3137;
      default: n3436 = 3'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  always @*
    case (n3418)
      6'b100000: n3438 = n3415;
      6'b010000: n3438 = n3400;
      6'b001000: n3438 = n3294;
      6'b000100: n3438 = byte_cnt;
      6'b000010: n3438 = n3186;
      6'b000001: n3438 = n3139;
      default: n3438 = 11'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  always @*
    case (n3418)
      6'b100000: n3440 = di_bit_cnt;
      6'b010000: n3440 = n3402;
      6'b001000: n3440 = n3296;
      6'b000100: n3440 = n3228;
      6'b000010: n3440 = n3188;
      6'b000001: n3440 = n3141;
      default: n3440 = 2'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  always @*
    case (n3418)
      6'b100000: n3442 = current_byte;
      6'b010000: n3442 = n3403;
      6'b001000: n3442 = n3297;
      6'b000100: n3442 = n3229;
      6'b000010: n3442 = n3180;
      6'b000001: n3442 = n3143;
      default: n3442 = 8'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  always @*
    case (n3418)
      6'b100000: n3446 = 1'b0;
      6'b010000: n3446 = 1'b0;
      6'b001000: n3446 = 1'b0;
      6'b000100: n3446 = 1'b0;
      6'b000010: n3446 = 1'b0;
      6'b000001: n3446 = 1'b1;
      default: n3446 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  always @*
    case (n3418)
      6'b100000: n3450 = 1'b0;
      6'b010000: n3450 = 1'b0;
      6'b001000: n3450 = n3299;
      6'b000100: n3450 = n3232;
      6'b000010: n3450 = 1'b0;
      6'b000001: n3450 = 1'b0;
      default: n3450 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:88:13 */
  always @*
    case (n3418)
      6'b100000: n3453 = crc_data;
      6'b010000: n3453 = crc_data;
      6'b001000: n3453 = n3288;
      6'b000100: n3453 = n3233;
      6'b000010: n3453 = crc_data;
      6'b000001: n3453 = crc_data;
      default: n3453 = 8'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n3483 <= 1'b0;
    else
      n3483 <= n3421;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n3484 <= 1'b0;
    else
      n3484 <= n3430;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n3485 <= 2'b00;
    else
      n3485 <= n3434;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n3486 <= 3'b000;
    else
      n3486 <= n3436;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n3487 <= 11'b00000000000;
    else
      n3487 <= n3438;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n3488 <= 2'b00;
    else
      n3488 <= n3440;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:48:12 */
  assign n3489 = ~rst;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  assign n3490 = n3489 ? n3442 : current_byte;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  always @(posedge clk_50m)
    n3491 <= n3490;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n3492 <= 1'b1;
    else
      n3492 <= n3446;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  always @(posedge clk_50m or posedge rst)
    if (rst)
      n3493 <= 1'b0;
    else
      n3493 <= n3450;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:52:12 */
  assign n3494 = ~rst;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  assign n3495 = n3494 ? n3453 : crc_data;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/rmii_tx.vhd:81:9 */
  always @(posedge clk_50m)
    n3496 <= n3495;
  initial
    n3496 = 8'b00000000;
endmodule
