// DO NOT EDIT. Regenerate with synth/convert_vhdl.sh; see notes/conversion.md.
// Generated from legacy/rtl/adau_sequencer.vhd,
// by `ghdl --synth --std=08 --latches --out=verilog top_system`, which converts
// the whole hierarchy in one pass so the top's generic values are applied.
// Source: UATR_TDM commit c1fc108c68fad7cef11b884a3e889c5dd4281cc6, vendored in legacy/rtl.
// GHDL 6.0.0 (mcode). Module names are the VHDL entity names; GHDL's
// architecture/generic suffixes are stripped.

module adau1978_sequencer
  (input  clk,
   input  rst_n,
   output boot_done,
   input  udp_req,
   output udp_ack,
   input  [1:0] udp_adc_sel,
   input  [1:0] udp_ch_sel,
   input  [7:0] udp_gain,
   output i2c_ena,
   output [6:0] i2c_addr,
   output [7:0] i2c_reg_addr,
   output [7:0] i2c_data_wr,
   input  i2c_busy,
   input  i2c_ack_error,
   output i2c_rd_mode,
   output i2c_probe,
   input  i2c_addr_nack,
   input  [7:0] i2c_data_rd,
   output i2c_fault,
   output adc_pll_lock,
   output adc_cfg_ok,
   output [7:0] dbg_rd_pll,
   output [7:0] dbg_rd_sai,
   output [7:0] dbg_scan_cnt,
   output [7:0] dbg_scan_addr,
   output [7:0] dbg_scan_mask,
   output [7:0] dbg_ot,
   output [7:0] dbg_health,
   output [7:0] dbg_vfy_mask);
  wire [3:0] state;
  wire [22:0] delay_cnt;
  wire [1:0] adc_idx;
  wire [3:0] reg_idx;
  wire [2:0] vfy_idx;
  reg [5:0] vfy_mask;
  wire cfg_ok_i;
  wire boot_done_i;
  wire [6:0] scan_addr;
  wire [7:0] found_cnt;
  wire scanned;
  reg [3:0] try_cnt;
  reg [3:0] adr_mask;
  reg scan_bad;
  reg srst_pass;
  reg [20:0] settle_cnt;
  reg pwup_pass;
  reg [24:0] poll_cnt;
  reg [1:0] poll_idx;
  reg polling;
  reg [3:0] pll_mask;
  reg [2:0] poll_reg;
  reg [3:0] clip_ever;
  reg [3:0] cfg_bad;
  reg [3:0] pll_lost;
  reg [3:0] ot_ever;
  wire [7:0] n3475;
  wire [7:0] n3476;
  wire [7:0] n3477;
  wire [1:0] n3479;
  wire [7:0] n3480;
  localparam [7:0] n3482 = 8'b00010001;
  wire n3487;
  wire n3490;
  wire [31:0] n3491;
  wire n3493;
  wire [31:0] n3494;
  wire [31:0] n3496;
  wire [22:0] n3497;
  wire n3498;
  wire [3:0] n3501;
  wire [3:0] n3502;
  wire [22:0] n3503;
  wire n3505;
  wire n3507;
  wire [3:0] n3509;
  wire n3511;
  wire n3512;
  wire n3513;
  wire [7:0] n3515;
  wire n3518;
  wire n3521;
  wire n3524;
  wire n3527;
  wire [3:0] n3528;
  wire n3529;
  reg n3530;
  wire n3531;
  reg n3532;
  wire n3533;
  reg n3534;
  wire n3535;
  reg n3536;
  wire n3543;
  wire n3545;
  wire [7:0] n3546;
  wire [3:0] n3548;
  wire [3:0] n3549;
  wire n3550;
  wire n3552;
  wire [6:0] n3554;
  wire n3556;
  wire [3:0] n3559;
  wire [6:0] n3560;
  wire n3562;
  wire n3563;
  wire [3:0] n3564;
  wire [6:0] n3565;
  wire n3566;
  wire n3568;
  wire n3569;
  wire n3570;
  wire n3572;
  wire [15:0] n3580;
  wire [15:0] n3582;
  wire [7:0] n3584;
  wire n3586;
  wire [15:0] n3593;
  wire [7:0] n3594;
  wire n3596;
  wire [15:0] n3603;
  wire [15:0] n3604;
  wire [15:0] n3605;
  wire n3613;
  wire n3616;
  wire n3619;
  wire n3622;
  wire [3:0] n3624;
  reg [6:0] n3625;
  wire [7:0] n3626;
  wire [7:0] n3627;
  wire n3629;
  wire [3:0] n3631;
  wire n3633;
  wire n3634;
  wire n3636;
  wire n3637;
  wire n3639;
  wire n3640;
  wire n3642;
  wire [1:0] n3644;
  wire [3:0] n3647;
  wire [1:0] n3649;
  wire [20:0] n3651;
  wire [3:0] n3653;
  wire [3:0] n3655;
  wire [1:0] n3656;
  wire [3:0] n3658;
  wire n3659;
  wire n3660;
  wire [3:0] n3661;
  wire n3662;
  wire [3:0] n3663;
  wire n3664;
  wire n3666;
  wire [31:0] n3667;
  wire n3669;
  wire n3670;
  wire n3671;
  wire [31:0] n3672;
  wire n3674;
  wire n3675;
  wire n3676;
  wire [31:0] n3677;
  wire [31:0] n3679;
  wire [20:0] n3680;
  wire n3681;
  wire [3:0] n3684;
  wire [1:0] n3686;
  wire [3:0] n3688;
  wire [2:0] n3690;
  wire n3692;
  wire [3:0] n3694;
  wire [1:0] n3696;
  wire [3:0] n3698;
  wire [2:0] n3699;
  wire n3701;
  wire n3702;
  wire [3:0] n3703;
  wire [1:0] n3704;
  wire [3:0] n3705;
  wire [2:0] n3706;
  wire n3707;
  wire [20:0] n3708;
  wire n3709;
  wire n3711;
  wire n3719;
  wire n3722;
  wire n3725;
  wire n3728;
  wire [3:0] n3730;
  reg [6:0] n3731;
  wire [6:0] n3734;
  wire [2:0] n3737;
  localparam [95:0] n3739 = 96'b000000010000000000001001000000000001100100000000000000000000000100000101010110110000011000001000;
  wire [2:0] n3743;
  localparam [95:0] n3745 = 96'b000000000000000100000001000000110000010000111111000001010101101100000110000010000000100111111000;
  wire [7:0] n3747;
  wire n3749;
  wire [3:0] n3751;
  wire n3753;
  wire n3754;
  wire n3756;
  wire n3757;
  wire n3759;
  wire n3760;
  wire n3762;
  wire n3763;
  wire [30:0] n3764;
  wire n3767;
  wire n3769;
  wire n3770;
  wire n3771;
  wire [3:0] n3776;
  wire n3778;
  wire n3783;
  wire [3:0] n3788;
  wire n3790;
  wire [3:0] n3791;
  wire n3793;
  wire [3:0] n3798;
  wire n3800;
  wire [2:0] n3803;
  wire n3806;
  wire [3:0] n3811;
  wire [2:0] n3812;
  reg [3:0] n3813;
  reg [3:0] n3814;
  reg [3:0] n3815;
  reg [3:0] n3816;
  reg [3:0] n3818;
  wire n3820;
  wire [3:0] n3825;
  wire [3:0] n3826;
  wire [3:0] n3827;
  wire [3:0] n3828;
  wire [3:0] n3829;
  wire [3:0] n3831;
  wire n3833;
  wire n3835;
  wire [2:0] n3837;
  wire [2:0] n3839;
  wire [2:0] n3840;
  wire [1:0] n3842;
  wire n3843;
  wire n3845;
  wire [7:0] n3847;
  wire n3849;
  wire n3851;
  wire n3852;
  wire n3854;
  wire [7:0] n3856;
  wire n3858;
  wire n3860;
  wire n3861;
  wire [2:0] n3864;
  wire n3867;
  wire [5:0] n3872;
  wire [4:0] n3873;
  wire [4:0] n3874;
  wire [4:0] n3875;
  wire n3876;
  wire n3877;
  wire [5:0] n3878;
  wire n3879;
  wire n3880;
  wire n3881;
  wire n3882;
  wire n3883;
  wire [3:0] n3884;
  wire [3:0] n3885;
  wire [3:0] n3886;
  wire [5:0] n3887;
  wire [5:0] n3888;
  wire n3890;
  wire [7:0] n3891;
  wire n3893;
  wire n3895;
  wire n3897;
  wire n3899;
  wire n3901;
  wire n3903;
  wire n3904;
  wire n3905;
  wire n3907;
  wire n3908;
  wire [7:0] n3909;
  wire n3910;
  wire [7:0] n3911;
  wire n3912;
  wire n3914;
  wire [31:0] n3915;
  wire n3917;
  wire n3918;
  wire [31:0] n3919;
  wire [31:0] n3921;
  wire [3:0] n3922;
  wire [3:0] n3925;
  wire n3927;
  wire [3:0] n3928;
  wire [2:0] n3930;
  wire n3932;
  wire [3:0] n3934;
  wire [2:0] n3935;
  wire n3936;
  wire [3:0] n3937;
  wire n3939;
  wire n3940;
  wire [7:0] n3941;
  wire [7:0] n3942;
  wire [3:0] n3944;
  wire [2:0] n3945;
  wire [5:0] n3946;
  wire n3947;
  wire n3948;
  wire [3:0] n3949;
  wire [1:0] n3950;
  wire n3952;
  wire [3:0] n3953;
  wire n3954;
  wire n3955;
  wire n3956;
  wire n3957;
  wire n3959;
  wire n3960;
  wire n3961;
  wire n3962;
  wire [7:0] n3963;
  wire [7:0] n3964;
  wire [3:0] n3965;
  wire [2:0] n3966;
  wire [5:0] n3967;
  wire n3968;
  wire n3969;
  wire [3:0] n3970;
  wire n3971;
  wire n3972;
  wire n3973;
  wire n3974;
  wire n3975;
  wire n3976;
  wire n3977;
  wire n3979;
  wire n3981;
  wire [31:0] n3982;
  wire n3984;
  wire [31:0] n3985;
  wire [31:0] n3987;
  wire [24:0] n3988;
  wire [3:0] n3990;
  wire [2:0] n3992;
  wire [24:0] n3994;
  wire n3996;
  wire n3997;
  wire n3998;
  wire [24:0] n3999;
  wire n4000;
  wire [3:0] n4002;
  wire [2:0] n4003;
  wire [24:0] n4004;
  wire n4005;
  wire n4007;
  wire n4015;
  wire n4018;
  wire n4021;
  wire n4024;
  wire [3:0] n4026;
  reg [6:0] n4027;
  wire n4029;
  wire n4031;
  wire n4033;
  wire n4035;
  wire [3:0] n4036;
  reg [7:0] n4042;
  wire n4044;
  wire [3:0] n4046;
  wire n4048;
  wire n4049;
  wire n4052;
  wire [3:0] n4054;
  wire n4056;
  wire [15:0] n4057;
  reg n4059;
  reg n4066;
  reg [6:0] n4068;
  reg [7:0] n4069;
  reg [7:0] n4070;
  reg n4073;
  reg n4075;
  reg n4076;
  reg n4077;
  reg [7:0] n4078;
  reg [7:0] n4079;
  reg [3:0] n4086;
  reg [22:0] n4088;
  reg [1:0] n4090;
  reg [3:0] n4092;
  reg [2:0] n4093;
  reg [5:0] n4094;
  reg n4095;
  reg n4097;
  reg [6:0] n4098;
  reg [7:0] n4099;
  reg n4101;
  reg [3:0] n4102;
  reg [3:0] n4103;
  reg n4104;
  reg n4105;
  reg [20:0] n4106;
  reg n4107;
  reg [24:0] n4108;
  reg [1:0] n4109;
  reg n4110;
  reg [3:0] n4111;
  reg [2:0] n4112;
  reg [3:0] n4113;
  reg [3:0] n4114;
  reg [3:0] n4115;
  reg [3:0] n4117;
  reg n4243;
  reg n4244;
  reg [6:0] n4245;
  reg [7:0] n4246;
  reg [7:0] n4247;
  reg n4248;
  reg n4249;
  reg n4250;
  reg n4251;
  reg [7:0] n4252;
  reg [7:0] n4253;
  reg [3:0] n4254;
  reg [22:0] n4255;
  reg [1:0] n4256;
  reg [3:0] n4257;
  reg [2:0] n4258;
  wire n4259;
  wire [5:0] n4260;
  reg [5:0] n4261;
  reg n4262;
  reg n4263;
  reg [6:0] n4264;
  reg [7:0] n4265;
  reg n4266;
  reg [3:0] n4267;
  reg [3:0] n4268;
  reg n4269;
  reg n4270;
  reg [20:0] n4271;
  reg n4272;
  reg [24:0] n4273;
  reg [1:0] n4274;
  reg n4275;
  reg [3:0] n4276;
  reg [2:0] n4277;
  reg [3:0] n4278;
  reg [3:0] n4279;
  reg [3:0] n4280;
  reg [3:0] n4281;
  wire [15:0] n4284; // mem_rd
  wire [7:0] n4287; // mem_rd
  wire [7:0] n4290; // mem_rd
  wire [87:0] n4291;
  wire [127:0] n4293;
  wire [15:0] n4294;
  wire [7:0] n4295;
  wire [87:0] n4296;
  wire [127:0] n4298;
  wire [15:0] n4299;
  wire [7:0] n4300;
  wire n4301;
  wire n4302;
  wire n4303;
  wire n4304;
  wire n4305;
  wire n4306;
  wire n4307;
  wire n4308;
  wire n4309;
  wire n4310;
  wire n4311;
  wire n4312;
  wire n4313;
  wire n4314;
  wire n4315;
  wire n4316;
  wire [3:0] n4317;
  wire n4318;
  wire n4319;
  wire n4320;
  wire n4321;
  wire n4322;
  wire n4323;
  wire n4324;
  wire n4325;
  wire n4326;
  wire n4327;
  wire n4328;
  wire n4329;
  wire n4330;
  wire n4331;
  wire n4332;
  wire n4333;
  wire [3:0] n4334;
  wire n4335;
  wire n4336;
  wire n4337;
  wire n4338;
  wire n4339;
  wire n4340;
  wire n4341;
  wire n4342;
  wire n4343;
  wire n4344;
  wire n4345;
  wire n4346;
  wire n4347;
  wire n4348;
  wire n4349;
  wire n4350;
  wire [3:0] n4351;
  wire n4352;
  wire n4353;
  wire n4354;
  wire n4355;
  wire n4356;
  wire n4357;
  wire n4358;
  wire n4359;
  wire n4360;
  wire n4361;
  wire n4362;
  wire n4363;
  wire n4364;
  wire n4365;
  wire n4366;
  wire n4367;
  wire [3:0] n4368;
  wire [127:0] n4370;
  wire [15:0] n4371;
  wire [7:0] n4372;
  wire n4373;
  wire n4374;
  wire n4375;
  wire n4376;
  wire n4377;
  wire n4378;
  wire n4379;
  wire n4380;
  wire n4381;
  wire n4382;
  wire n4383;
  wire n4384;
  wire n4385;
  wire n4386;
  wire n4387;
  wire n4388;
  wire [3:0] n4389;
  wire n4390;
  wire n4391;
  wire n4392;
  wire n4393;
  wire n4394;
  wire n4395;
  wire n4396;
  wire n4397;
  wire n4398;
  wire n4399;
  wire n4400;
  wire n4401;
  wire n4402;
  wire n4403;
  wire n4404;
  wire n4405;
  wire [3:0] n4406;
  wire [127:0] n4408;
  wire [15:0] n4409;
  wire [7:0] n4410;
  wire n4411;
  wire n4412;
  wire n4413;
  wire n4414;
  wire n4415;
  wire n4416;
  wire n4417;
  wire n4418;
  wire n4419;
  wire n4420;
  wire n4421;
  wire n4422;
  wire n4423;
  wire n4424;
  wire n4425;
  wire n4426;
  wire n4427;
  wire n4428;
  wire n4429;
  wire n4430;
  wire n4431;
  wire n4432;
  wire n4433;
  wire n4434;
  wire n4435;
  wire n4436;
  wire n4437;
  wire [5:0] n4438;
  assign boot_done = boot_done_i; //(module output)
  assign udp_ack = n4243; //(module output)
  assign i2c_ena = n4244; //(module output)
  assign i2c_addr = n4245; //(module output)
  assign i2c_reg_addr = n4246; //(module output)
  assign i2c_data_wr = n4247; //(module output)
  assign i2c_rd_mode = n4248; //(module output)
  assign i2c_probe = n4249; //(module output)
  assign i2c_fault = n4250; //(module output)
  assign adc_pll_lock = n4251; //(module output)
  assign adc_cfg_ok = cfg_ok_i; //(module output)
  assign dbg_rd_pll = n4252; //(module output)
  assign dbg_rd_sai = n4253; //(module output)
  assign dbg_scan_cnt = found_cnt; //(module output)
  assign dbg_scan_addr = n3482; //(module output)
  assign dbg_scan_mask = n3475; //(module output)
  assign dbg_ot = n3476; //(module output)
  assign dbg_health = n3477; //(module output)
  assign dbg_vfy_mask = n3480; //(module output)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:85:12 */
  assign state = n4254; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:88:12 */
  assign delay_cnt = n4255; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:89:12 */
  assign adc_idx = n4256; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:90:12 */
  assign reg_idx = n4257; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:91:12 */
  assign vfy_idx = n4258; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:104:12 */
  always @*
    vfy_mask = n4261; // (isignal)
  initial
    vfy_mask = 6'b000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:105:12 */
  assign cfg_ok_i = n4262; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:106:12 */
  assign boot_done_i = n4263; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:107:12 */
  assign scan_addr = n4264; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:108:12 */
  assign found_cnt = n4265; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:110:12 */
  assign scanned = n4266; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:115:12 */
  always @*
    try_cnt = n4267; // (isignal)
  initial
    try_cnt = 4'b0000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:116:12 */
  always @*
    adr_mask = n4268; // (isignal)
  initial
    adr_mask = 4'b0000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:120:12 */
  always @*
    scan_bad = n4269; // (isignal)
  initial
    scan_bad = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:182:12 */
  always @*
    srst_pass = n4270; // (isignal)
  initial
    srst_pass = 1'b1;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:199:12 */
  always @*
    settle_cnt = n4271; // (isignal)
  initial
    settle_cnt = 21'b000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:200:12 */
  always @*
    pwup_pass = n4272; // (isignal)
  initial
    pwup_pass = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:203:12 */
  always @*
    poll_cnt = n4273; // (isignal)
  initial
    poll_cnt = 25'b0000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:204:12 */
  always @*
    poll_idx = n4274; // (isignal)
  initial
    poll_idx = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:205:12 */
  always @*
    polling = n4275; // (isignal)
  initial
    polling = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:207:12 */
  always @*
    pll_mask = n4276; // (isignal)
  initial
    pll_mask = 4'b0000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:240:12 */
  always @*
    poll_reg = n4277; // (isignal)
  initial
    poll_reg = 3'b000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:241:12 */
  always @*
    clip_ever = n4278; // (isignal)
  initial
    clip_ever = 4'b0000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:242:12 */
  always @*
    cfg_bad = n4279; // (isignal)
  initial
    cfg_bad = 4'b0000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:248:12 */
  always @*
    pll_lost = n4280; // (isignal)
  initial
    pll_lost = 4'b0000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:251:12 */
  always @*
    ot_ever = n4281; // (isignal)
  initial
    ot_ever = 4'b0000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:466:31 */
  assign n3475 = {pll_mask, adr_mask};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:469:30 */
  assign n3476 = {ot_ever, pll_lost};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:470:30 */
  assign n3477 = {cfg_bad, clip_ever};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:471:31 */
  assign n3479 = {scan_bad, 1'b0};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:471:37 */
  assign n3480 = {n3479, vfy_mask};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:482:18 */
  assign n3487 = ~rst_n;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:538:17 */
  assign n3490 = state == 4'b0000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:547:34 */
  assign n3491 = {9'b0, delay_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:547:34 */
  assign n3493 = $signed(n3491) < $signed(32'b00000000011100100111000011100000);
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:548:48 */
  assign n3494 = {9'b0, delay_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:548:48 */
  assign n3496 = n3494 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:548:38 */
  assign n3497 = n3496[22:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:549:35 */
  assign n3498 = ~scanned;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:549:21 */
  assign n3501 = n3498 ? 4'b0010 : 4'b0101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:547:21 */
  assign n3502 = n3493 ? state : n3501;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:547:21 */
  assign n3503 = n3493 ? n3497 : delay_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:545:17 */
  assign n3505 = state == 4'b0001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:561:17 */
  assign n3507 = state == 4'b0010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:569:21 */
  assign n3509 = i2c_busy ? 4'b0100 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:568:17 */
  assign n3511 = state == 4'b0011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:574:33 */
  assign n3512 = ~i2c_busy;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:575:42 */
  assign n3513 = ~i2c_addr_nack;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:576:52 */
  assign n3515 = found_cnt + 8'b00000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:578:33 */
  assign n3518 = scan_addr == 7'b0010001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:579:33 */
  assign n3521 = scan_addr == 7'b0110001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:580:33 */
  assign n3524 = scan_addr == 7'b1010001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:581:33 */
  assign n3527 = scan_addr == 7'b1110001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:577:29 */
  assign n3528 = {n3527, n3524, n3521, n3518};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:116:12 */
  assign n3529 = adr_mask[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:577:29 */
  always @*
    case (n3528)
      4'b1000: n3530 = n3529;
      4'b0100: n3530 = n3529;
      4'b0010: n3530 = n3529;
      4'b0001: n3530 = 1'b1;
      default: n3530 = n3529;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:116:12 */
  assign n3531 = adr_mask[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:577:29 */
  always @*
    case (n3528)
      4'b1000: n3532 = n3531;
      4'b0100: n3532 = n3531;
      4'b0010: n3532 = 1'b1;
      4'b0001: n3532 = n3531;
      default: n3532 = n3531;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:116:12 */
  assign n3533 = adr_mask[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:577:29 */
  always @*
    case (n3528)
      4'b1000: n3534 = n3533;
      4'b0100: n3534 = 1'b1;
      4'b0010: n3534 = n3533;
      4'b0001: n3534 = n3533;
      default: n3534 = n3533;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:116:12 */
  assign n3535 = adr_mask[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:577:29 */
  always @*
    case (n3528)
      4'b1000: n3536 = 1'b1;
      4'b0100: n3536 = n3535;
      4'b0010: n3536 = n3535;
      4'b0001: n3536 = n3535;
      default: n3536 = n3535;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:591:42 */
  assign n3543 = $unsigned(found_cnt) >= $unsigned(8'b00000100);
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:574:21 */
  assign n3545 = n3570 ? 1'b1 : scan_bad;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:574:21 */
  assign n3546 = n3566 ? n3515 : found_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:575:25 */
  assign n3548 = {n3536, n3534, n3532, n3530};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:574:21 */
  assign n3549 = n3569 ? n3548 : adr_mask;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:575:25 */
  assign n3550 = n3543 & n3513;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:599:38 */
  assign n3552 = scan_addr == 7'b1111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:604:52 */
  assign n3554 = scan_addr + 7'b0000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:574:21 */
  assign n3556 = n3563 ? 1'b0 : n4249;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:599:25 */
  assign n3559 = n3552 ? 4'b0101 : 4'b0010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:599:25 */
  assign n3560 = n3552 ? scan_addr : n3554;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:574:21 */
  assign n3562 = n3568 ? 1'b1 : scanned;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:574:21 */
  assign n3563 = n3552 & n3512;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:574:21 */
  assign n3564 = n3512 ? n3559 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:574:21 */
  assign n3565 = n3512 ? n3560 : scan_addr;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:574:21 */
  assign n3566 = n3513 & n3512;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:574:21 */
  assign n3568 = n3552 & n3512;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:574:21 */
  assign n3569 = n3513 & n3512;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:574:21 */
  assign n3570 = n3550 & n3512;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:573:17 */
  assign n3572 = state == 4'b0100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:614:21 */
  assign n3580 = pwup_pass ? 16'b0000000000000001 : n4284;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:612:21 */
  assign n3582 = srst_pass ? 16'b0000000010000000 : n3580;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:670:41 */
  assign n3584 = n3582[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:670:55 */
  assign n3586 = n3584 == 8'b00000111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:671:52 */
  assign n3593 = {8'b00000111, n4287};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:672:44 */
  assign n3594 = n3582[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:672:58 */
  assign n3596 = n3594 == 8'b00001000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:673:52 */
  assign n3603 = {8'b00001000, n4290};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:672:21 */
  assign n3604 = n3596 ? n3603 : n3582;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:670:21 */
  assign n3605 = n3586 ? n3593 : n3604;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:453:13 */
  assign n3613 = adc_idx == 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:454:13 */
  assign n3616 = adc_idx == 2'b01;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:455:13 */
  assign n3619 = adc_idx == 2'b10;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:456:13 */
  assign n3622 = adc_idx == 2'b11;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:452:9 */
  assign n3624 = {n3622, n3619, n3616, n3613};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:452:9 */
  always @*
    case (n3624)
      4'b1000: n3625 = 7'b1110001;
      4'b0100: n3625 = 7'b1010001;
      4'b0010: n3625 = 7'b0110001;
      4'b0001: n3625 = 7'b0010001;
      default: n3625 = 7'b0000000;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:677:54 */
  assign n3626 = n3605[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:678:54 */
  assign n3627 = n3605[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:609:17 */
  assign n3629 = state == 4'b0101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:685:21 */
  assign n3631 = i2c_busy ? 4'b0111 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:683:17 */
  assign n3633 = state == 4'b0110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:691:33 */
  assign n3634 = ~i2c_busy;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:691:21 */
  assign n3636 = n3660 ? 1'b1 : n4250;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:700:44 */
  assign n3637 = srst_pass | pwup_pass;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:701:39 */
  assign n3639 = reg_idx == 4'b1010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:701:28 */
  assign n3640 = n3637 | n3639;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:703:40 */
  assign n3642 = adc_idx == 2'b11;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:711:52 */
  assign n3644 = adc_idx + 2'b01;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:703:29 */
  assign n3647 = n3642 ? 4'b1000 : 4'b0101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:703:29 */
  assign n3649 = n3642 ? 2'b00 : n3644;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:691:21 */
  assign n3651 = n3664 ? 21'b000000000000000000000 : settle_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:715:48 */
  assign n3653 = reg_idx + 4'b0001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:700:25 */
  assign n3655 = n3640 ? n3647 : 4'b0101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:691:21 */
  assign n3656 = n3662 ? n3649 : adc_idx;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:700:25 */
  assign n3658 = n3640 ? 4'b0000 : n3653;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:700:25 */
  assign n3659 = n3642 & n3640;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:691:21 */
  assign n3660 = i2c_ack_error & n3634;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:691:21 */
  assign n3661 = n3634 ? n3655 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:691:21 */
  assign n3662 = n3640 & n3634;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:691:21 */
  assign n3663 = n3634 ? n3658 : reg_idx;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:691:21 */
  assign n3664 = n3659 & n3634;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:689:17 */
  assign n3666 = state == 4'b0111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:728:56 */
  assign n3667 = {11'b0, settle_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:728:56 */
  assign n3669 = $signed(n3667) < $signed(32'b00000000000000001100001101010000);
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:728:41 */
  assign n3670 = n3669 & srst_pass;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:729:38 */
  assign n3671 = ~srst_pass;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:729:59 */
  assign n3672 = {11'b0, settle_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:729:59 */
  assign n3674 = $signed(n3672) < $signed(32'b00000000000101101110001101100000);
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:729:44 */
  assign n3675 = n3674 & n3671;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:729:24 */
  assign n3676 = n3670 | n3675;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:730:50 */
  assign n3677 = {11'b0, settle_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:730:50 */
  assign n3679 = n3677 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:730:39 */
  assign n3680 = n3679[20:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:737:37 */
  assign n3681 = ~pwup_pass;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:737:21 */
  assign n3684 = n3681 ? 4'b0101 : 4'b1001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:737:21 */
  assign n3686 = n3681 ? 2'b00 : adc_idx;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:737:21 */
  assign n3688 = n3681 ? 4'b1011 : reg_idx;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:737:21 */
  assign n3690 = n3681 ? vfy_idx : 3'b000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:737:21 */
  assign n3692 = n3681 ? 1'b1 : pwup_pass;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:731:21 */
  assign n3694 = srst_pass ? 4'b0101 : n3684;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:731:21 */
  assign n3696 = srst_pass ? 2'b00 : n3686;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:731:21 */
  assign n3698 = srst_pass ? 4'b0000 : n3688;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:731:21 */
  assign n3699 = srst_pass ? vfy_idx : n3690;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:731:21 */
  assign n3701 = srst_pass ? 1'b0 : srst_pass;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:731:21 */
  assign n3702 = srst_pass ? pwup_pass : n3692;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:728:21 */
  assign n3703 = n3676 ? state : n3694;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:728:21 */
  assign n3704 = n3676 ? adc_idx : n3696;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:728:21 */
  assign n3705 = n3676 ? reg_idx : n3698;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:728:21 */
  assign n3706 = n3676 ? vfy_idx : n3699;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:728:21 */
  assign n3707 = n3676 ? srst_pass : n3701;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:728:21 */
  assign n3708 = n3676 ? n3680 : settle_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:728:21 */
  assign n3709 = n3676 ? pwup_pass : n3702;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:720:17 */
  assign n3711 = state == 4'b1000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:453:13 */
  assign n3719 = poll_idx == 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:454:13 */
  assign n3722 = poll_idx == 2'b01;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:455:13 */
  assign n3725 = poll_idx == 2'b10;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:456:13 */
  assign n3728 = poll_idx == 2'b11;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:452:9 */
  assign n3730 = {n3728, n3725, n3722, n3719};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:452:9 */
  always @*
    case (n3730)
      4'b1000: n3731 = 7'b1110001;
      4'b0100: n3731 = 7'b1010001;
      4'b0010: n3731 = 7'b0110001;
      4'b0001: n3731 = 7'b0010001;
      default: n3731 = 7'b0000000;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:757:21 */
  assign n3734 = polling ? n3731 : 7'b0010001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:771:51 */
  assign n3737 = 3'b101 - poll_reg;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:773:50 */
  assign n3743 = 3'b101 - vfy_idx;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:770:21 */
  assign n3747 = polling ? n4295 : n4300;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:753:17 */
  assign n3749 = state == 4'b1001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:779:21 */
  assign n3751 = i2c_busy ? 4'b1011 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:778:17 */
  assign n3753 = state == 4'b1010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:33 */
  assign n3754 = ~i2c_busy;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n3756 = n3961 ? 1'b1 : n4250;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:798:46 */
  assign n3757 = ~i2c_addr_nack;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:799:48 */
  assign n3759 = i2c_data_rd != 8'b11111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:799:32 */
  assign n3760 = n3759 & n3757;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:800:48 */
  assign n3762 = i2c_data_rd != 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:800:32 */
  assign n3763 = n3762 & n3760;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:801:38 */
  assign n3764 = {28'b0, poll_reg};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:86 */
  assign n3767 = i2c_data_rd[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:804:55 */
  assign n3769 = i2c_data_rd[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:804:59 */
  assign n3770 = ~n3769;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:804:65 */
  assign n3771 = boot_done_i & n3770;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:804:41 */
  assign n3776 = n3771 ? n4334 : pll_lost;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:802:37 */
  assign n3778 = n3764 == 31'b0000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:809:55 */
  assign n3783 = i2c_data_rd[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:809:41 */
  assign n3788 = n3783 ? n4351 : ot_ever;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:807:37 */
  assign n3790 = n3764 == 31'b0000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:813:55 */
  assign n3791 = i2c_data_rd[3:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:813:68 */
  assign n3793 = n3791 != 4'b0000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:813:41 */
  assign n3798 = n3793 ? n4368 : clip_ever;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:812:37 */
  assign n3800 = n3764 == 31'b0000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:818:57 */
  assign n3803 = 3'b101 - poll_reg;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:818:44 */
  assign n3806 = i2c_data_rd != n4372;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:817:41 */
  assign n3811 = n3806 ? n4389 : cfg_bad;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:801:33 */
  assign n3812 = {n3800, n3790, n3778};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:801:33 */
  always @*
    case (n3812)
      3'b100: n3813 = pll_mask;
      3'b010: n3813 = pll_mask;
      3'b001: n3813 = n4317;
      default: n3813 = pll_mask;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:801:33 */
  always @*
    case (n3812)
      3'b100: n3814 = n3798;
      3'b010: n3814 = clip_ever;
      3'b001: n3814 = clip_ever;
      default: n3814 = clip_ever;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:801:33 */
  always @*
    case (n3812)
      3'b100: n3815 = cfg_bad;
      3'b010: n3815 = cfg_bad;
      3'b001: n3815 = cfg_bad;
      default: n3815 = n3811;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:801:33 */
  always @*
    case (n3812)
      3'b100: n3816 = pll_lost;
      3'b010: n3816 = pll_lost;
      3'b001: n3816 = n3776;
      default: n3816 = pll_lost;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:801:33 */
  always @*
    case (n3812)
      3'b100: n3818 = ot_ever;
      3'b010: n3818 = n3788;
      3'b001: n3818 = ot_ever;
      default: n3818 = ot_ever;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:822:44 */
  assign n3820 = poll_reg == 3'b000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:822:29 */
  assign n3825 = n3820 ? n4406 : pll_mask;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:798:29 */
  assign n3826 = n3763 ? n3813 : n3825;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n3827 = n3975 ? n3814 : clip_ever;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n3828 = n3976 ? n3815 : cfg_bad;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n3829 = n3977 ? n3816 : pll_lost;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n3831 = n3979 ? n3818 : ot_ever;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:826:41 */
  assign n3833 = poll_idx == 2'b11;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:827:45 */
  assign n3835 = poll_reg == 3'b101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:830:58 */
  assign n3837 = poll_reg + 3'b001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:827:33 */
  assign n3839 = n3835 ? 3'b000 : n3837;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n3840 = n3974 ? n3839 : poll_reg;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:833:53 */
  assign n3842 = poll_idx + 2'b01;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:840:46 */
  assign n3843 = ~i2c_addr_nack;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:841:44 */
  assign n3845 = vfy_idx == 3'b001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:842:53 */
  assign n3847 = i2c_data_rd & 8'b01111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:843:40 */
  assign n3849 = n3847 == 8'b00000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:104:12 */
  assign n3851 = vfy_mask[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:842:37 */
  assign n3852 = n3849 ? 1'b1 : n3851;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:846:47 */
  assign n3854 = vfy_idx == 3'b101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:847:53 */
  assign n3856 = i2c_data_rd & 8'b11111110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:848:40 */
  assign n3858 = n3856 == 8'b11111000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:104:12 */
  assign n3860 = vfy_mask[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:847:37 */
  assign n3861 = n3858 ? 1'b1 : n3860;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:851:62 */
  assign n3864 = 3'b101 - vfy_idx;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:851:51 */
  assign n3867 = i2c_data_rd == n4410;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:851:33 */
  assign n3872 = n3867 ? n4438 : vfy_mask;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:851:33 */
  assign n3873 = n3872[4:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:104:12 */
  assign n3874 = vfy_mask[4:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:846:33 */
  assign n3875 = n3854 ? n3874 : n3873;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:851:33 */
  assign n3876 = n3872[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:846:33 */
  assign n3877 = n3854 ? n3861 : n3876;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:841:33 */
  assign n3878 = {n3877, n3875};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:841:33 */
  assign n3879 = n3878[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:104:12 */
  assign n3880 = vfy_mask[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:841:33 */
  assign n3881 = n3845 ? n3880 : n3879;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:841:33 */
  assign n3882 = n3878[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:841:33 */
  assign n3883 = n3845 ? n3852 : n3882;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:841:33 */
  assign n3884 = n3878[5:2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:104:12 */
  assign n3885 = vfy_mask[5:2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:841:33 */
  assign n3886 = n3845 ? n3885 : n3884;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:840:29 */
  assign n3887 = {n3886, n3883, n3881};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:840:29 */
  assign n3888 = n3843 ? n3887 : vfy_mask;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:856:40 */
  assign n3890 = vfy_idx == 3'b101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:856:29 */
  assign n3891 = n3890 ? i2c_data_rd : n4253;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:862:40 */
  assign n3893 = vfy_idx == 3'b011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:875:48 */
  assign n3895 = i2c_data_rd == 8'b01011011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:862:29 */
  assign n3897 = n3912 ? 1'b1 : cfg_ok_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:878:43 */
  assign n3899 = vfy_idx == 3'b001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:880:48 */
  assign n3901 = i2c_data_rd != 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:880:73 */
  assign n3903 = i2c_data_rd != 8'b11111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:880:57 */
  assign n3904 = n3903 & n3901;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:881:64 */
  assign n3905 = i2c_data_rd[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:880:33 */
  assign n3907 = n3904 ? n3905 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:878:29 */
  assign n3908 = n3899 ? n3907 : n4251;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:878:29 */
  assign n3909 = n3899 ? i2c_data_rd : n4252;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:862:29 */
  assign n3910 = n3893 ? n4251 : n3908;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:862:29 */
  assign n3911 = n3893 ? n4252 : n3909;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:862:29 */
  assign n3912 = n3895 & n3893;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:887:40 */
  assign n3914 = vfy_idx == 3'b101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:889:62 */
  assign n3915 = {28'b0, try_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:889:62 */
  assign n3917 = n3915 == 32'b00000000000000000000000000001000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:889:51 */
  assign n3918 = cfg_ok_i | n3917;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:893:56 */
  assign n3919 = {28'b0, try_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:893:56 */
  assign n3921 = n3919 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:893:48 */
  assign n3922 = n3921[3:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:889:33 */
  assign n3925 = n3918 ? 4'b1100 : 4'b0000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:887:29 */
  assign n3927 = n3936 ? 1'b1 : boot_done_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:889:33 */
  assign n3928 = n3918 ? try_cnt : n3922;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:897:52 */
  assign n3930 = vfy_idx + 3'b001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:887:29 */
  assign n3932 = n3914 ? 1'b0 : n4248;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:887:29 */
  assign n3934 = n3914 ? n3925 : 4'b1001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:887:29 */
  assign n3935 = n3914 ? vfy_idx : n3930;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:887:29 */
  assign n3936 = n3918 & n3914;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:887:29 */
  assign n3937 = n3914 ? n3928 : try_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:788:25 */
  assign n3939 = polling ? 1'b0 : n3932;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:788:25 */
  assign n3940 = polling ? n4251 : n3910;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:788:25 */
  assign n3941 = polling ? n4252 : n3911;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:788:25 */
  assign n3942 = polling ? n4253 : n3891;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:788:25 */
  assign n3944 = polling ? 4'b1100 : n3934;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:788:25 */
  assign n3945 = polling ? vfy_idx : n3935;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:788:25 */
  assign n3946 = polling ? vfy_mask : n3888;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:788:25 */
  assign n3947 = polling ? cfg_ok_i : n3897;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:788:25 */
  assign n3948 = polling ? boot_done_i : n3927;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:788:25 */
  assign n3949 = polling ? try_cnt : n3937;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n3950 = n3971 ? n3842 : poll_idx;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n3952 = n3972 ? 1'b0 : polling;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n3953 = n3973 ? n3826 : pll_mask;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:788:25 */
  assign n3954 = n3833 & polling;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:788:25 */
  assign n3955 = n3763 & polling;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:788:25 */
  assign n3956 = n3763 & polling;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:788:25 */
  assign n3957 = n3763 & polling;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:788:25 */
  assign n3959 = n3763 & polling;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n3960 = n3754 ? n3939 : n4248;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n3961 = i2c_ack_error & n3754;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n3962 = n3754 ? n3940 : n4251;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n3963 = n3754 ? n3941 : n4252;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n3964 = n3754 ? n3942 : n4253;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n3965 = n3754 ? n3944 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n3966 = n3754 ? n3945 : vfy_idx;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n3967 = n3754 ? n3946 : vfy_mask;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n3968 = n3754 ? n3947 : cfg_ok_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n3969 = n3754 ? n3948 : boot_done_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n3970 = n3754 ? n3949 : try_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n3971 = polling & n3754;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n3972 = polling & n3754;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n3973 = polling & n3754;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n3974 = n3954 & n3754;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n3975 = n3955 & n3754;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n3976 = n3956 & n3754;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n3977 = n3957 & n3754;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n3979 = n3959 & n3754;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:783:17 */
  assign n3981 = state == 4'b1011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:916:37 */
  assign n3982 = {7'b0, poll_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:916:37 */
  assign n3984 = n3982 == 32'b00000001011111010111100001000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:922:50 */
  assign n3985 = {7'b0, poll_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:922:50 */
  assign n3987 = n3985 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:922:41 */
  assign n3988 = n3987[24:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:914:21 */
  assign n3990 = n3997 ? 4'b1001 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:914:21 */
  assign n3992 = n3998 ? 3'b001 : vfy_idx;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:916:25 */
  assign n3994 = n3984 ? 25'b0000000000000000000000000 : n3988;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:914:21 */
  assign n3996 = n4000 ? 1'b1 : polling;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:914:21 */
  assign n3997 = n3984 & boot_done_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:914:21 */
  assign n3998 = n3984 & boot_done_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:914:21 */
  assign n3999 = boot_done_i ? n3994 : poll_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:914:21 */
  assign n4000 = n3984 & boot_done_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:908:21 */
  assign n4002 = udp_req ? 4'b1101 : n3990;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:908:21 */
  assign n4003 = udp_req ? vfy_idx : n3992;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:908:21 */
  assign n4004 = udp_req ? poll_cnt : n3999;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:908:21 */
  assign n4005 = udp_req ? polling : n3996;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:906:17 */
  assign n4007 = state == 4'b1100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:453:13 */
  assign n4015 = udp_adc_sel == 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:454:13 */
  assign n4018 = udp_adc_sel == 2'b01;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:455:13 */
  assign n4021 = udp_adc_sel == 2'b10;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:456:13 */
  assign n4024 = udp_adc_sel == 2'b11;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:452:9 */
  assign n4026 = {n4024, n4021, n4018, n4015};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:452:9 */
  always @*
    case (n4026)
      4'b1000: n4027 = 7'b1110001;
      4'b0100: n4027 = 7'b1010001;
      4'b0010: n4027 = 7'b0110001;
      4'b0001: n4027 = 7'b0010001;
      default: n4027 = 7'b0000000;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:933:25 */
  assign n4029 = udp_ch_sel == 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:934:25 */
  assign n4031 = udp_ch_sel == 2'b01;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:935:25 */
  assign n4033 = udp_ch_sel == 2'b10;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:936:25 */
  assign n4035 = udp_ch_sel == 2'b11;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:932:21 */
  assign n4036 = {n4035, n4033, n4031, n4029};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:932:21 */
  always @*
    case (n4036)
      4'b1000: n4042 = 8'b00001101;
      4'b0100: n4042 = 8'b00001100;
      4'b0010: n4042 = 8'b00001011;
      4'b0001: n4042 = 8'b00001010;
      default: n4042 = 8'b00001010;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:926:17 */
  assign n4044 = state == 4'b1101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:944:21 */
  assign n4046 = i2c_busy ? 4'b1111 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:943:17 */
  assign n4048 = state == 4'b1110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:949:33 */
  assign n4049 = ~i2c_busy;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:949:21 */
  assign n4052 = n4049 ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:949:21 */
  assign n4054 = n4049 ? 4'b1100 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:948:17 */
  assign n4056 = state == 4'b1111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  assign n4057 = {n4056, n4048, n4044, n4007, n3981, n3753, n3749, n3711, n3666, n3633, n3629, n3572, n3511, n3507, n3505, n3490};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4059 = n4052;
      16'b0100000000000000: n4059 = 1'b0;
      16'b0010000000000000: n4059 = 1'b0;
      16'b0001000000000000: n4059 = 1'b0;
      16'b0000100000000000: n4059 = 1'b0;
      16'b0000010000000000: n4059 = 1'b0;
      16'b0000001000000000: n4059 = 1'b0;
      16'b0000000100000000: n4059 = 1'b0;
      16'b0000000010000000: n4059 = 1'b0;
      16'b0000000001000000: n4059 = 1'b0;
      16'b0000000000100000: n4059 = 1'b0;
      16'b0000000000010000: n4059 = 1'b0;
      16'b0000000000001000: n4059 = 1'b0;
      16'b0000000000000100: n4059 = 1'b0;
      16'b0000000000000010: n4059 = 1'b0;
      16'b0000000000000001: n4059 = 1'b0;
      default: n4059 = 1'b0;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4066 = 1'b0;
      16'b0100000000000000: n4066 = 1'b0;
      16'b0010000000000000: n4066 = 1'b1;
      16'b0001000000000000: n4066 = 1'b0;
      16'b0000100000000000: n4066 = 1'b0;
      16'b0000010000000000: n4066 = 1'b0;
      16'b0000001000000000: n4066 = 1'b1;
      16'b0000000100000000: n4066 = 1'b0;
      16'b0000000010000000: n4066 = 1'b0;
      16'b0000000001000000: n4066 = 1'b0;
      16'b0000000000100000: n4066 = 1'b1;
      16'b0000000000010000: n4066 = 1'b0;
      16'b0000000000001000: n4066 = 1'b0;
      16'b0000000000000100: n4066 = 1'b1;
      16'b0000000000000010: n4066 = 1'b0;
      16'b0000000000000001: n4066 = 1'b0;
      default: n4066 = 1'b0;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4068 = n4245;
      16'b0100000000000000: n4068 = n4245;
      16'b0010000000000000: n4068 = n4027;
      16'b0001000000000000: n4068 = n4245;
      16'b0000100000000000: n4068 = n4245;
      16'b0000010000000000: n4068 = n4245;
      16'b0000001000000000: n4068 = n3734;
      16'b0000000100000000: n4068 = n4245;
      16'b0000000010000000: n4068 = n4245;
      16'b0000000001000000: n4068 = n4245;
      16'b0000000000100000: n4068 = n3625;
      16'b0000000000010000: n4068 = n4245;
      16'b0000000000001000: n4068 = n4245;
      16'b0000000000000100: n4068 = scan_addr;
      16'b0000000000000010: n4068 = n4245;
      16'b0000000000000001: n4068 = n4245;
      default: n4068 = n4245;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4069 = n4246;
      16'b0100000000000000: n4069 = n4246;
      16'b0010000000000000: n4069 = n4042;
      16'b0001000000000000: n4069 = n4246;
      16'b0000100000000000: n4069 = n4246;
      16'b0000010000000000: n4069 = n4246;
      16'b0000001000000000: n4069 = n3747;
      16'b0000000100000000: n4069 = n4246;
      16'b0000000010000000: n4069 = n4246;
      16'b0000000001000000: n4069 = n4246;
      16'b0000000000100000: n4069 = n3626;
      16'b0000000000010000: n4069 = n4246;
      16'b0000000000001000: n4069 = n4246;
      16'b0000000000000100: n4069 = n4246;
      16'b0000000000000010: n4069 = n4246;
      16'b0000000000000001: n4069 = n4246;
      default: n4069 = n4246;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4070 = n4247;
      16'b0100000000000000: n4070 = n4247;
      16'b0010000000000000: n4070 = udp_gain;
      16'b0001000000000000: n4070 = n4247;
      16'b0000100000000000: n4070 = n4247;
      16'b0000010000000000: n4070 = n4247;
      16'b0000001000000000: n4070 = n4247;
      16'b0000000100000000: n4070 = n4247;
      16'b0000000010000000: n4070 = n4247;
      16'b0000000001000000: n4070 = n4247;
      16'b0000000000100000: n4070 = n3627;
      16'b0000000000010000: n4070 = n4247;
      16'b0000000000001000: n4070 = n4247;
      16'b0000000000000100: n4070 = n4247;
      16'b0000000000000010: n4070 = n4247;
      16'b0000000000000001: n4070 = n4247;
      default: n4070 = n4247;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4073 = n4248;
      16'b0100000000000000: n4073 = n4248;
      16'b0010000000000000: n4073 = n4248;
      16'b0001000000000000: n4073 = n4248;
      16'b0000100000000000: n4073 = n3960;
      16'b0000010000000000: n4073 = n4248;
      16'b0000001000000000: n4073 = 1'b1;
      16'b0000000100000000: n4073 = n4248;
      16'b0000000010000000: n4073 = n4248;
      16'b0000000001000000: n4073 = n4248;
      16'b0000000000100000: n4073 = n4248;
      16'b0000000000010000: n4073 = n4248;
      16'b0000000000001000: n4073 = n4248;
      16'b0000000000000100: n4073 = 1'b0;
      16'b0000000000000010: n4073 = n4248;
      16'b0000000000000001: n4073 = n4248;
      default: n4073 = n4248;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4075 = n4249;
      16'b0100000000000000: n4075 = n4249;
      16'b0010000000000000: n4075 = n4249;
      16'b0001000000000000: n4075 = n4249;
      16'b0000100000000000: n4075 = n4249;
      16'b0000010000000000: n4075 = n4249;
      16'b0000001000000000: n4075 = n4249;
      16'b0000000100000000: n4075 = n4249;
      16'b0000000010000000: n4075 = n4249;
      16'b0000000001000000: n4075 = n4249;
      16'b0000000000100000: n4075 = n4249;
      16'b0000000000010000: n4075 = n3556;
      16'b0000000000001000: n4075 = n4249;
      16'b0000000000000100: n4075 = 1'b1;
      16'b0000000000000010: n4075 = n4249;
      16'b0000000000000001: n4075 = n4249;
      default: n4075 = n4249;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4076 = n4250;
      16'b0100000000000000: n4076 = n4250;
      16'b0010000000000000: n4076 = n4250;
      16'b0001000000000000: n4076 = n4250;
      16'b0000100000000000: n4076 = n3756;
      16'b0000010000000000: n4076 = n4250;
      16'b0000001000000000: n4076 = n4250;
      16'b0000000100000000: n4076 = n4250;
      16'b0000000010000000: n4076 = n3636;
      16'b0000000001000000: n4076 = n4250;
      16'b0000000000100000: n4076 = n4250;
      16'b0000000000010000: n4076 = n4250;
      16'b0000000000001000: n4076 = n4250;
      16'b0000000000000100: n4076 = n4250;
      16'b0000000000000010: n4076 = n4250;
      16'b0000000000000001: n4076 = n4250;
      default: n4076 = n4250;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4077 = n4251;
      16'b0100000000000000: n4077 = n4251;
      16'b0010000000000000: n4077 = n4251;
      16'b0001000000000000: n4077 = n4251;
      16'b0000100000000000: n4077 = n3962;
      16'b0000010000000000: n4077 = n4251;
      16'b0000001000000000: n4077 = n4251;
      16'b0000000100000000: n4077 = n4251;
      16'b0000000010000000: n4077 = n4251;
      16'b0000000001000000: n4077 = n4251;
      16'b0000000000100000: n4077 = n4251;
      16'b0000000000010000: n4077 = n4251;
      16'b0000000000001000: n4077 = n4251;
      16'b0000000000000100: n4077 = n4251;
      16'b0000000000000010: n4077 = n4251;
      16'b0000000000000001: n4077 = n4251;
      default: n4077 = n4251;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4078 = n4252;
      16'b0100000000000000: n4078 = n4252;
      16'b0010000000000000: n4078 = n4252;
      16'b0001000000000000: n4078 = n4252;
      16'b0000100000000000: n4078 = n3963;
      16'b0000010000000000: n4078 = n4252;
      16'b0000001000000000: n4078 = n4252;
      16'b0000000100000000: n4078 = n4252;
      16'b0000000010000000: n4078 = n4252;
      16'b0000000001000000: n4078 = n4252;
      16'b0000000000100000: n4078 = n4252;
      16'b0000000000010000: n4078 = n4252;
      16'b0000000000001000: n4078 = n4252;
      16'b0000000000000100: n4078 = n4252;
      16'b0000000000000010: n4078 = n4252;
      16'b0000000000000001: n4078 = n4252;
      default: n4078 = n4252;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4079 = n4253;
      16'b0100000000000000: n4079 = n4253;
      16'b0010000000000000: n4079 = n4253;
      16'b0001000000000000: n4079 = n4253;
      16'b0000100000000000: n4079 = n3964;
      16'b0000010000000000: n4079 = n4253;
      16'b0000001000000000: n4079 = n4253;
      16'b0000000100000000: n4079 = n4253;
      16'b0000000010000000: n4079 = n4253;
      16'b0000000001000000: n4079 = n4253;
      16'b0000000000100000: n4079 = n4253;
      16'b0000000000010000: n4079 = n4253;
      16'b0000000000001000: n4079 = n4253;
      16'b0000000000000100: n4079 = n4253;
      16'b0000000000000010: n4079 = n4253;
      16'b0000000000000001: n4079 = n4253;
      default: n4079 = n4253;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4086 = n4054;
      16'b0100000000000000: n4086 = n4046;
      16'b0010000000000000: n4086 = 4'b1110;
      16'b0001000000000000: n4086 = n4002;
      16'b0000100000000000: n4086 = n3965;
      16'b0000010000000000: n4086 = n3751;
      16'b0000001000000000: n4086 = 4'b1010;
      16'b0000000100000000: n4086 = n3703;
      16'b0000000010000000: n4086 = n3661;
      16'b0000000001000000: n4086 = n3631;
      16'b0000000000100000: n4086 = 4'b0110;
      16'b0000000000010000: n4086 = n3564;
      16'b0000000000001000: n4086 = n3509;
      16'b0000000000000100: n4086 = 4'b0011;
      16'b0000000000000010: n4086 = n3502;
      16'b0000000000000001: n4086 = 4'b0001;
      default: n4086 = 4'b0000;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4088 = delay_cnt;
      16'b0100000000000000: n4088 = delay_cnt;
      16'b0010000000000000: n4088 = delay_cnt;
      16'b0001000000000000: n4088 = delay_cnt;
      16'b0000100000000000: n4088 = delay_cnt;
      16'b0000010000000000: n4088 = delay_cnt;
      16'b0000001000000000: n4088 = delay_cnt;
      16'b0000000100000000: n4088 = delay_cnt;
      16'b0000000010000000: n4088 = delay_cnt;
      16'b0000000001000000: n4088 = delay_cnt;
      16'b0000000000100000: n4088 = delay_cnt;
      16'b0000000000010000: n4088 = delay_cnt;
      16'b0000000000001000: n4088 = delay_cnt;
      16'b0000000000000100: n4088 = delay_cnt;
      16'b0000000000000010: n4088 = n3503;
      16'b0000000000000001: n4088 = 23'b00000000000000000000000;
      default: n4088 = delay_cnt;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4090 = adc_idx;
      16'b0100000000000000: n4090 = adc_idx;
      16'b0010000000000000: n4090 = adc_idx;
      16'b0001000000000000: n4090 = adc_idx;
      16'b0000100000000000: n4090 = adc_idx;
      16'b0000010000000000: n4090 = adc_idx;
      16'b0000001000000000: n4090 = adc_idx;
      16'b0000000100000000: n4090 = n3704;
      16'b0000000010000000: n4090 = n3656;
      16'b0000000001000000: n4090 = adc_idx;
      16'b0000000000100000: n4090 = adc_idx;
      16'b0000000000010000: n4090 = adc_idx;
      16'b0000000000001000: n4090 = adc_idx;
      16'b0000000000000100: n4090 = adc_idx;
      16'b0000000000000010: n4090 = adc_idx;
      16'b0000000000000001: n4090 = 2'b00;
      default: n4090 = adc_idx;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4092 = reg_idx;
      16'b0100000000000000: n4092 = reg_idx;
      16'b0010000000000000: n4092 = reg_idx;
      16'b0001000000000000: n4092 = reg_idx;
      16'b0000100000000000: n4092 = reg_idx;
      16'b0000010000000000: n4092 = reg_idx;
      16'b0000001000000000: n4092 = reg_idx;
      16'b0000000100000000: n4092 = n3705;
      16'b0000000010000000: n4092 = n3663;
      16'b0000000001000000: n4092 = reg_idx;
      16'b0000000000100000: n4092 = reg_idx;
      16'b0000000000010000: n4092 = reg_idx;
      16'b0000000000001000: n4092 = reg_idx;
      16'b0000000000000100: n4092 = reg_idx;
      16'b0000000000000010: n4092 = reg_idx;
      16'b0000000000000001: n4092 = 4'b0000;
      default: n4092 = reg_idx;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4093 = vfy_idx;
      16'b0100000000000000: n4093 = vfy_idx;
      16'b0010000000000000: n4093 = vfy_idx;
      16'b0001000000000000: n4093 = n4003;
      16'b0000100000000000: n4093 = n3966;
      16'b0000010000000000: n4093 = vfy_idx;
      16'b0000001000000000: n4093 = vfy_idx;
      16'b0000000100000000: n4093 = n3706;
      16'b0000000010000000: n4093 = vfy_idx;
      16'b0000000001000000: n4093 = vfy_idx;
      16'b0000000000100000: n4093 = vfy_idx;
      16'b0000000000010000: n4093 = vfy_idx;
      16'b0000000000001000: n4093 = vfy_idx;
      16'b0000000000000100: n4093 = vfy_idx;
      16'b0000000000000010: n4093 = vfy_idx;
      16'b0000000000000001: n4093 = vfy_idx;
      default: n4093 = vfy_idx;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4094 = vfy_mask;
      16'b0100000000000000: n4094 = vfy_mask;
      16'b0010000000000000: n4094 = vfy_mask;
      16'b0001000000000000: n4094 = vfy_mask;
      16'b0000100000000000: n4094 = n3967;
      16'b0000010000000000: n4094 = vfy_mask;
      16'b0000001000000000: n4094 = vfy_mask;
      16'b0000000100000000: n4094 = vfy_mask;
      16'b0000000010000000: n4094 = vfy_mask;
      16'b0000000001000000: n4094 = vfy_mask;
      16'b0000000000100000: n4094 = vfy_mask;
      16'b0000000000010000: n4094 = vfy_mask;
      16'b0000000000001000: n4094 = vfy_mask;
      16'b0000000000000100: n4094 = vfy_mask;
      16'b0000000000000010: n4094 = vfy_mask;
      16'b0000000000000001: n4094 = vfy_mask;
      default: n4094 = vfy_mask;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4095 = cfg_ok_i;
      16'b0100000000000000: n4095 = cfg_ok_i;
      16'b0010000000000000: n4095 = cfg_ok_i;
      16'b0001000000000000: n4095 = cfg_ok_i;
      16'b0000100000000000: n4095 = n3968;
      16'b0000010000000000: n4095 = cfg_ok_i;
      16'b0000001000000000: n4095 = cfg_ok_i;
      16'b0000000100000000: n4095 = cfg_ok_i;
      16'b0000000010000000: n4095 = cfg_ok_i;
      16'b0000000001000000: n4095 = cfg_ok_i;
      16'b0000000000100000: n4095 = cfg_ok_i;
      16'b0000000000010000: n4095 = cfg_ok_i;
      16'b0000000000001000: n4095 = cfg_ok_i;
      16'b0000000000000100: n4095 = cfg_ok_i;
      16'b0000000000000010: n4095 = cfg_ok_i;
      16'b0000000000000001: n4095 = cfg_ok_i;
      default: n4095 = cfg_ok_i;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4097 = boot_done_i;
      16'b0100000000000000: n4097 = boot_done_i;
      16'b0010000000000000: n4097 = boot_done_i;
      16'b0001000000000000: n4097 = boot_done_i;
      16'b0000100000000000: n4097 = n3969;
      16'b0000010000000000: n4097 = boot_done_i;
      16'b0000001000000000: n4097 = boot_done_i;
      16'b0000000100000000: n4097 = boot_done_i;
      16'b0000000010000000: n4097 = boot_done_i;
      16'b0000000001000000: n4097 = boot_done_i;
      16'b0000000000100000: n4097 = boot_done_i;
      16'b0000000000010000: n4097 = boot_done_i;
      16'b0000000000001000: n4097 = boot_done_i;
      16'b0000000000000100: n4097 = boot_done_i;
      16'b0000000000000010: n4097 = boot_done_i;
      16'b0000000000000001: n4097 = 1'b0;
      default: n4097 = boot_done_i;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4098 = scan_addr;
      16'b0100000000000000: n4098 = scan_addr;
      16'b0010000000000000: n4098 = scan_addr;
      16'b0001000000000000: n4098 = scan_addr;
      16'b0000100000000000: n4098 = scan_addr;
      16'b0000010000000000: n4098 = scan_addr;
      16'b0000001000000000: n4098 = scan_addr;
      16'b0000000100000000: n4098 = scan_addr;
      16'b0000000010000000: n4098 = scan_addr;
      16'b0000000001000000: n4098 = scan_addr;
      16'b0000000000100000: n4098 = scan_addr;
      16'b0000000000010000: n4098 = n3565;
      16'b0000000000001000: n4098 = scan_addr;
      16'b0000000000000100: n4098 = scan_addr;
      16'b0000000000000010: n4098 = scan_addr;
      16'b0000000000000001: n4098 = scan_addr;
      default: n4098 = scan_addr;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4099 = found_cnt;
      16'b0100000000000000: n4099 = found_cnt;
      16'b0010000000000000: n4099 = found_cnt;
      16'b0001000000000000: n4099 = found_cnt;
      16'b0000100000000000: n4099 = found_cnt;
      16'b0000010000000000: n4099 = found_cnt;
      16'b0000001000000000: n4099 = found_cnt;
      16'b0000000100000000: n4099 = found_cnt;
      16'b0000000010000000: n4099 = found_cnt;
      16'b0000000001000000: n4099 = found_cnt;
      16'b0000000000100000: n4099 = found_cnt;
      16'b0000000000010000: n4099 = n3546;
      16'b0000000000001000: n4099 = found_cnt;
      16'b0000000000000100: n4099 = found_cnt;
      16'b0000000000000010: n4099 = found_cnt;
      16'b0000000000000001: n4099 = found_cnt;
      default: n4099 = found_cnt;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4101 = scanned;
      16'b0100000000000000: n4101 = scanned;
      16'b0010000000000000: n4101 = scanned;
      16'b0001000000000000: n4101 = scanned;
      16'b0000100000000000: n4101 = scanned;
      16'b0000010000000000: n4101 = scanned;
      16'b0000001000000000: n4101 = scanned;
      16'b0000000100000000: n4101 = scanned;
      16'b0000000010000000: n4101 = scanned;
      16'b0000000001000000: n4101 = scanned;
      16'b0000000000100000: n4101 = scanned;
      16'b0000000000010000: n4101 = n3562;
      16'b0000000000001000: n4101 = scanned;
      16'b0000000000000100: n4101 = scanned;
      16'b0000000000000010: n4101 = scanned;
      16'b0000000000000001: n4101 = scanned;
      default: n4101 = scanned;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4102 = try_cnt;
      16'b0100000000000000: n4102 = try_cnt;
      16'b0010000000000000: n4102 = try_cnt;
      16'b0001000000000000: n4102 = try_cnt;
      16'b0000100000000000: n4102 = n3970;
      16'b0000010000000000: n4102 = try_cnt;
      16'b0000001000000000: n4102 = try_cnt;
      16'b0000000100000000: n4102 = try_cnt;
      16'b0000000010000000: n4102 = try_cnt;
      16'b0000000001000000: n4102 = try_cnt;
      16'b0000000000100000: n4102 = try_cnt;
      16'b0000000000010000: n4102 = try_cnt;
      16'b0000000000001000: n4102 = try_cnt;
      16'b0000000000000100: n4102 = try_cnt;
      16'b0000000000000010: n4102 = try_cnt;
      16'b0000000000000001: n4102 = try_cnt;
      default: n4102 = try_cnt;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4103 = adr_mask;
      16'b0100000000000000: n4103 = adr_mask;
      16'b0010000000000000: n4103 = adr_mask;
      16'b0001000000000000: n4103 = adr_mask;
      16'b0000100000000000: n4103 = adr_mask;
      16'b0000010000000000: n4103 = adr_mask;
      16'b0000001000000000: n4103 = adr_mask;
      16'b0000000100000000: n4103 = adr_mask;
      16'b0000000010000000: n4103 = adr_mask;
      16'b0000000001000000: n4103 = adr_mask;
      16'b0000000000100000: n4103 = adr_mask;
      16'b0000000000010000: n4103 = n3549;
      16'b0000000000001000: n4103 = adr_mask;
      16'b0000000000000100: n4103 = adr_mask;
      16'b0000000000000010: n4103 = adr_mask;
      16'b0000000000000001: n4103 = adr_mask;
      default: n4103 = adr_mask;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4104 = scan_bad;
      16'b0100000000000000: n4104 = scan_bad;
      16'b0010000000000000: n4104 = scan_bad;
      16'b0001000000000000: n4104 = scan_bad;
      16'b0000100000000000: n4104 = scan_bad;
      16'b0000010000000000: n4104 = scan_bad;
      16'b0000001000000000: n4104 = scan_bad;
      16'b0000000100000000: n4104 = scan_bad;
      16'b0000000010000000: n4104 = scan_bad;
      16'b0000000001000000: n4104 = scan_bad;
      16'b0000000000100000: n4104 = scan_bad;
      16'b0000000000010000: n4104 = n3545;
      16'b0000000000001000: n4104 = scan_bad;
      16'b0000000000000100: n4104 = scan_bad;
      16'b0000000000000010: n4104 = scan_bad;
      16'b0000000000000001: n4104 = scan_bad;
      default: n4104 = scan_bad;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4105 = srst_pass;
      16'b0100000000000000: n4105 = srst_pass;
      16'b0010000000000000: n4105 = srst_pass;
      16'b0001000000000000: n4105 = srst_pass;
      16'b0000100000000000: n4105 = srst_pass;
      16'b0000010000000000: n4105 = srst_pass;
      16'b0000001000000000: n4105 = srst_pass;
      16'b0000000100000000: n4105 = n3707;
      16'b0000000010000000: n4105 = srst_pass;
      16'b0000000001000000: n4105 = srst_pass;
      16'b0000000000100000: n4105 = srst_pass;
      16'b0000000000010000: n4105 = srst_pass;
      16'b0000000000001000: n4105 = srst_pass;
      16'b0000000000000100: n4105 = srst_pass;
      16'b0000000000000010: n4105 = srst_pass;
      16'b0000000000000001: n4105 = srst_pass;
      default: n4105 = srst_pass;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4106 = settle_cnt;
      16'b0100000000000000: n4106 = settle_cnt;
      16'b0010000000000000: n4106 = settle_cnt;
      16'b0001000000000000: n4106 = settle_cnt;
      16'b0000100000000000: n4106 = settle_cnt;
      16'b0000010000000000: n4106 = settle_cnt;
      16'b0000001000000000: n4106 = settle_cnt;
      16'b0000000100000000: n4106 = n3708;
      16'b0000000010000000: n4106 = n3651;
      16'b0000000001000000: n4106 = settle_cnt;
      16'b0000000000100000: n4106 = settle_cnt;
      16'b0000000000010000: n4106 = settle_cnt;
      16'b0000000000001000: n4106 = settle_cnt;
      16'b0000000000000100: n4106 = settle_cnt;
      16'b0000000000000010: n4106 = settle_cnt;
      16'b0000000000000001: n4106 = settle_cnt;
      default: n4106 = settle_cnt;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4107 = pwup_pass;
      16'b0100000000000000: n4107 = pwup_pass;
      16'b0010000000000000: n4107 = pwup_pass;
      16'b0001000000000000: n4107 = pwup_pass;
      16'b0000100000000000: n4107 = pwup_pass;
      16'b0000010000000000: n4107 = pwup_pass;
      16'b0000001000000000: n4107 = pwup_pass;
      16'b0000000100000000: n4107 = n3709;
      16'b0000000010000000: n4107 = pwup_pass;
      16'b0000000001000000: n4107 = pwup_pass;
      16'b0000000000100000: n4107 = pwup_pass;
      16'b0000000000010000: n4107 = pwup_pass;
      16'b0000000000001000: n4107 = pwup_pass;
      16'b0000000000000100: n4107 = pwup_pass;
      16'b0000000000000010: n4107 = pwup_pass;
      16'b0000000000000001: n4107 = pwup_pass;
      default: n4107 = pwup_pass;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4108 = poll_cnt;
      16'b0100000000000000: n4108 = poll_cnt;
      16'b0010000000000000: n4108 = poll_cnt;
      16'b0001000000000000: n4108 = n4004;
      16'b0000100000000000: n4108 = poll_cnt;
      16'b0000010000000000: n4108 = poll_cnt;
      16'b0000001000000000: n4108 = poll_cnt;
      16'b0000000100000000: n4108 = poll_cnt;
      16'b0000000010000000: n4108 = poll_cnt;
      16'b0000000001000000: n4108 = poll_cnt;
      16'b0000000000100000: n4108 = poll_cnt;
      16'b0000000000010000: n4108 = poll_cnt;
      16'b0000000000001000: n4108 = poll_cnt;
      16'b0000000000000100: n4108 = poll_cnt;
      16'b0000000000000010: n4108 = poll_cnt;
      16'b0000000000000001: n4108 = poll_cnt;
      default: n4108 = poll_cnt;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4109 = poll_idx;
      16'b0100000000000000: n4109 = poll_idx;
      16'b0010000000000000: n4109 = poll_idx;
      16'b0001000000000000: n4109 = poll_idx;
      16'b0000100000000000: n4109 = n3950;
      16'b0000010000000000: n4109 = poll_idx;
      16'b0000001000000000: n4109 = poll_idx;
      16'b0000000100000000: n4109 = poll_idx;
      16'b0000000010000000: n4109 = poll_idx;
      16'b0000000001000000: n4109 = poll_idx;
      16'b0000000000100000: n4109 = poll_idx;
      16'b0000000000010000: n4109 = poll_idx;
      16'b0000000000001000: n4109 = poll_idx;
      16'b0000000000000100: n4109 = poll_idx;
      16'b0000000000000010: n4109 = poll_idx;
      16'b0000000000000001: n4109 = poll_idx;
      default: n4109 = poll_idx;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4110 = polling;
      16'b0100000000000000: n4110 = polling;
      16'b0010000000000000: n4110 = polling;
      16'b0001000000000000: n4110 = n4005;
      16'b0000100000000000: n4110 = n3952;
      16'b0000010000000000: n4110 = polling;
      16'b0000001000000000: n4110 = polling;
      16'b0000000100000000: n4110 = polling;
      16'b0000000010000000: n4110 = polling;
      16'b0000000001000000: n4110 = polling;
      16'b0000000000100000: n4110 = polling;
      16'b0000000000010000: n4110 = polling;
      16'b0000000000001000: n4110 = polling;
      16'b0000000000000100: n4110 = polling;
      16'b0000000000000010: n4110 = polling;
      16'b0000000000000001: n4110 = polling;
      default: n4110 = polling;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4111 = pll_mask;
      16'b0100000000000000: n4111 = pll_mask;
      16'b0010000000000000: n4111 = pll_mask;
      16'b0001000000000000: n4111 = pll_mask;
      16'b0000100000000000: n4111 = n3953;
      16'b0000010000000000: n4111 = pll_mask;
      16'b0000001000000000: n4111 = pll_mask;
      16'b0000000100000000: n4111 = pll_mask;
      16'b0000000010000000: n4111 = pll_mask;
      16'b0000000001000000: n4111 = pll_mask;
      16'b0000000000100000: n4111 = pll_mask;
      16'b0000000000010000: n4111 = pll_mask;
      16'b0000000000001000: n4111 = pll_mask;
      16'b0000000000000100: n4111 = pll_mask;
      16'b0000000000000010: n4111 = pll_mask;
      16'b0000000000000001: n4111 = pll_mask;
      default: n4111 = pll_mask;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4112 = poll_reg;
      16'b0100000000000000: n4112 = poll_reg;
      16'b0010000000000000: n4112 = poll_reg;
      16'b0001000000000000: n4112 = poll_reg;
      16'b0000100000000000: n4112 = n3840;
      16'b0000010000000000: n4112 = poll_reg;
      16'b0000001000000000: n4112 = poll_reg;
      16'b0000000100000000: n4112 = poll_reg;
      16'b0000000010000000: n4112 = poll_reg;
      16'b0000000001000000: n4112 = poll_reg;
      16'b0000000000100000: n4112 = poll_reg;
      16'b0000000000010000: n4112 = poll_reg;
      16'b0000000000001000: n4112 = poll_reg;
      16'b0000000000000100: n4112 = poll_reg;
      16'b0000000000000010: n4112 = poll_reg;
      16'b0000000000000001: n4112 = poll_reg;
      default: n4112 = poll_reg;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4113 = clip_ever;
      16'b0100000000000000: n4113 = clip_ever;
      16'b0010000000000000: n4113 = clip_ever;
      16'b0001000000000000: n4113 = clip_ever;
      16'b0000100000000000: n4113 = n3827;
      16'b0000010000000000: n4113 = clip_ever;
      16'b0000001000000000: n4113 = clip_ever;
      16'b0000000100000000: n4113 = clip_ever;
      16'b0000000010000000: n4113 = clip_ever;
      16'b0000000001000000: n4113 = clip_ever;
      16'b0000000000100000: n4113 = clip_ever;
      16'b0000000000010000: n4113 = clip_ever;
      16'b0000000000001000: n4113 = clip_ever;
      16'b0000000000000100: n4113 = clip_ever;
      16'b0000000000000010: n4113 = clip_ever;
      16'b0000000000000001: n4113 = clip_ever;
      default: n4113 = clip_ever;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4114 = cfg_bad;
      16'b0100000000000000: n4114 = cfg_bad;
      16'b0010000000000000: n4114 = cfg_bad;
      16'b0001000000000000: n4114 = cfg_bad;
      16'b0000100000000000: n4114 = n3828;
      16'b0000010000000000: n4114 = cfg_bad;
      16'b0000001000000000: n4114 = cfg_bad;
      16'b0000000100000000: n4114 = cfg_bad;
      16'b0000000010000000: n4114 = cfg_bad;
      16'b0000000001000000: n4114 = cfg_bad;
      16'b0000000000100000: n4114 = cfg_bad;
      16'b0000000000010000: n4114 = cfg_bad;
      16'b0000000000001000: n4114 = cfg_bad;
      16'b0000000000000100: n4114 = cfg_bad;
      16'b0000000000000010: n4114 = cfg_bad;
      16'b0000000000000001: n4114 = cfg_bad;
      default: n4114 = cfg_bad;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4115 = pll_lost;
      16'b0100000000000000: n4115 = pll_lost;
      16'b0010000000000000: n4115 = pll_lost;
      16'b0001000000000000: n4115 = pll_lost;
      16'b0000100000000000: n4115 = n3829;
      16'b0000010000000000: n4115 = pll_lost;
      16'b0000001000000000: n4115 = pll_lost;
      16'b0000000100000000: n4115 = pll_lost;
      16'b0000000010000000: n4115 = pll_lost;
      16'b0000000001000000: n4115 = pll_lost;
      16'b0000000000100000: n4115 = pll_lost;
      16'b0000000000010000: n4115 = pll_lost;
      16'b0000000000001000: n4115 = pll_lost;
      16'b0000000000000100: n4115 = pll_lost;
      16'b0000000000000010: n4115 = pll_lost;
      16'b0000000000000001: n4115 = pll_lost;
      default: n4115 = pll_lost;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n4057)
      16'b1000000000000000: n4117 = ot_ever;
      16'b0100000000000000: n4117 = ot_ever;
      16'b0010000000000000: n4117 = ot_ever;
      16'b0001000000000000: n4117 = ot_ever;
      16'b0000100000000000: n4117 = n3831;
      16'b0000010000000000: n4117 = ot_ever;
      16'b0000001000000000: n4117 = ot_ever;
      16'b0000000100000000: n4117 = ot_ever;
      16'b0000000010000000: n4117 = ot_ever;
      16'b0000000001000000: n4117 = ot_ever;
      16'b0000000000100000: n4117 = ot_ever;
      16'b0000000000010000: n4117 = ot_ever;
      16'b0000000000001000: n4117 = ot_ever;
      16'b0000000000000100: n4117 = ot_ever;
      16'b0000000000000010: n4117 = ot_ever;
      16'b0000000000000001: n4117 = ot_ever;
      default: n4117 = ot_ever;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4243 <= 1'b0;
    else
      n4243 <= n4059;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4244 <= 1'b0;
    else
      n4244 <= n4066;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4245 <= 7'b0000000;
    else
      n4245 <= n4068;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4246 <= 8'b00000000;
    else
      n4246 <= n4069;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4247 <= 8'b00000000;
    else
      n4247 <= n4070;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4248 <= 1'b0;
    else
      n4248 <= n4073;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4249 <= 1'b0;
    else
      n4249 <= n4075;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4250 <= 1'b0;
    else
      n4250 <= n4076;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4251 <= 1'b0;
    else
      n4251 <= n4077;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4252 <= 8'b00000000;
    else
      n4252 <= n4078;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4253 <= 8'b00000000;
    else
      n4253 <= n4079;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4254 <= 4'b0000;
    else
      n4254 <= n4086;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4255 <= 23'b00000000000000000000000;
    else
      n4255 <= n4088;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4256 <= 2'b00;
    else
      n4256 <= n4090;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4257 <= 4'b0000;
    else
      n4257 <= n4092;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4258 <= 3'b000;
    else
      n4258 <= n4093;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:104:12 */
  assign n4259 = ~n3487;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  assign n4260 = n4259 ? n4094 : vfy_mask;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk)
    n4261 <= n4260;
  initial
    n4261 = 6'b000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4262 <= 1'b0;
    else
      n4262 <= n4095;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4263 <= 1'b0;
    else
      n4263 <= n4097;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4264 <= 7'b0000000;
    else
      n4264 <= n4098;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4265 <= 8'b00000000;
    else
      n4265 <= n4099;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4266 <= 1'b0;
    else
      n4266 <= n4101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4267 <= 4'b0000;
    else
      n4267 <= n4102;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4268 <= 4'b0000;
    else
      n4268 <= n4103;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4269 <= 1'b0;
    else
      n4269 <= n4104;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4270 <= 1'b1;
    else
      n4270 <= n4105;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4271 <= 21'b000000000000000000000;
    else
      n4271 <= n4106;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4272 <= 1'b0;
    else
      n4272 <= n4107;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4273 <= 25'b0000000000000000000000000;
    else
      n4273 <= n4108;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4274 <= 2'b00;
    else
      n4274 <= n4109;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4275 <= 1'b0;
    else
      n4275 <= n4110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4276 <= 4'b0000;
    else
      n4276 <= n4111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4277 <= 3'b000;
    else
      n4277 <= n4112;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4278 <= 4'b0000;
    else
      n4278 <= n4113;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4279 <= 4'b0000;
    else
      n4279 <= n4114;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4280 <= 4'b0000;
    else
      n4280 <= n4115;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n3487)
    if (n3487)
      n4281 <= 4'b0000;
    else
      n4281 <= n4117;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:611:51 */
  reg [15:0] n4282[11:0] ; // memory
  initial begin
    n4282[11] = 16'b0000000000000001;
    n4282[10] = 16'b0000110110100000;
    n4282[9] = 16'b0000110010100000;
    n4282[8] = 16'b0000101110100000;
    n4282[7] = 16'b0000101010100000;
    n4282[6] = 16'b0000010000111111;
    n4282[5] = 16'b0000100111111000;
    n4282[4] = 16'b0000100000110010;
    n4282[3] = 16'b0000011100010000;
    n4282[2] = 16'b0000011000001000;
    n4282[1] = 16'b0000010101011011;
    n4282[0] = 16'b0000000100000011;
    end
  assign n4284 = n4282[reg_idx];
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:611:51 */
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:671:68 */
  reg [7:0] n4285[3:0] ; // memory
  initial begin
    n4285[3] = 8'b01010100;
    n4285[2] = 8'b00010000;
    n4285[1] = 8'b01010100;
    n4285[0] = 8'b00010000;
    end
  assign n4287 = n4285[adc_idx];
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:671:68 */
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:673:68 */
  reg [7:0] n4288[3:0] ; // memory
  initial begin
    n4288[3] = 8'b01110110;
    n4288[2] = 8'b00110010;
    n4288[1] = 8'b01110110;
    n4288[0] = 8'b00110010;
    end
  assign n4290 = n4288[adc_idx];
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:673:68 */
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:771:72 */
  assign n4291 = n3739[95:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:771:51 */
  assign n4293 = {40'bX, n4291};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:771:51 */
  assign n4294 = n4293[n3737 * 16 +: 16]; //(Bmux)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:771:72 */
  assign n4295 = n4294[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:773:70 */
  assign n4296 = n3745[95:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:773:50 */
  assign n4298 = {40'bX, n4296};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:773:50 */
  assign n4299 = n4298[n3743 * 16 +: 16]; //(Bmux)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:773:70 */
  assign n4300 = n4299[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n4301 = poll_idx[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n4302 = ~n4301;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n4303 = poll_idx[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n4304 = ~n4303;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n4305 = n4302 & n4304;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n4306 = n4302 & n4303;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n4307 = n4301 & n4304;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n4308 = n4301 & n4303;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n4309 = pll_mask[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n4310 = n4305 ? n3767 : n4309;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n4311 = pll_mask[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n4312 = n4306 ? n3767 : n4311;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n4313 = pll_mask[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n4314 = n4307 ? n3767 : n4313;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n4315 = pll_mask[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n4316 = n4308 ? n3767 : n4315;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n4317 = {n4316, n4314, n4312, n4310};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n4318 = poll_idx[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n4319 = ~n4318;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n4320 = poll_idx[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n4321 = ~n4320;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n4322 = n4319 & n4321;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n4323 = n4319 & n4320;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n4324 = n4318 & n4321;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n4325 = n4318 & n4320;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n4326 = pll_lost[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n4327 = n4322 ? 1'b1 : n4326;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n4328 = pll_lost[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n4329 = n4323 ? 1'b1 : n4328;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n4330 = pll_lost[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n4331 = n4324 ? 1'b1 : n4330;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n4332 = pll_lost[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n4333 = n4325 ? 1'b1 : n4332;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n4334 = {n4333, n4331, n4329, n4327};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n4335 = poll_idx[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n4336 = ~n4335;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n4337 = poll_idx[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n4338 = ~n4337;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n4339 = n4336 & n4338;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n4340 = n4336 & n4337;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n4341 = n4335 & n4338;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n4342 = n4335 & n4337;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n4343 = ot_ever[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n4344 = n4339 ? 1'b1 : n4343;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n4345 = ot_ever[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n4346 = n4340 ? 1'b1 : n4345;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n4347 = ot_ever[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n4348 = n4341 ? 1'b1 : n4347;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n4349 = ot_ever[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n4350 = n4342 ? 1'b1 : n4349;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n4351 = {n4350, n4348, n4346, n4344};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n4352 = poll_idx[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n4353 = ~n4352;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n4354 = poll_idx[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n4355 = ~n4354;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n4356 = n4353 & n4355;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n4357 = n4353 & n4354;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n4358 = n4352 & n4355;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n4359 = n4352 & n4354;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n4360 = clip_ever[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n4361 = n4356 ? 1'b1 : n4360;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n4362 = clip_ever[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n4363 = n4357 ? 1'b1 : n4362;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n4364 = clip_ever[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n4365 = n4358 ? 1'b1 : n4364;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n4366 = clip_ever[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n4367 = n4359 ? 1'b1 : n4366;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n4368 = {n4367, n4365, n4363, n4361};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:818:57 */
  assign n4370 = {32'bX, 96'b000000010000000000001001000000000001100100000000000000000000000100000101010110110000011000001000};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:818:57 */
  assign n4371 = n4370[n3803 * 16 +: 16]; //(Bmux)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:818:78 */
  assign n4372 = n4371[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n4373 = poll_idx[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n4374 = ~n4373;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n4375 = poll_idx[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n4376 = ~n4375;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n4377 = n4374 & n4376;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n4378 = n4374 & n4375;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n4379 = n4373 & n4376;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n4380 = n4373 & n4375;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n4381 = cfg_bad[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n4382 = n4377 ? 1'b1 : n4381;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n4383 = cfg_bad[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n4384 = n4378 ? 1'b1 : n4383;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n4385 = cfg_bad[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n4386 = n4379 ? 1'b1 : n4385;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n4387 = cfg_bad[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n4388 = n4380 ? 1'b1 : n4387;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n4389 = {n4388, n4386, n4384, n4382};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n4390 = poll_idx[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n4391 = ~n4390;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n4392 = poll_idx[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n4393 = ~n4392;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n4394 = n4391 & n4393;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n4395 = n4391 & n4392;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n4396 = n4390 & n4393;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n4397 = n4390 & n4392;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n4398 = pll_mask[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n4399 = n4394 ? 1'b0 : n4398;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n4400 = pll_mask[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n4401 = n4395 ? 1'b0 : n4400;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n4402 = pll_mask[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n4403 = n4396 ? 1'b0 : n4402;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n4404 = pll_mask[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n4405 = n4397 ? 1'b0 : n4404;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n4406 = {n4405, n4403, n4401, n4399};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:851:62 */
  assign n4408 = {32'bX, 96'b000000000000000100000001000000110000010000111111000001010101101100000110000010000000100111111000};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:851:62 */
  assign n4409 = n4408[n3864 * 16 +: 16]; //(Bmux)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:851:82 */
  assign n4410 = n4409[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n4411 = vfy_idx[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n4412 = ~n4411;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n4413 = vfy_idx[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n4414 = ~n4413;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n4415 = n4412 & n4414;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n4416 = n4412 & n4413;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n4417 = n4411 & n4414;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n4418 = vfy_idx[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n4419 = ~n4418;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n4420 = n4415 & n4419;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n4421 = n4415 & n4418;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n4422 = n4416 & n4419;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n4423 = n4416 & n4418;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n4424 = n4417 & n4419;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n4425 = n4417 & n4418;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n4426 = vfy_mask[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n4427 = n4420 ? 1'b1 : n4426;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n4428 = vfy_mask[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n4429 = n4421 ? 1'b1 : n4428;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n4430 = vfy_mask[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n4431 = n4422 ? 1'b1 : n4430;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n4432 = vfy_mask[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n4433 = n4423 ? 1'b1 : n4432;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n4434 = vfy_mask[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n4435 = n4424 ? 1'b1 : n4434;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n4436 = vfy_mask[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n4437 = n4425 ? 1'b1 : n4436;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n4438 = {n4437, n4435, n4433, n4431, n4429, n4427};
endmodule
