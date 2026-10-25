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
  wire n3530;
  wire n3533;
  wire [31:0] n3534;
  wire n3536;
  wire [31:0] n3537;
  wire [31:0] n3539;
  wire [7:0] n3540;
  wire [31:0] n3541;
  wire n3543;
  wire [31:0] n3544;
  wire [31:0] n3546;
  wire [1:0] n3547;
  wire [1:0] n3549;
  wire n3551;
  wire n3552;
  wire n3554;
  wire n3556;
  wire n3557;
  wire n3559;
  wire n3561;
  wire n3563;
  wire n3564;
  wire n3565;
  wire [31:0] n3566;
  wire n3568;
  wire [31:0] n3569;
  wire [31:0] n3571;
  wire [7:0] n3572;
  wire n3574;
  wire [7:0] n3575;
  wire n3577;
  wire [7:0] n3579;
  wire n3580;
  wire [31:0] n3581;
  wire n3583;
  wire [31:0] n3584;
  wire [31:0] n3586;
  wire [7:0] n3587;
  wire n3589;
  wire [7:0] n3590;
  wire n3592;
  wire [7:0] n3594;
  wire n3595;
  wire n3596;
  wire n3597;
  wire n3598;
  wire [7:0] n3599;
  wire [7:0] n3600;
  wire n3601;
  wire n3602;
  wire n3603;
  wire [31:0] n3604;
  wire n3606;
  wire n3607;
  wire [31:0] n3608;
  wire [31:0] n3610;
  wire [3:0] n3611;
  wire [7:0] n3613;
  wire [7:0] n3615;
  wire n3616;
  wire n3619;
  wire [4:0] n3621;
  wire [7:0] n3622;
  wire n3623;
  wire n3625;
  wire n3626;
  wire n3628;
  wire n3630;
  wire [7:0] n3631;
  wire n3632;
  wire [4:0] n3634;
  wire [7:0] n3635;
  wire n3636;
  wire n3637;
  wire n3638;
  wire [3:0] n3640;
  wire [3:0] n3641;
  wire n3643;
  wire n3644;
  wire n3645;
  wire n3647;
  wire [31:0] n3648;
  wire n3650;
  wire [31:0] n3651;
  wire n3653;
  wire [31:0] n3654;
  wire n3656;
  wire [31:0] n3657;
  wire [31:0] n3659;
  wire [3:0] n3660;
  wire [4:0] n3662;
  wire [3:0] n3663;
  wire n3664;
  wire n3666;
  wire [3:0] n3667;
  wire [4:0] n3668;
  wire n3670;
  wire [3:0] n3671;
  wire n3673;
  wire [31:0] n3674;
  wire n3676;
  wire [31:0] n3677;
  wire n3679;
  wire [31:0] n3680;
  wire n3682;
  wire [31:0] n3683;
  wire n3685;
  wire [4:0] n3687;
  wire n3689;
  wire [2:0] n3691;
  wire [4:0] n3692;
  wire n3693;
  wire [2:0] n3694;
  wire [4:0] n3695;
  wire n3697;
  wire n3698;
  wire [2:0] n3699;
  wire [4:0] n3700;
  wire n3702;
  wire n3704;
  wire [2:0] n3705;
  wire n3707;
  wire [31:0] n3708;
  wire n3710;
  wire [31:0] n3713;
  wire n3715;
  wire [31:0] n3716;
  wire n3718;
  wire [31:0] n3719;
  wire n3721;
  wire [31:0] n3722;
  wire [31:0] n3724;
  wire [2:0] n3725;
  wire [4:0] n3727;
  wire [2:0] n3728;
  wire n3729;
  wire n3731;
  wire [2:0] n3732;
  wire [4:0] n3733;
  wire n3735;
  wire [2:0] n3736;
  wire [4:0] n3737;
  wire n3738;
  wire n3739;
  wire [2:0] n3740;
  wire n3742;
  wire [31:0] n3743;
  wire n3745;
  wire [31:0] n3746;
  wire n3748;
  wire [31:0] n3749;
  wire n3751;
  wire n3753;
  wire n3755;
  wire n3757;
  wire [31:0] n3758;
  wire n3760;
  wire [4:0] n3763;
  wire [2:0] n3765;
  wire [7:0] n3766;
  wire [4:0] n3767;
  wire n3769;
  wire [2:0] n3770;
  wire [7:0] n3771;
  wire [4:0] n3772;
  wire n3773;
  wire [2:0] n3774;
  wire [7:0] n3775;
  wire n3776;
  wire n3777;
  wire [4:0] n3778;
  wire n3780;
  wire [2:0] n3781;
  wire [7:0] n3782;
  wire n3783;
  wire n3784;
  wire [4:0] n3785;
  wire n3787;
  wire n3788;
  wire [2:0] n3789;
  wire [7:0] n3790;
  wire n3791;
  wire n3792;
  wire n3794;
  wire [31:0] n3795;
  wire n3797;
  wire [31:0] n3800;
  wire n3802;
  wire [31:0] n3803;
  wire n3805;
  wire [31:0] n3806;
  wire n3808;
  wire [31:0] n3809;
  wire [31:0] n3811;
  wire [2:0] n3812;
  wire [4:0] n3814;
  wire [2:0] n3815;
  wire n3816;
  wire n3818;
  wire [2:0] n3819;
  wire [4:0] n3820;
  wire n3822;
  wire [2:0] n3823;
  wire [4:0] n3824;
  wire n3825;
  wire n3826;
  wire [2:0] n3827;
  wire n3829;
  wire [31:0] n3830;
  wire n3832;
  wire [31:0] n3833;
  wire n3835;
  wire [31:0] n3836;
  wire n3838;
  wire n3840;
  wire n3842;
  wire [31:0] n3843;
  wire n3845;
  wire [4:0] n3848;
  wire [2:0] n3850;
  wire [7:0] n3851;
  wire [4:0] n3852;
  wire n3854;
  wire [2:0] n3855;
  wire [7:0] n3856;
  wire [4:0] n3857;
  wire n3858;
  wire [2:0] n3859;
  wire [7:0] n3860;
  wire n3861;
  wire [4:0] n3862;
  wire n3864;
  wire [2:0] n3865;
  wire [7:0] n3866;
  wire n3867;
  wire [4:0] n3868;
  wire n3870;
  wire n3871;
  wire [2:0] n3872;
  wire [7:0] n3873;
  wire n3874;
  wire n3876;
  wire [31:0] n3877;
  wire n3879;
  wire [31:0] n3882;
  wire n3884;
  wire [31:0] n3885;
  wire n3887;
  wire [31:0] n3888;
  wire n3890;
  wire [31:0] n3891;
  wire [31:0] n3893;
  wire [2:0] n3894;
  wire [4:0] n3896;
  wire [2:0] n3897;
  wire n3898;
  wire n3900;
  wire [2:0] n3901;
  wire [4:0] n3902;
  wire n3904;
  wire [2:0] n3905;
  wire [4:0] n3906;
  wire n3907;
  wire n3908;
  wire [2:0] n3909;
  wire n3911;
  wire [31:0] n3912;
  wire n3914;
  wire [31:0] n3915;
  wire n3917;
  wire [31:0] n3918;
  wire n3920;
  wire n3922;
  wire n3924;
  wire [31:0] n3925;
  wire n3927;
  wire [4:0] n3929;
  wire n3931;
  wire [4:0] n3932;
  wire n3933;
  wire n3934;
  wire [4:0] n3935;
  wire n3937;
  wire n3938;
  wire [4:0] n3939;
  wire n3941;
  wire n3942;
  wire n3943;
  wire n3945;
  wire [31:0] n3946;
  wire n3948;
  wire [31:0] n3949;
  wire n3951;
  wire [31:0] n3952;
  wire n3954;
  wire [31:0] n3955;
  wire n3957;
  wire [7:0] n3959;
  wire [4:0] n3961;
  wire n3963;
  wire [2:0] n3965;
  wire [7:0] n3966;
  wire [4:0] n3967;
  wire n3969;
  wire n3970;
  wire [2:0] n3971;
  wire [7:0] n3972;
  wire [4:0] n3973;
  wire n3974;
  wire n3975;
  wire [2:0] n3976;
  wire [7:0] n3977;
  wire [4:0] n3978;
  wire n3980;
  wire n3982;
  wire [2:0] n3983;
  wire [7:0] n3984;
  wire n3986;
  wire [31:0] n3987;
  wire n3989;
  wire [31:0] n3992;
  wire n3994;
  wire [31:0] n3995;
  wire n3997;
  wire [31:0] n3998;
  wire n4000;
  wire [31:0] n4001;
  wire [31:0] n4003;
  wire [2:0] n4004;
  wire [4:0] n4006;
  wire [2:0] n4007;
  wire n4008;
  wire n4010;
  wire [2:0] n4011;
  wire [4:0] n4012;
  wire n4014;
  wire [2:0] n4015;
  wire [4:0] n4016;
  wire n4017;
  wire n4018;
  wire [2:0] n4019;
  wire n4021;
  wire [31:0] n4022;
  wire n4024;
  wire [31:0] n4025;
  wire n4027;
  wire [31:0] n4028;
  wire n4030;
  wire n4032;
  wire n4034;
  wire [31:0] n4035;
  wire n4037;
  wire [4:0] n4039;
  wire n4041;
  wire [2:0] n4043;
  wire [4:0] n4044;
  wire n4045;
  wire [2:0] n4046;
  wire n4047;
  wire [4:0] n4048;
  wire n4050;
  wire [2:0] n4051;
  wire n4052;
  wire [4:0] n4053;
  wire n4055;
  wire n4056;
  wire [2:0] n4057;
  wire n4058;
  wire n4060;
  wire [31:0] n4061;
  wire n4063;
  wire [31:0] n4064;
  wire n4066;
  wire [31:0] n4067;
  wire n4069;
  wire n4070;
  wire [7:0] n4077;
  wire [31:0] n4078;
  wire n4080;
  wire [31:0] n4081;
  wire n4083;
  wire [31:0] n4084;
  wire [31:0] n4086;
  wire [2:0] n4087;
  wire [4:0] n4089;
  wire [2:0] n4090;
  wire n4091;
  wire n4093;
  wire [2:0] n4094;
  wire [4:0] n4095;
  wire n4096;
  wire [2:0] n4097;
  wire [7:0] n4098;
  wire [4:0] n4099;
  wire n4101;
  wire [2:0] n4102;
  wire [7:0] n4103;
  wire [4:0] n4104;
  wire n4106;
  wire n4107;
  wire [2:0] n4108;
  wire [7:0] n4109;
  wire n4111;
  wire [31:0] n4112;
  wire n4114;
  wire [31:0] n4115;
  wire n4117;
  wire [31:0] n4118;
  wire n4120;
  wire [7:0] n4121;
  wire [4:0] n4123;
  wire n4125;
  wire [7:0] n4126;
  wire [4:0] n4127;
  wire n4129;
  wire [7:0] n4130;
  wire [4:0] n4131;
  wire n4133;
  wire n4134;
  wire n4136;
  wire [31:0] n4137;
  wire n4139;
  wire [31:0] n4140;
  wire n4142;
  wire [31:0] n4143;
  wire n4145;
  wire [31:0] n4146;
  wire n4148;
  wire n4150;
  wire [4:0] n4152;
  wire n4154;
  wire n4155;
  wire [4:0] n4156;
  wire n4157;
  wire n4158;
  wire [4:0] n4159;
  wire n4160;
  wire n4162;
  wire n4163;
  wire [4:0] n4164;
  wire n4166;
  wire n4167;
  wire n4169;
  wire [18:0] n4170;
  reg [7:0] n4171;
  reg n4172;
  reg [4:0] n4178;
  reg n4184;
  reg n4188;
  reg [1:0] n4190;
  reg [2:0] n4191;
  reg [7:0] n4192;
  reg [7:0] n4193;
  reg n4194;
  reg n4195;
  reg n4196;
  reg n4197;
  reg n4199;
  reg n4200;
  reg [3:0] n4202;
  reg [3:0] n4203;
  reg n4204;
  reg n4205;
  reg n4206;
  reg n4207;
  reg n4208;
  reg n4209;
  reg [7:0] n4210;
  reg [7:0] n4211;
  wire [7:0] n4212;
  wire n4213;
  wire [4:0] n4214;
  wire n4215;
  wire n4216;
  wire [7:0] n4218;
  wire [1:0] n4219;
  wire [2:0] n4220;
  wire [7:0] n4221;
  wire [7:0] n4222;
  wire n4223;
  wire n4224;
  wire n4225;
  wire n4226;
  wire n4227;
  wire n4228;
  wire [3:0] n4229;
  wire [3:0] n4230;
  wire n4231;
  wire n4232;
  wire n4233;
  wire n4234;
  wire n4235;
  wire n4236;
  wire [7:0] n4237;
  wire [7:0] n4238;
  reg [7:0] n4316;
  reg n4317;
  reg [4:0] n4318;
  reg n4319;
  reg n4320;
  reg [7:0] n4321;
  reg [1:0] n4322;
  reg [2:0] n4323;
  reg [7:0] n4324;
  reg [7:0] n4325;
  reg n4326;
  reg n4327;
  reg n4328;
  reg n4329;
  reg n4330;
  wire n4331;
  wire n4332;
  reg n4333;
  reg [3:0] n4334;
  reg [3:0] n4335;
  reg n4336;
  wire n4337;
  wire n4338;
  reg n4339;
  reg n4340;
  reg n4341;
  reg n4342;
  reg n4343;
  reg [7:0] n4344;
  reg [7:0] n4345;
  wire n4346;
  wire n4347;
  wire n4348;
  wire n4349;
  wire n4350;
  wire n4351;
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
  wire n4368;
  wire n4369;
  wire n4370;
  wire n4371;
  wire n4372;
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
  wire [7:0] n4384;
  wire n4385;
  wire n4386;
  wire n4387;
  wire n4388;
  wire n4389;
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
  wire n4406;
  wire n4407;
  wire n4408;
  wire n4409;
  wire n4410;
  wire n4411;
  wire n4412;
  wire n4413;
  wire n4414;
  wire n4415;
  wire n4416;
  wire n4417;
  wire n4418;
  wire [7:0] n4419;
  assign data_rd = n4316; //(module output)
  assign busy = n4317; //(module output)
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
  assign state = n4318; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:82:12 */
  assign sda_int = n4319; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:83:12 */
  assign scl_int = n4320; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:86:12 */
  assign clk_cnt = n4321; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:87:12 */
  assign phase = n4322; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:88:12 */
  always @*
    bit_cnt = n4323; // (isignal)
  initial
    bit_cnt = 3'b000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:90:12 */
  assign tx_shift = n4324; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:91:12 */
  always @*
    rx_shift = n4325; // (isignal)
  initial
    rx_shift = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:92:12 */
  always @*
    is_read = n4326; // (isignal)
  initial
    is_read = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:98:12 */
  always @*
    ena_latched = n4327; // (isignal)
  initial
    ena_latched = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:99:12 */
  always @*
    scl_drv = n4328; // (isignal)
  initial
    scl_drv = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:99:21 */
  always @*
    sda_drv = n4329; // (isignal)
  initial
    sda_drv = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:99:30 */
  always @*
    st_done = n4330; // (isignal)
  initial
    st_done = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:100:12 */
  always @*
    is_probe = n4333; // (isignal)
  initial
    is_probe = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:104:12 */
  always @*
    rec_cnt = n4334; // (isignal)
  initial
    rec_cnt = 4'b0000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:105:12 */
  always @*
    rec_tries = n4335; // (isignal)
  initial
    rec_tries = 4'b0000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:106:12 */
  always @*
    recovered_i = n4336; // (isignal)
  initial
    recovered_i = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:107:12 */
  always @*
    anack = n4339; // (isignal)
  initial
    anack = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:110:12 */
  always @*
    nack_flag = n4340; // (isignal)
  initial
    nack_flag = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:112:12 */
  always @*
    stuck_flag = n4341; // (isignal)
  initial
    stuck_flag = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:113:12 */
  always @*
    scl_low = n4342; // (isignal)
  initial
    scl_low = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:114:12 */
  always @*
    sda_low = n4343; // (isignal)
  initial
    sda_low = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:121:12 */
  always @*
    scl_low_cnt = n4344; // (isignal)
  initial
    scl_low_cnt = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:122:12 */
  always @*
    sda_low_cnt = n4345; // (isignal)
  initial
    sda_low_cnt = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:141:18 */
  assign n3530 = ~rst_n;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:170:13 */
  assign n3533 = ena ? 1'b1 : ena_latched;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:24 */
  assign n3534 = {24'b0, clk_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:24 */
  assign n3536 = $signed(n3534) < $signed(32'b00000000000000000000000011111010);
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:175:36 */
  assign n3537 = {24'b0, clk_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:175:36 */
  assign n3539 = n3537 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:175:28 */
  assign n3540 = n3539[7:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:179:26 */
  assign n3541 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:179:26 */
  assign n3543 = n3541 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:182:36 */
  assign n3544 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:182:36 */
  assign n3546 = n3544 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:182:30 */
  assign n3547 = n3546[1:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:179:17 */
  assign n3549 = n3543 ? 2'b00 : n3547;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:188:21 */
  assign n3551 = state == 5'b00000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:196:34 */
  assign n3552 = ~scl_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:196:25 */
  assign n3554 = n3552 ? 1'b1 : scl_drv;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:193:21 */
  assign n3556 = state == 5'b00001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:204:34 */
  assign n3557 = ~sda_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:204:25 */
  assign n3559 = n3557 ? 1'b1 : sda_drv;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:203:21 */
  assign n3561 = state == 5'b00010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:210:21 */
  assign n3563 = state == 5'b00011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:227:42 */
  assign n3564 = scl_int & sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:232:38 */
  assign n3565 = ~sda_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:233:48 */
  assign n3566 = {24'b0, sda_low_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:233:48 */
  assign n3568 = n3566 == 32'b00000000000000000000000011001000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:236:64 */
  assign n3569 = {24'b0, sda_low_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:236:64 */
  assign n3571 = n3569 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:236:52 */
  assign n3572 = n3571[7:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:233:33 */
  assign n3574 = n3568 ? 1'b1 : sda_low;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:233:33 */
  assign n3575 = n3568 ? sda_low_cnt : n3572;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:232:29 */
  assign n3577 = n3565 ? n3574 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:232:29 */
  assign n3579 = n3565 ? n3575 : 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:243:38 */
  assign n3580 = ~scl_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:244:48 */
  assign n3581 = {24'b0, scl_low_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:244:48 */
  assign n3583 = n3581 == 32'b00000000000000000000000011001000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:247:64 */
  assign n3584 = {24'b0, scl_low_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:247:64 */
  assign n3586 = n3584 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:247:52 */
  assign n3587 = n3586[7:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:244:33 */
  assign n3589 = n3583 ? 1'b1 : scl_low;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:244:33 */
  assign n3590 = n3583 ? scl_low_cnt : n3587;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:243:29 */
  assign n3592 = n3580 ? n3589 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:243:29 */
  assign n3594 = n3580 ? n3590 : 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:254:51 */
  assign n3595 = scl_low | sda_low;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:227:25 */
  assign n3596 = n3564 ? n3595 : stuck_flag;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:227:25 */
  assign n3597 = n3564 ? n3592 : scl_low;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:227:25 */
  assign n3598 = n3564 ? n3577 : sda_low;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:227:25 */
  assign n3599 = n3564 ? n3594 : scl_low_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:227:25 */
  assign n3600 = n3564 ? n3579 : sda_low_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:35 */
  assign n3601 = ~sda_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:50 */
  assign n3602 = ~scl_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:41 */
  assign n3603 = n3601 | n3602;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:71 */
  assign n3604 = {28'b0, rec_tries};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:71 */
  assign n3606 = $signed(n3604) < $signed(32'b00000000000000000000000000001111);
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:57 */
  assign n3607 = n3606 & n3603;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:267:54 */
  assign n3608 = {28'b0, rec_tries};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:267:54 */
  assign n3610 = n3608 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:267:44 */
  assign n3611 = n3610[3:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:271:25 */
  assign n3613 = n3616 ? 8'b11111111 : n4316;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:288:47 */
  assign n3615 = {addr, 1'b0};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:271:25 */
  assign n3616 = rd_mode & ena_latched;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:271:25 */
  assign n3619 = ena_latched ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:271:25 */
  assign n3621 = ena_latched ? 5'b00110 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:271:25 */
  assign n3622 = ena_latched ? n3615 : tx_shift;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:271:25 */
  assign n3623 = ena_latched ? rd_mode : is_read;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:271:25 */
  assign n3625 = ena_latched ? 1'b0 : n3533;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:271:25 */
  assign n3626 = ena_latched ? probe_mode : is_probe;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:271:25 */
  assign n3628 = ena_latched ? 1'b0 : anack;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:271:25 */
  assign n3630 = ena_latched ? 1'b0 : nack_flag;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n3631 = n3607 ? n4316 : n3613;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n3632 = n3607 ? n4317 : n3619;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n3634 = n3607 ? 5'b00100 : n3621;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n3635 = n3607 ? tx_shift : n3622;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n3636 = n3607 ? is_read : n3623;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n3637 = n3607 ? n3533 : n3625;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n3638 = n3607 ? is_probe : n3626;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n3640 = n3607 ? 4'b0000 : rec_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n3641 = n3607 ? n3611 : rec_tries;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n3643 = n3607 ? 1'b1 : recovered_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n3644 = n3607 ? anack : n3628;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:257:25 */
  assign n3645 = n3607 ? nack_flag : n3630;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:220:21 */
  assign n3647 = state == 5'b00101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:296:34 */
  assign n3648 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:296:34 */
  assign n3650 = n3648 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:298:37 */
  assign n3651 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:298:37 */
  assign n3653 = n3651 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:300:40 */
  assign n3654 = {28'b0, rec_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:300:40 */
  assign n3656 = n3654 == 32'b00000000000000000000000000001001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:303:52 */
  assign n3657 = {28'b0, rec_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:303:52 */
  assign n3659 = n3657 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:303:44 */
  assign n3660 = n3659[3:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:298:25 */
  assign n3662 = n3664 ? 5'b10010 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:300:29 */
  assign n3663 = n3656 ? rec_cnt : n3660;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:298:25 */
  assign n3664 = n3656 & n3653;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:298:25 */
  assign n3666 = n3653 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:298:25 */
  assign n3667 = n3653 ? n3663 : rec_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:296:25 */
  assign n3668 = n3650 ? state : n3662;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:296:25 */
  assign n3670 = n3650 ? 1'b1 : n3666;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:296:25 */
  assign n3671 = n3650 ? rec_cnt : n3667;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:294:21 */
  assign n3673 = state == 5'b00100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:316:34 */
  assign n3674 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:316:34 */
  assign n3676 = n3674 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:319:37 */
  assign n3677 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:319:37 */
  assign n3679 = n3677 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:321:37 */
  assign n3680 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:321:37 */
  assign n3682 = n3680 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:323:37 */
  assign n3683 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:323:37 */
  assign n3685 = n3683 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:323:25 */
  assign n3687 = n3685 ? 5'b00111 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:323:25 */
  assign n3689 = n3685 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:323:25 */
  assign n3691 = n3685 ? 3'b111 : bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:321:25 */
  assign n3692 = n3682 ? state : n3687;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:321:25 */
  assign n3693 = n3682 ? scl_int : n3689;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:321:25 */
  assign n3694 = n3682 ? bit_cnt : n3691;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:319:25 */
  assign n3695 = n3679 ? state : n3692;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:319:25 */
  assign n3697 = n3679 ? 1'b0 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:319:25 */
  assign n3698 = n3679 ? scl_int : n3693;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:319:25 */
  assign n3699 = n3679 ? bit_cnt : n3694;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:316:25 */
  assign n3700 = n3676 ? state : n3695;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:316:25 */
  assign n3702 = n3676 ? 1'b1 : n3697;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:316:25 */
  assign n3704 = n3676 ? 1'b1 : n3698;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:316:25 */
  assign n3705 = n3676 ? bit_cnt : n3699;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:307:21 */
  assign n3707 = state == 5'b00110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:330:34 */
  assign n3708 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:330:34 */
  assign n3710 = n3708 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:332:37 */
  assign n3713 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:332:37 */
  assign n3715 = n3713 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:334:37 */
  assign n3716 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:334:37 */
  assign n3718 = n3716 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:336:40 */
  assign n3719 = {29'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:336:40 */
  assign n3721 = n3719 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:339:52 */
  assign n3722 = {29'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:339:52 */
  assign n3724 = n3722 - 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:339:44 */
  assign n3725 = n3724[2:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:334:25 */
  assign n3727 = n3729 ? 5'b01000 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:336:29 */
  assign n3728 = n3721 ? bit_cnt : n3725;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:334:25 */
  assign n3729 = n3721 & n3718;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:334:25 */
  assign n3731 = n3718 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:334:25 */
  assign n3732 = n3718 ? n3728 : bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:332:25 */
  assign n3733 = n3715 ? state : n3727;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:332:25 */
  assign n3735 = n3715 ? 1'b1 : n3731;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:332:25 */
  assign n3736 = n3715 ? bit_cnt : n3732;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:330:25 */
  assign n3737 = n3710 ? state : n3733;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:330:25 */
  assign n3738 = n3710 ? n4346 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:330:25 */
  assign n3739 = n3710 ? scl_int : n3735;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:330:25 */
  assign n3740 = n3710 ? bit_cnt : n3736;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:329:21 */
  assign n3742 = state == 5'b00111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:344:34 */
  assign n3743 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:344:34 */
  assign n3745 = n3743 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:346:37 */
  assign n3746 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:346:37 */
  assign n3748 = n3746 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:348:37 */
  assign n3749 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:348:37 */
  assign n3751 = n3749 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:349:38 */
  assign n3753 = sda_i != 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:348:25 */
  assign n3755 = n3776 ? 1'b1 : anack;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:348:25 */
  assign n3757 = n3777 ? 1'b1 : nack_flag;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:353:37 */
  assign n3758 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:353:37 */
  assign n3760 = n3758 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:355:29 */
  assign n3763 = is_probe ? 5'b10010 : 5'b01001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:355:29 */
  assign n3765 = is_probe ? bit_cnt : 3'b111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:355:29 */
  assign n3766 = is_probe ? tx_shift : reg_addr;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:353:25 */
  assign n3767 = n3760 ? n3763 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:353:25 */
  assign n3769 = n3760 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:353:25 */
  assign n3770 = n3760 ? n3765 : bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:353:25 */
  assign n3771 = n3760 ? n3766 : tx_shift;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:348:25 */
  assign n3772 = n3751 ? state : n3767;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:348:25 */
  assign n3773 = n3751 ? scl_int : n3769;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:348:25 */
  assign n3774 = n3751 ? bit_cnt : n3770;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:348:25 */
  assign n3775 = n3751 ? tx_shift : n3771;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:348:25 */
  assign n3776 = n3753 & n3751;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:348:25 */
  assign n3777 = n3753 & n3751;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:346:25 */
  assign n3778 = n3748 ? state : n3772;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:346:25 */
  assign n3780 = n3748 ? 1'b1 : n3773;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:346:25 */
  assign n3781 = n3748 ? bit_cnt : n3774;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:346:25 */
  assign n3782 = n3748 ? tx_shift : n3775;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:346:25 */
  assign n3783 = n3748 ? anack : n3755;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:346:25 */
  assign n3784 = n3748 ? nack_flag : n3757;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:344:25 */
  assign n3785 = n3745 ? state : n3778;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:344:25 */
  assign n3787 = n3745 ? 1'b1 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:344:25 */
  assign n3788 = n3745 ? scl_int : n3780;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:344:25 */
  assign n3789 = n3745 ? bit_cnt : n3781;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:344:25 */
  assign n3790 = n3745 ? tx_shift : n3782;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:344:25 */
  assign n3791 = n3745 ? anack : n3783;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:344:25 */
  assign n3792 = n3745 ? nack_flag : n3784;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:343:21 */
  assign n3794 = state == 5'b01000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:365:34 */
  assign n3795 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:365:34 */
  assign n3797 = n3795 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:367:37 */
  assign n3800 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:367:37 */
  assign n3802 = n3800 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:369:37 */
  assign n3803 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:369:37 */
  assign n3805 = n3803 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:371:40 */
  assign n3806 = {29'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:371:40 */
  assign n3808 = n3806 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:374:52 */
  assign n3809 = {29'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:374:52 */
  assign n3811 = n3809 - 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:374:44 */
  assign n3812 = n3811[2:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:369:25 */
  assign n3814 = n3816 ? 5'b01010 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:371:29 */
  assign n3815 = n3808 ? bit_cnt : n3812;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:369:25 */
  assign n3816 = n3808 & n3805;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:369:25 */
  assign n3818 = n3805 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:369:25 */
  assign n3819 = n3805 ? n3815 : bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:367:25 */
  assign n3820 = n3802 ? state : n3814;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:367:25 */
  assign n3822 = n3802 ? 1'b1 : n3818;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:367:25 */
  assign n3823 = n3802 ? bit_cnt : n3819;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:365:25 */
  assign n3824 = n3797 ? state : n3820;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:365:25 */
  assign n3825 = n3797 ? n4347 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:365:25 */
  assign n3826 = n3797 ? scl_int : n3822;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:365:25 */
  assign n3827 = n3797 ? bit_cnt : n3823;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:364:21 */
  assign n3829 = state == 5'b01001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:379:34 */
  assign n3830 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:379:34 */
  assign n3832 = n3830 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:381:37 */
  assign n3833 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:381:37 */
  assign n3835 = n3833 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:383:37 */
  assign n3836 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:383:37 */
  assign n3838 = n3836 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:384:38 */
  assign n3840 = sda_i != 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:383:25 */
  assign n3842 = n3861 ? 1'b1 : nack_flag;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:387:37 */
  assign n3843 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:387:37 */
  assign n3845 = n3843 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:389:29 */
  assign n3848 = is_read ? 5'b01101 : 5'b01011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:389:29 */
  assign n3850 = is_read ? bit_cnt : 3'b111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:389:29 */
  assign n3851 = is_read ? tx_shift : data_wr;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:387:25 */
  assign n3852 = n3845 ? n3848 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:387:25 */
  assign n3854 = n3845 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:387:25 */
  assign n3855 = n3845 ? n3850 : bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:387:25 */
  assign n3856 = n3845 ? n3851 : tx_shift;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:383:25 */
  assign n3857 = n3838 ? state : n3852;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:383:25 */
  assign n3858 = n3838 ? scl_int : n3854;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:383:25 */
  assign n3859 = n3838 ? bit_cnt : n3855;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:383:25 */
  assign n3860 = n3838 ? tx_shift : n3856;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:383:25 */
  assign n3861 = n3840 & n3838;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:381:25 */
  assign n3862 = n3835 ? state : n3857;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:381:25 */
  assign n3864 = n3835 ? 1'b1 : n3858;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:381:25 */
  assign n3865 = n3835 ? bit_cnt : n3859;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:381:25 */
  assign n3866 = n3835 ? tx_shift : n3860;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:381:25 */
  assign n3867 = n3835 ? nack_flag : n3842;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:379:25 */
  assign n3868 = n3832 ? state : n3862;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:379:25 */
  assign n3870 = n3832 ? 1'b1 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:379:25 */
  assign n3871 = n3832 ? scl_int : n3864;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:379:25 */
  assign n3872 = n3832 ? bit_cnt : n3865;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:379:25 */
  assign n3873 = n3832 ? tx_shift : n3866;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:379:25 */
  assign n3874 = n3832 ? nack_flag : n3867;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:378:21 */
  assign n3876 = state == 5'b01010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:400:34 */
  assign n3877 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:400:34 */
  assign n3879 = n3877 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:402:37 */
  assign n3882 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:402:37 */
  assign n3884 = n3882 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:404:37 */
  assign n3885 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:404:37 */
  assign n3887 = n3885 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:406:40 */
  assign n3888 = {29'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:406:40 */
  assign n3890 = n3888 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:409:52 */
  assign n3891 = {29'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:409:52 */
  assign n3893 = n3891 - 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:409:44 */
  assign n3894 = n3893[2:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:404:25 */
  assign n3896 = n3898 ? 5'b01100 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:406:29 */
  assign n3897 = n3890 ? bit_cnt : n3894;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:404:25 */
  assign n3898 = n3890 & n3887;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:404:25 */
  assign n3900 = n3887 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:404:25 */
  assign n3901 = n3887 ? n3897 : bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:402:25 */
  assign n3902 = n3884 ? state : n3896;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:402:25 */
  assign n3904 = n3884 ? 1'b1 : n3900;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:402:25 */
  assign n3905 = n3884 ? bit_cnt : n3901;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:400:25 */
  assign n3906 = n3879 ? state : n3902;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:400:25 */
  assign n3907 = n3879 ? n4348 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:400:25 */
  assign n3908 = n3879 ? scl_int : n3904;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:400:25 */
  assign n3909 = n3879 ? bit_cnt : n3905;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:399:21 */
  assign n3911 = state == 5'b01011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:414:34 */
  assign n3912 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:414:34 */
  assign n3914 = n3912 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:416:37 */
  assign n3915 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:416:37 */
  assign n3917 = n3915 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:418:37 */
  assign n3918 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:418:37 */
  assign n3920 = n3918 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:419:38 */
  assign n3922 = sda_i != 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:418:25 */
  assign n3924 = n3934 ? 1'b1 : nack_flag;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:422:37 */
  assign n3925 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:422:37 */
  assign n3927 = n3925 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:422:25 */
  assign n3929 = n3927 ? 5'b10010 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:422:25 */
  assign n3931 = n3927 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:418:25 */
  assign n3932 = n3920 ? state : n3929;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:418:25 */
  assign n3933 = n3920 ? scl_int : n3931;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:418:25 */
  assign n3934 = n3922 & n3920;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:416:25 */
  assign n3935 = n3917 ? state : n3932;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:416:25 */
  assign n3937 = n3917 ? 1'b1 : n3933;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:416:25 */
  assign n3938 = n3917 ? nack_flag : n3924;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:414:25 */
  assign n3939 = n3914 ? state : n3935;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:414:25 */
  assign n3941 = n3914 ? 1'b1 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:414:25 */
  assign n3942 = n3914 ? scl_int : n3937;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:414:25 */
  assign n3943 = n3914 ? nack_flag : n3938;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:413:21 */
  assign n3945 = state == 5'b01100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:432:34 */
  assign n3946 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:432:34 */
  assign n3948 = n3946 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:435:37 */
  assign n3949 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:435:37 */
  assign n3951 = n3949 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:437:37 */
  assign n3952 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:437:37 */
  assign n3954 = n3952 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:439:37 */
  assign n3955 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:439:37 */
  assign n3957 = n3955 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:441:46 */
  assign n3959 = {addr, 1'b1};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:439:25 */
  assign n3961 = n3957 ? 5'b01110 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:439:25 */
  assign n3963 = n3957 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:439:25 */
  assign n3965 = n3957 ? 3'b111 : bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:439:25 */
  assign n3966 = n3957 ? n3959 : tx_shift;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:437:25 */
  assign n3967 = n3954 ? state : n3961;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:437:25 */
  assign n3969 = n3954 ? 1'b0 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:437:25 */
  assign n3970 = n3954 ? scl_int : n3963;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:437:25 */
  assign n3971 = n3954 ? bit_cnt : n3965;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:437:25 */
  assign n3972 = n3954 ? tx_shift : n3966;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:435:25 */
  assign n3973 = n3951 ? state : n3967;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:435:25 */
  assign n3974 = n3951 ? sda_int : n3969;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:435:25 */
  assign n3975 = n3951 ? scl_int : n3970;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:435:25 */
  assign n3976 = n3951 ? bit_cnt : n3971;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:435:25 */
  assign n3977 = n3951 ? tx_shift : n3972;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:432:25 */
  assign n3978 = n3948 ? state : n3973;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:432:25 */
  assign n3980 = n3948 ? 1'b1 : n3974;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:432:25 */
  assign n3982 = n3948 ? 1'b1 : n3975;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:432:25 */
  assign n3983 = n3948 ? bit_cnt : n3976;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:432:25 */
  assign n3984 = n3948 ? tx_shift : n3977;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:428:21 */
  assign n3986 = state == 5'b01101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:447:34 */
  assign n3987 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:447:34 */
  assign n3989 = n3987 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:449:37 */
  assign n3992 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:449:37 */
  assign n3994 = n3992 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:451:37 */
  assign n3995 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:451:37 */
  assign n3997 = n3995 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:453:40 */
  assign n3998 = {29'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:453:40 */
  assign n4000 = n3998 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:456:52 */
  assign n4001 = {29'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:456:52 */
  assign n4003 = n4001 - 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:456:44 */
  assign n4004 = n4003[2:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:451:25 */
  assign n4006 = n4008 ? 5'b01111 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:453:29 */
  assign n4007 = n4000 ? bit_cnt : n4004;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:451:25 */
  assign n4008 = n4000 & n3997;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:451:25 */
  assign n4010 = n3997 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:451:25 */
  assign n4011 = n3997 ? n4007 : bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:449:25 */
  assign n4012 = n3994 ? state : n4006;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:449:25 */
  assign n4014 = n3994 ? 1'b1 : n4010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:449:25 */
  assign n4015 = n3994 ? bit_cnt : n4011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:447:25 */
  assign n4016 = n3989 ? state : n4012;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:447:25 */
  assign n4017 = n3989 ? n4349 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:447:25 */
  assign n4018 = n3989 ? scl_int : n4014;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:447:25 */
  assign n4019 = n3989 ? bit_cnt : n4015;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:446:21 */
  assign n4021 = state == 5'b01110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:461:34 */
  assign n4022 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:461:34 */
  assign n4024 = n4022 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:463:37 */
  assign n4025 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:463:37 */
  assign n4027 = n4025 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:465:37 */
  assign n4028 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:465:37 */
  assign n4030 = n4028 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:466:38 */
  assign n4032 = sda_i != 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:465:25 */
  assign n4034 = n4047 ? 1'b1 : nack_flag;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:469:37 */
  assign n4035 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:469:37 */
  assign n4037 = n4035 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:469:25 */
  assign n4039 = n4037 ? 5'b10000 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:469:25 */
  assign n4041 = n4037 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:469:25 */
  assign n4043 = n4037 ? 3'b111 : bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:465:25 */
  assign n4044 = n4030 ? state : n4039;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:465:25 */
  assign n4045 = n4030 ? scl_int : n4041;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:465:25 */
  assign n4046 = n4030 ? bit_cnt : n4043;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:465:25 */
  assign n4047 = n4032 & n4030;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:463:25 */
  assign n4048 = n4027 ? state : n4044;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:463:25 */
  assign n4050 = n4027 ? 1'b1 : n4045;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:463:25 */
  assign n4051 = n4027 ? bit_cnt : n4046;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:463:25 */
  assign n4052 = n4027 ? nack_flag : n4034;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:461:25 */
  assign n4053 = n4024 ? state : n4048;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:461:25 */
  assign n4055 = n4024 ? 1'b1 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:461:25 */
  assign n4056 = n4024 ? scl_int : n4050;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:461:25 */
  assign n4057 = n4024 ? bit_cnt : n4051;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:461:25 */
  assign n4058 = n4024 ? nack_flag : n4052;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:460:21 */
  assign n4060 = state == 5'b01111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:477:34 */
  assign n4061 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:477:34 */
  assign n4063 = n4061 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:479:37 */
  assign n4064 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:479:37 */
  assign n4066 = n4064 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:481:37 */
  assign n4067 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:481:37 */
  assign n4069 = n4067 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:482:38 */
  assign n4070 = ~sda_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:482:29 */
  assign n4077 = n4070 ? n4384 : n4419;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:487:37 */
  assign n4078 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:487:37 */
  assign n4080 = n4078 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:489:40 */
  assign n4081 = {29'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:489:40 */
  assign n4083 = n4081 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:492:52 */
  assign n4084 = {29'b0, bit_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:492:52 */
  assign n4086 = n4084 - 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:492:44 */
  assign n4087 = n4086[2:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:487:25 */
  assign n4089 = n4091 ? 5'b10001 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:489:29 */
  assign n4090 = n4083 ? bit_cnt : n4087;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:487:25 */
  assign n4091 = n4083 & n4080;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:487:25 */
  assign n4093 = n4080 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:487:25 */
  assign n4094 = n4080 ? n4090 : bit_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:481:25 */
  assign n4095 = n4069 ? state : n4089;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:481:25 */
  assign n4096 = n4069 ? scl_int : n4093;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:481:25 */
  assign n4097 = n4069 ? bit_cnt : n4094;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:481:25 */
  assign n4098 = n4069 ? n4077 : rx_shift;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:479:25 */
  assign n4099 = n4066 ? state : n4095;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:479:25 */
  assign n4101 = n4066 ? 1'b1 : n4096;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:479:25 */
  assign n4102 = n4066 ? bit_cnt : n4097;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:479:25 */
  assign n4103 = n4066 ? rx_shift : n4098;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:477:25 */
  assign n4104 = n4063 ? state : n4099;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:477:25 */
  assign n4106 = n4063 ? 1'b1 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:477:25 */
  assign n4107 = n4063 ? scl_int : n4101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:477:25 */
  assign n4108 = n4063 ? bit_cnt : n4102;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:477:25 */
  assign n4109 = n4063 ? rx_shift : n4103;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:475:21 */
  assign n4111 = state == 5'b10000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:498:34 */
  assign n4112 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:498:34 */
  assign n4114 = n4112 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:500:37 */
  assign n4115 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:500:37 */
  assign n4117 = n4115 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:502:37 */
  assign n4118 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:502:37 */
  assign n4120 = n4118 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:502:25 */
  assign n4121 = n4120 ? rx_shift : n4316;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:502:25 */
  assign n4123 = n4120 ? 5'b10010 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:502:25 */
  assign n4125 = n4120 ? 1'b0 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:500:25 */
  assign n4126 = n4117 ? n4316 : n4121;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:500:25 */
  assign n4127 = n4117 ? state : n4123;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:500:25 */
  assign n4129 = n4117 ? 1'b1 : n4125;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:498:25 */
  assign n4130 = n4114 ? n4316 : n4126;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:498:25 */
  assign n4131 = n4114 ? state : n4127;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:498:25 */
  assign n4133 = n4114 ? 1'b1 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:498:25 */
  assign n4134 = n4114 ? scl_int : n4129;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:496:21 */
  assign n4136 = state == 5'b10001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:512:34 */
  assign n4137 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:512:34 */
  assign n4139 = n4137 == 32'b00000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:514:37 */
  assign n4140 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:514:37 */
  assign n4142 = n4140 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:516:37 */
  assign n4143 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:516:37 */
  assign n4145 = n4143 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:518:37 */
  assign n4146 = {30'b0, phase};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:518:37 */
  assign n4148 = n4146 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:518:25 */
  assign n4150 = n4148 ? 1'b0 : n4317;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:518:25 */
  assign n4152 = n4148 ? 5'b00101 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:518:25 */
  assign n4154 = n4148 ? 1'b1 : sda_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:516:25 */
  assign n4155 = n4145 ? n4317 : n4150;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:516:25 */
  assign n4156 = n4145 ? state : n4152;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:516:25 */
  assign n4157 = n4145 ? sda_int : n4154;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:514:25 */
  assign n4158 = n4142 ? n4317 : n4155;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:514:25 */
  assign n4159 = n4142 ? state : n4156;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:514:25 */
  assign n4160 = n4142 ? sda_int : n4157;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:514:25 */
  assign n4162 = n4142 ? 1'b1 : scl_int;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:512:25 */
  assign n4163 = n4139 ? n4317 : n4158;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:512:25 */
  assign n4164 = n4139 ? state : n4159;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:512:25 */
  assign n4166 = n4139 ? 1'b0 : n4160;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:512:25 */
  assign n4167 = n4139 ? scl_int : n4162;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:508:21 */
  assign n4169 = state == 5'b10010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  assign n4170 = {n4169, n4136, n4111, n4060, n4021, n3986, n3945, n3911, n3876, n3829, n3794, n3742, n3707, n3673, n3647, n3563, n3561, n3556, n3551};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n4170)
      19'b1000000000000000000: n4171 = n4316;
      19'b0100000000000000000: n4171 = n4130;
      19'b0010000000000000000: n4171 = n4316;
      19'b0001000000000000000: n4171 = n4316;
      19'b0000100000000000000: n4171 = n4316;
      19'b0000010000000000000: n4171 = n4316;
      19'b0000001000000000000: n4171 = n4316;
      19'b0000000100000000000: n4171 = n4316;
      19'b0000000010000000000: n4171 = n4316;
      19'b0000000001000000000: n4171 = n4316;
      19'b0000000000100000000: n4171 = n4316;
      19'b0000000000010000000: n4171 = n4316;
      19'b0000000000001000000: n4171 = n4316;
      19'b0000000000000100000: n4171 = n4316;
      19'b0000000000000010000: n4171 = n3631;
      19'b0000000000000001000: n4171 = n4316;
      19'b0000000000000000100: n4171 = n4316;
      19'b0000000000000000010: n4171 = n4316;
      19'b0000000000000000001: n4171 = n4316;
      default: n4171 = n4316;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n4170)
      19'b1000000000000000000: n4172 = n4163;
      19'b0100000000000000000: n4172 = n4317;
      19'b0010000000000000000: n4172 = n4317;
      19'b0001000000000000000: n4172 = n4317;
      19'b0000100000000000000: n4172 = n4317;
      19'b0000010000000000000: n4172 = n4317;
      19'b0000001000000000000: n4172 = n4317;
      19'b0000000100000000000: n4172 = n4317;
      19'b0000000010000000000: n4172 = n4317;
      19'b0000000001000000000: n4172 = n4317;
      19'b0000000000100000000: n4172 = n4317;
      19'b0000000000010000000: n4172 = n4317;
      19'b0000000000001000000: n4172 = n4317;
      19'b0000000000000100000: n4172 = n4317;
      19'b0000000000000010000: n4172 = n3632;
      19'b0000000000000001000: n4172 = n4317;
      19'b0000000000000000100: n4172 = n4317;
      19'b0000000000000000010: n4172 = n4317;
      19'b0000000000000000001: n4172 = n4317;
      default: n4172 = n4317;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n4170)
      19'b1000000000000000000: n4178 = n4164;
      19'b0100000000000000000: n4178 = n4131;
      19'b0010000000000000000: n4178 = n4104;
      19'b0001000000000000000: n4178 = n4053;
      19'b0000100000000000000: n4178 = n4016;
      19'b0000010000000000000: n4178 = n3978;
      19'b0000001000000000000: n4178 = n3939;
      19'b0000000100000000000: n4178 = n3906;
      19'b0000000010000000000: n4178 = n3868;
      19'b0000000001000000000: n4178 = n3824;
      19'b0000000000100000000: n4178 = n3785;
      19'b0000000000010000000: n4178 = n3737;
      19'b0000000000001000000: n4178 = n3700;
      19'b0000000000000100000: n4178 = n3668;
      19'b0000000000000010000: n4178 = n3634;
      19'b0000000000000001000: n4178 = 5'b00100;
      19'b0000000000000000100: n4178 = 5'b00011;
      19'b0000000000000000010: n4178 = 5'b00010;
      19'b0000000000000000001: n4178 = 5'b00001;
      default: n4178 = 5'b00101;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n4170)
      19'b1000000000000000000: n4184 = n4166;
      19'b0100000000000000000: n4184 = n4133;
      19'b0010000000000000000: n4184 = n4106;
      19'b0001000000000000000: n4184 = n4055;
      19'b0000100000000000000: n4184 = n4017;
      19'b0000010000000000000: n4184 = n3980;
      19'b0000001000000000000: n4184 = n3941;
      19'b0000000100000000000: n4184 = n3907;
      19'b0000000010000000000: n4184 = n3870;
      19'b0000000001000000000: n4184 = n3825;
      19'b0000000000100000000: n4184 = n3787;
      19'b0000000000010000000: n4184 = n3738;
      19'b0000000000001000000: n4184 = n3702;
      19'b0000000000000100000: n4184 = 1'b1;
      19'b0000000000000010000: n4184 = 1'b1;
      19'b0000000000000001000: n4184 = sda_int;
      19'b0000000000000000100: n4184 = 1'b1;
      19'b0000000000000000010: n4184 = 1'b0;
      19'b0000000000000000001: n4184 = 1'b1;
      default: n4184 = sda_int;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n4170)
      19'b1000000000000000000: n4188 = n4167;
      19'b0100000000000000000: n4188 = n4134;
      19'b0010000000000000000: n4188 = n4107;
      19'b0001000000000000000: n4188 = n4056;
      19'b0000100000000000000: n4188 = n4018;
      19'b0000010000000000000: n4188 = n3982;
      19'b0000001000000000000: n4188 = n3942;
      19'b0000000100000000000: n4188 = n3908;
      19'b0000000010000000000: n4188 = n3871;
      19'b0000000001000000000: n4188 = n3826;
      19'b0000000000100000000: n4188 = n3788;
      19'b0000000000010000000: n4188 = n3739;
      19'b0000000000001000000: n4188 = n3704;
      19'b0000000000000100000: n4188 = n3670;
      19'b0000000000000010000: n4188 = 1'b1;
      19'b0000000000000001000: n4188 = scl_int;
      19'b0000000000000000100: n4188 = scl_int;
      19'b0000000000000000010: n4188 = 1'b1;
      19'b0000000000000000001: n4188 = 1'b0;
      default: n4188 = scl_int;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n4170)
      19'b1000000000000000000: n4190 = n3549;
      19'b0100000000000000000: n4190 = n3549;
      19'b0010000000000000000: n4190 = n3549;
      19'b0001000000000000000: n4190 = n3549;
      19'b0000100000000000000: n4190 = n3549;
      19'b0000010000000000000: n4190 = n3549;
      19'b0000001000000000000: n4190 = n3549;
      19'b0000000100000000000: n4190 = n3549;
      19'b0000000010000000000: n4190 = n3549;
      19'b0000000001000000000: n4190 = n3549;
      19'b0000000000100000000: n4190 = n3549;
      19'b0000000000010000000: n4190 = n3549;
      19'b0000000000001000000: n4190 = n3549;
      19'b0000000000000100000: n4190 = n3549;
      19'b0000000000000010000: n4190 = 2'b00;
      19'b0000000000000001000: n4190 = n3549;
      19'b0000000000000000100: n4190 = n3549;
      19'b0000000000000000010: n4190 = n3549;
      19'b0000000000000000001: n4190 = n3549;
      default: n4190 = n3549;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n4170)
      19'b1000000000000000000: n4191 = bit_cnt;
      19'b0100000000000000000: n4191 = bit_cnt;
      19'b0010000000000000000: n4191 = n4108;
      19'b0001000000000000000: n4191 = n4057;
      19'b0000100000000000000: n4191 = n4019;
      19'b0000010000000000000: n4191 = n3983;
      19'b0000001000000000000: n4191 = bit_cnt;
      19'b0000000100000000000: n4191 = n3909;
      19'b0000000010000000000: n4191 = n3872;
      19'b0000000001000000000: n4191 = n3827;
      19'b0000000000100000000: n4191 = n3789;
      19'b0000000000010000000: n4191 = n3740;
      19'b0000000000001000000: n4191 = n3705;
      19'b0000000000000100000: n4191 = bit_cnt;
      19'b0000000000000010000: n4191 = bit_cnt;
      19'b0000000000000001000: n4191 = bit_cnt;
      19'b0000000000000000100: n4191 = bit_cnt;
      19'b0000000000000000010: n4191 = bit_cnt;
      19'b0000000000000000001: n4191 = bit_cnt;
      default: n4191 = bit_cnt;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n4170)
      19'b1000000000000000000: n4192 = tx_shift;
      19'b0100000000000000000: n4192 = tx_shift;
      19'b0010000000000000000: n4192 = tx_shift;
      19'b0001000000000000000: n4192 = tx_shift;
      19'b0000100000000000000: n4192 = tx_shift;
      19'b0000010000000000000: n4192 = n3984;
      19'b0000001000000000000: n4192 = tx_shift;
      19'b0000000100000000000: n4192 = tx_shift;
      19'b0000000010000000000: n4192 = n3873;
      19'b0000000001000000000: n4192 = tx_shift;
      19'b0000000000100000000: n4192 = n3790;
      19'b0000000000010000000: n4192 = tx_shift;
      19'b0000000000001000000: n4192 = tx_shift;
      19'b0000000000000100000: n4192 = tx_shift;
      19'b0000000000000010000: n4192 = n3635;
      19'b0000000000000001000: n4192 = tx_shift;
      19'b0000000000000000100: n4192 = tx_shift;
      19'b0000000000000000010: n4192 = tx_shift;
      19'b0000000000000000001: n4192 = tx_shift;
      default: n4192 = tx_shift;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n4170)
      19'b1000000000000000000: n4193 = rx_shift;
      19'b0100000000000000000: n4193 = rx_shift;
      19'b0010000000000000000: n4193 = n4109;
      19'b0001000000000000000: n4193 = rx_shift;
      19'b0000100000000000000: n4193 = rx_shift;
      19'b0000010000000000000: n4193 = rx_shift;
      19'b0000001000000000000: n4193 = rx_shift;
      19'b0000000100000000000: n4193 = rx_shift;
      19'b0000000010000000000: n4193 = rx_shift;
      19'b0000000001000000000: n4193 = rx_shift;
      19'b0000000000100000000: n4193 = rx_shift;
      19'b0000000000010000000: n4193 = rx_shift;
      19'b0000000000001000000: n4193 = rx_shift;
      19'b0000000000000100000: n4193 = rx_shift;
      19'b0000000000000010000: n4193 = rx_shift;
      19'b0000000000000001000: n4193 = rx_shift;
      19'b0000000000000000100: n4193 = rx_shift;
      19'b0000000000000000010: n4193 = rx_shift;
      19'b0000000000000000001: n4193 = rx_shift;
      default: n4193 = rx_shift;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n4170)
      19'b1000000000000000000: n4194 = is_read;
      19'b0100000000000000000: n4194 = is_read;
      19'b0010000000000000000: n4194 = is_read;
      19'b0001000000000000000: n4194 = is_read;
      19'b0000100000000000000: n4194 = is_read;
      19'b0000010000000000000: n4194 = is_read;
      19'b0000001000000000000: n4194 = is_read;
      19'b0000000100000000000: n4194 = is_read;
      19'b0000000010000000000: n4194 = is_read;
      19'b0000000001000000000: n4194 = is_read;
      19'b0000000000100000000: n4194 = is_read;
      19'b0000000000010000000: n4194 = is_read;
      19'b0000000000001000000: n4194 = is_read;
      19'b0000000000000100000: n4194 = is_read;
      19'b0000000000000010000: n4194 = n3636;
      19'b0000000000000001000: n4194 = is_read;
      19'b0000000000000000100: n4194 = is_read;
      19'b0000000000000000010: n4194 = is_read;
      19'b0000000000000000001: n4194 = is_read;
      default: n4194 = is_read;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n4170)
      19'b1000000000000000000: n4195 = n3533;
      19'b0100000000000000000: n4195 = n3533;
      19'b0010000000000000000: n4195 = n3533;
      19'b0001000000000000000: n4195 = n3533;
      19'b0000100000000000000: n4195 = n3533;
      19'b0000010000000000000: n4195 = n3533;
      19'b0000001000000000000: n4195 = n3533;
      19'b0000000100000000000: n4195 = n3533;
      19'b0000000010000000000: n4195 = n3533;
      19'b0000000001000000000: n4195 = n3533;
      19'b0000000000100000000: n4195 = n3533;
      19'b0000000000010000000: n4195 = n3533;
      19'b0000000000001000000: n4195 = n3533;
      19'b0000000000000100000: n4195 = n3533;
      19'b0000000000000010000: n4195 = n3637;
      19'b0000000000000001000: n4195 = n3533;
      19'b0000000000000000100: n4195 = n3533;
      19'b0000000000000000010: n4195 = n3533;
      19'b0000000000000000001: n4195 = n3533;
      default: n4195 = n3533;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n4170)
      19'b1000000000000000000: n4196 = scl_drv;
      19'b0100000000000000000: n4196 = scl_drv;
      19'b0010000000000000000: n4196 = scl_drv;
      19'b0001000000000000000: n4196 = scl_drv;
      19'b0000100000000000000: n4196 = scl_drv;
      19'b0000010000000000000: n4196 = scl_drv;
      19'b0000001000000000000: n4196 = scl_drv;
      19'b0000000100000000000: n4196 = scl_drv;
      19'b0000000010000000000: n4196 = scl_drv;
      19'b0000000001000000000: n4196 = scl_drv;
      19'b0000000000100000000: n4196 = scl_drv;
      19'b0000000000010000000: n4196 = scl_drv;
      19'b0000000000001000000: n4196 = scl_drv;
      19'b0000000000000100000: n4196 = scl_drv;
      19'b0000000000000010000: n4196 = scl_drv;
      19'b0000000000000001000: n4196 = scl_drv;
      19'b0000000000000000100: n4196 = scl_drv;
      19'b0000000000000000010: n4196 = n3554;
      19'b0000000000000000001: n4196 = scl_drv;
      default: n4196 = scl_drv;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n4170)
      19'b1000000000000000000: n4197 = sda_drv;
      19'b0100000000000000000: n4197 = sda_drv;
      19'b0010000000000000000: n4197 = sda_drv;
      19'b0001000000000000000: n4197 = sda_drv;
      19'b0000100000000000000: n4197 = sda_drv;
      19'b0000010000000000000: n4197 = sda_drv;
      19'b0000001000000000000: n4197 = sda_drv;
      19'b0000000100000000000: n4197 = sda_drv;
      19'b0000000010000000000: n4197 = sda_drv;
      19'b0000000001000000000: n4197 = sda_drv;
      19'b0000000000100000000: n4197 = sda_drv;
      19'b0000000000010000000: n4197 = sda_drv;
      19'b0000000000001000000: n4197 = sda_drv;
      19'b0000000000000100000: n4197 = sda_drv;
      19'b0000000000000010000: n4197 = sda_drv;
      19'b0000000000000001000: n4197 = sda_drv;
      19'b0000000000000000100: n4197 = n3559;
      19'b0000000000000000010: n4197 = sda_drv;
      19'b0000000000000000001: n4197 = sda_drv;
      default: n4197 = sda_drv;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n4170)
      19'b1000000000000000000: n4199 = st_done;
      19'b0100000000000000000: n4199 = st_done;
      19'b0010000000000000000: n4199 = st_done;
      19'b0001000000000000000: n4199 = st_done;
      19'b0000100000000000000: n4199 = st_done;
      19'b0000010000000000000: n4199 = st_done;
      19'b0000001000000000000: n4199 = st_done;
      19'b0000000100000000000: n4199 = st_done;
      19'b0000000010000000000: n4199 = st_done;
      19'b0000000001000000000: n4199 = st_done;
      19'b0000000000100000000: n4199 = st_done;
      19'b0000000000010000000: n4199 = st_done;
      19'b0000000000001000000: n4199 = st_done;
      19'b0000000000000100000: n4199 = st_done;
      19'b0000000000000010000: n4199 = st_done;
      19'b0000000000000001000: n4199 = 1'b1;
      19'b0000000000000000100: n4199 = st_done;
      19'b0000000000000000010: n4199 = st_done;
      19'b0000000000000000001: n4199 = st_done;
      default: n4199 = st_done;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n4170)
      19'b1000000000000000000: n4200 = is_probe;
      19'b0100000000000000000: n4200 = is_probe;
      19'b0010000000000000000: n4200 = is_probe;
      19'b0001000000000000000: n4200 = is_probe;
      19'b0000100000000000000: n4200 = is_probe;
      19'b0000010000000000000: n4200 = is_probe;
      19'b0000001000000000000: n4200 = is_probe;
      19'b0000000100000000000: n4200 = is_probe;
      19'b0000000010000000000: n4200 = is_probe;
      19'b0000000001000000000: n4200 = is_probe;
      19'b0000000000100000000: n4200 = is_probe;
      19'b0000000000010000000: n4200 = is_probe;
      19'b0000000000001000000: n4200 = is_probe;
      19'b0000000000000100000: n4200 = is_probe;
      19'b0000000000000010000: n4200 = n3638;
      19'b0000000000000001000: n4200 = is_probe;
      19'b0000000000000000100: n4200 = is_probe;
      19'b0000000000000000010: n4200 = is_probe;
      19'b0000000000000000001: n4200 = is_probe;
      default: n4200 = is_probe;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n4170)
      19'b1000000000000000000: n4202 = rec_cnt;
      19'b0100000000000000000: n4202 = rec_cnt;
      19'b0010000000000000000: n4202 = rec_cnt;
      19'b0001000000000000000: n4202 = rec_cnt;
      19'b0000100000000000000: n4202 = rec_cnt;
      19'b0000010000000000000: n4202 = rec_cnt;
      19'b0000001000000000000: n4202 = rec_cnt;
      19'b0000000100000000000: n4202 = rec_cnt;
      19'b0000000010000000000: n4202 = rec_cnt;
      19'b0000000001000000000: n4202 = rec_cnt;
      19'b0000000000100000000: n4202 = rec_cnt;
      19'b0000000000010000000: n4202 = rec_cnt;
      19'b0000000000001000000: n4202 = rec_cnt;
      19'b0000000000000100000: n4202 = n3671;
      19'b0000000000000010000: n4202 = n3640;
      19'b0000000000000001000: n4202 = 4'b0000;
      19'b0000000000000000100: n4202 = rec_cnt;
      19'b0000000000000000010: n4202 = rec_cnt;
      19'b0000000000000000001: n4202 = rec_cnt;
      default: n4202 = rec_cnt;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n4170)
      19'b1000000000000000000: n4203 = rec_tries;
      19'b0100000000000000000: n4203 = rec_tries;
      19'b0010000000000000000: n4203 = rec_tries;
      19'b0001000000000000000: n4203 = rec_tries;
      19'b0000100000000000000: n4203 = rec_tries;
      19'b0000010000000000000: n4203 = rec_tries;
      19'b0000001000000000000: n4203 = rec_tries;
      19'b0000000100000000000: n4203 = rec_tries;
      19'b0000000010000000000: n4203 = rec_tries;
      19'b0000000001000000000: n4203 = rec_tries;
      19'b0000000000100000000: n4203 = rec_tries;
      19'b0000000000010000000: n4203 = rec_tries;
      19'b0000000000001000000: n4203 = rec_tries;
      19'b0000000000000100000: n4203 = rec_tries;
      19'b0000000000000010000: n4203 = n3641;
      19'b0000000000000001000: n4203 = rec_tries;
      19'b0000000000000000100: n4203 = rec_tries;
      19'b0000000000000000010: n4203 = rec_tries;
      19'b0000000000000000001: n4203 = rec_tries;
      default: n4203 = rec_tries;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n4170)
      19'b1000000000000000000: n4204 = recovered_i;
      19'b0100000000000000000: n4204 = recovered_i;
      19'b0010000000000000000: n4204 = recovered_i;
      19'b0001000000000000000: n4204 = recovered_i;
      19'b0000100000000000000: n4204 = recovered_i;
      19'b0000010000000000000: n4204 = recovered_i;
      19'b0000001000000000000: n4204 = recovered_i;
      19'b0000000100000000000: n4204 = recovered_i;
      19'b0000000010000000000: n4204 = recovered_i;
      19'b0000000001000000000: n4204 = recovered_i;
      19'b0000000000100000000: n4204 = recovered_i;
      19'b0000000000010000000: n4204 = recovered_i;
      19'b0000000000001000000: n4204 = recovered_i;
      19'b0000000000000100000: n4204 = recovered_i;
      19'b0000000000000010000: n4204 = n3643;
      19'b0000000000000001000: n4204 = recovered_i;
      19'b0000000000000000100: n4204 = recovered_i;
      19'b0000000000000000010: n4204 = recovered_i;
      19'b0000000000000000001: n4204 = recovered_i;
      default: n4204 = recovered_i;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n4170)
      19'b1000000000000000000: n4205 = anack;
      19'b0100000000000000000: n4205 = anack;
      19'b0010000000000000000: n4205 = anack;
      19'b0001000000000000000: n4205 = anack;
      19'b0000100000000000000: n4205 = anack;
      19'b0000010000000000000: n4205 = anack;
      19'b0000001000000000000: n4205 = anack;
      19'b0000000100000000000: n4205 = anack;
      19'b0000000010000000000: n4205 = anack;
      19'b0000000001000000000: n4205 = anack;
      19'b0000000000100000000: n4205 = n3791;
      19'b0000000000010000000: n4205 = anack;
      19'b0000000000001000000: n4205 = anack;
      19'b0000000000000100000: n4205 = anack;
      19'b0000000000000010000: n4205 = n3644;
      19'b0000000000000001000: n4205 = anack;
      19'b0000000000000000100: n4205 = anack;
      19'b0000000000000000010: n4205 = anack;
      19'b0000000000000000001: n4205 = anack;
      default: n4205 = anack;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n4170)
      19'b1000000000000000000: n4206 = nack_flag;
      19'b0100000000000000000: n4206 = nack_flag;
      19'b0010000000000000000: n4206 = nack_flag;
      19'b0001000000000000000: n4206 = n4058;
      19'b0000100000000000000: n4206 = nack_flag;
      19'b0000010000000000000: n4206 = nack_flag;
      19'b0000001000000000000: n4206 = n3943;
      19'b0000000100000000000: n4206 = nack_flag;
      19'b0000000010000000000: n4206 = n3874;
      19'b0000000001000000000: n4206 = nack_flag;
      19'b0000000000100000000: n4206 = n3792;
      19'b0000000000010000000: n4206 = nack_flag;
      19'b0000000000001000000: n4206 = nack_flag;
      19'b0000000000000100000: n4206 = nack_flag;
      19'b0000000000000010000: n4206 = n3645;
      19'b0000000000000001000: n4206 = nack_flag;
      19'b0000000000000000100: n4206 = nack_flag;
      19'b0000000000000000010: n4206 = nack_flag;
      19'b0000000000000000001: n4206 = nack_flag;
      default: n4206 = nack_flag;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n4170)
      19'b1000000000000000000: n4207 = stuck_flag;
      19'b0100000000000000000: n4207 = stuck_flag;
      19'b0010000000000000000: n4207 = stuck_flag;
      19'b0001000000000000000: n4207 = stuck_flag;
      19'b0000100000000000000: n4207 = stuck_flag;
      19'b0000010000000000000: n4207 = stuck_flag;
      19'b0000001000000000000: n4207 = stuck_flag;
      19'b0000000100000000000: n4207 = stuck_flag;
      19'b0000000010000000000: n4207 = stuck_flag;
      19'b0000000001000000000: n4207 = stuck_flag;
      19'b0000000000100000000: n4207 = stuck_flag;
      19'b0000000000010000000: n4207 = stuck_flag;
      19'b0000000000001000000: n4207 = stuck_flag;
      19'b0000000000000100000: n4207 = stuck_flag;
      19'b0000000000000010000: n4207 = n3596;
      19'b0000000000000001000: n4207 = stuck_flag;
      19'b0000000000000000100: n4207 = stuck_flag;
      19'b0000000000000000010: n4207 = stuck_flag;
      19'b0000000000000000001: n4207 = stuck_flag;
      default: n4207 = stuck_flag;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n4170)
      19'b1000000000000000000: n4208 = scl_low;
      19'b0100000000000000000: n4208 = scl_low;
      19'b0010000000000000000: n4208 = scl_low;
      19'b0001000000000000000: n4208 = scl_low;
      19'b0000100000000000000: n4208 = scl_low;
      19'b0000010000000000000: n4208 = scl_low;
      19'b0000001000000000000: n4208 = scl_low;
      19'b0000000100000000000: n4208 = scl_low;
      19'b0000000010000000000: n4208 = scl_low;
      19'b0000000001000000000: n4208 = scl_low;
      19'b0000000000100000000: n4208 = scl_low;
      19'b0000000000010000000: n4208 = scl_low;
      19'b0000000000001000000: n4208 = scl_low;
      19'b0000000000000100000: n4208 = scl_low;
      19'b0000000000000010000: n4208 = n3597;
      19'b0000000000000001000: n4208 = scl_low;
      19'b0000000000000000100: n4208 = scl_low;
      19'b0000000000000000010: n4208 = scl_low;
      19'b0000000000000000001: n4208 = scl_low;
      default: n4208 = scl_low;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n4170)
      19'b1000000000000000000: n4209 = sda_low;
      19'b0100000000000000000: n4209 = sda_low;
      19'b0010000000000000000: n4209 = sda_low;
      19'b0001000000000000000: n4209 = sda_low;
      19'b0000100000000000000: n4209 = sda_low;
      19'b0000010000000000000: n4209 = sda_low;
      19'b0000001000000000000: n4209 = sda_low;
      19'b0000000100000000000: n4209 = sda_low;
      19'b0000000010000000000: n4209 = sda_low;
      19'b0000000001000000000: n4209 = sda_low;
      19'b0000000000100000000: n4209 = sda_low;
      19'b0000000000010000000: n4209 = sda_low;
      19'b0000000000001000000: n4209 = sda_low;
      19'b0000000000000100000: n4209 = sda_low;
      19'b0000000000000010000: n4209 = n3598;
      19'b0000000000000001000: n4209 = sda_low;
      19'b0000000000000000100: n4209 = sda_low;
      19'b0000000000000000010: n4209 = sda_low;
      19'b0000000000000000001: n4209 = sda_low;
      default: n4209 = sda_low;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n4170)
      19'b1000000000000000000: n4210 = scl_low_cnt;
      19'b0100000000000000000: n4210 = scl_low_cnt;
      19'b0010000000000000000: n4210 = scl_low_cnt;
      19'b0001000000000000000: n4210 = scl_low_cnt;
      19'b0000100000000000000: n4210 = scl_low_cnt;
      19'b0000010000000000000: n4210 = scl_low_cnt;
      19'b0000001000000000000: n4210 = scl_low_cnt;
      19'b0000000100000000000: n4210 = scl_low_cnt;
      19'b0000000010000000000: n4210 = scl_low_cnt;
      19'b0000000001000000000: n4210 = scl_low_cnt;
      19'b0000000000100000000: n4210 = scl_low_cnt;
      19'b0000000000010000000: n4210 = scl_low_cnt;
      19'b0000000000001000000: n4210 = scl_low_cnt;
      19'b0000000000000100000: n4210 = scl_low_cnt;
      19'b0000000000000010000: n4210 = n3599;
      19'b0000000000000001000: n4210 = scl_low_cnt;
      19'b0000000000000000100: n4210 = scl_low_cnt;
      19'b0000000000000000010: n4210 = scl_low_cnt;
      19'b0000000000000000001: n4210 = scl_low_cnt;
      default: n4210 = scl_low_cnt;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:185:17 */
  always @*
    case (n4170)
      19'b1000000000000000000: n4211 = sda_low_cnt;
      19'b0100000000000000000: n4211 = sda_low_cnt;
      19'b0010000000000000000: n4211 = sda_low_cnt;
      19'b0001000000000000000: n4211 = sda_low_cnt;
      19'b0000100000000000000: n4211 = sda_low_cnt;
      19'b0000010000000000000: n4211 = sda_low_cnt;
      19'b0000001000000000000: n4211 = sda_low_cnt;
      19'b0000000100000000000: n4211 = sda_low_cnt;
      19'b0000000010000000000: n4211 = sda_low_cnt;
      19'b0000000001000000000: n4211 = sda_low_cnt;
      19'b0000000000100000000: n4211 = sda_low_cnt;
      19'b0000000000010000000: n4211 = sda_low_cnt;
      19'b0000000000001000000: n4211 = sda_low_cnt;
      19'b0000000000000100000: n4211 = sda_low_cnt;
      19'b0000000000000010000: n4211 = n3600;
      19'b0000000000000001000: n4211 = sda_low_cnt;
      19'b0000000000000000100: n4211 = sda_low_cnt;
      19'b0000000000000000010: n4211 = sda_low_cnt;
      19'b0000000000000000001: n4211 = sda_low_cnt;
      default: n4211 = sda_low_cnt;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n4212 = n3536 ? n4316 : n4171;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n4213 = n3536 ? n4317 : n4172;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n4214 = n3536 ? state : n4178;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n4215 = n3536 ? sda_int : n4184;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n4216 = n3536 ? scl_int : n4188;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n4218 = n3536 ? n3540 : 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n4219 = n3536 ? phase : n4190;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n4220 = n3536 ? bit_cnt : n4191;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n4221 = n3536 ? tx_shift : n4192;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n4222 = n3536 ? rx_shift : n4193;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n4223 = n3536 ? is_read : n4194;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n4224 = n3536 ? n3533 : n4195;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n4225 = n3536 ? scl_drv : n4196;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n4226 = n3536 ? sda_drv : n4197;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n4227 = n3536 ? st_done : n4199;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n4228 = n3536 ? is_probe : n4200;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n4229 = n3536 ? rec_cnt : n4202;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n4230 = n3536 ? rec_tries : n4203;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n4231 = n3536 ? recovered_i : n4204;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n4232 = n3536 ? anack : n4205;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n4233 = n3536 ? nack_flag : n4206;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n4234 = n3536 ? stuck_flag : n4207;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n4235 = n3536 ? scl_low : n4208;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n4236 = n3536 ? sda_low : n4209;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n4237 = n3536 ? scl_low_cnt : n4210;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:174:13 */
  assign n4238 = n3536 ? sda_low_cnt : n4211;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n3530)
    if (n3530)
      n4316 <= 8'b00000000;
    else
      n4316 <= n4212;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n3530)
    if (n3530)
      n4317 <= 1'b0;
    else
      n4317 <= n4213;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n3530)
    if (n3530)
      n4318 <= 5'b00000;
    else
      n4318 <= n4214;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n3530)
    if (n3530)
      n4319 <= 1'b1;
    else
      n4319 <= n4215;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n3530)
    if (n3530)
      n4320 <= 1'b1;
    else
      n4320 <= n4216;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n3530)
    if (n3530)
      n4321 <= 8'b00000000;
    else
      n4321 <= n4218;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n3530)
    if (n3530)
      n4322 <= 2'b00;
    else
      n4322 <= n4219;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n3530)
    if (n3530)
      n4323 <= 3'b111;
    else
      n4323 <= n4220;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n3530)
    if (n3530)
      n4324 <= 8'b00000000;
    else
      n4324 <= n4221;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n3530)
    if (n3530)
      n4325 <= 8'b00000000;
    else
      n4325 <= n4222;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n3530)
    if (n3530)
      n4326 <= 1'b0;
    else
      n4326 <= n4223;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n3530)
    if (n3530)
      n4327 <= 1'b0;
    else
      n4327 <= n4224;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n3530)
    if (n3530)
      n4328 <= 1'b0;
    else
      n4328 <= n4225;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n3530)
    if (n3530)
      n4329 <= 1'b0;
    else
      n4329 <= n4226;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n3530)
    if (n3530)
      n4330 <= 1'b0;
    else
      n4330 <= n4227;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:100:12 */
  assign n4331 = ~n3530;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  assign n4332 = n4331 ? n4228 : is_probe;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk)
    n4333 <= n4332;
  initial
    n4333 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n3530)
    if (n3530)
      n4334 <= 4'b0000;
    else
      n4334 <= n4229;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n3530)
    if (n3530)
      n4335 <= 4'b0000;
    else
      n4335 <= n4230;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n3530)
    if (n3530)
      n4336 <= 1'b0;
    else
      n4336 <= n4231;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:107:12 */
  assign n4337 = ~n3530;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  assign n4338 = n4337 ? n4232 : anack;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk)
    n4339 <= n4338;
  initial
    n4339 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n3530)
    if (n3530)
      n4340 <= 1'b0;
    else
      n4340 <= n4233;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n3530)
    if (n3530)
      n4341 <= 1'b0;
    else
      n4341 <= n4234;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n3530)
    if (n3530)
      n4342 <= 1'b0;
    else
      n4342 <= n4235;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n3530)
    if (n3530)
      n4343 <= 1'b0;
    else
      n4343 <= n4236;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n3530)
    if (n3530)
      n4344 <= 8'b00000000;
    else
      n4344 <= n4237;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:167:9 */
  always @(posedge clk or posedge n3530)
    if (n3530)
      n4345 <= 8'b00000000;
    else
      n4345 <= n4238;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:331:49 */
  assign n4346 = tx_shift[bit_cnt * 1 +: 1]; //(Bmux)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:366:49 */
  assign n4347 = tx_shift[bit_cnt * 1 +: 1]; //(Bmux)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:401:49 */
  assign n4348 = tx_shift[bit_cnt * 1 +: 1]; //(Bmux)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:448:49 */
  assign n4349 = tx_shift[bit_cnt * 1 +: 1]; //(Bmux)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4350 = bit_cnt[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4351 = ~n4350;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4352 = bit_cnt[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4353 = ~n4352;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4354 = n4351 & n4353;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4355 = n4351 & n4352;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4356 = n4350 & n4353;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4357 = n4350 & n4352;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4358 = bit_cnt[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4359 = ~n4358;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4360 = n4354 & n4359;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4361 = n4354 & n4358;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4362 = n4355 & n4359;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4363 = n4355 & n4358;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4364 = n4356 & n4359;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4365 = n4356 & n4358;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4366 = n4357 & n4359;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4367 = n4357 & n4358;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4368 = rx_shift[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4369 = n4360 ? 1'b0 : n4368;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4370 = rx_shift[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4371 = n4361 ? 1'b0 : n4370;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4372 = rx_shift[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4373 = n4362 ? 1'b0 : n4372;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4374 = rx_shift[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4375 = n4363 ? 1'b0 : n4374;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4376 = rx_shift[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4377 = n4364 ? 1'b0 : n4376;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4378 = rx_shift[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4379 = n4365 ? 1'b0 : n4378;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4380 = rx_shift[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4381 = n4366 ? 1'b0 : n4380;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4382 = rx_shift[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4383 = n4367 ? 1'b0 : n4382;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:483:33 */
  assign n4384 = {n4383, n4381, n4379, n4377, n4375, n4373, n4371, n4369};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4385 = bit_cnt[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4386 = ~n4385;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4387 = bit_cnt[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4388 = ~n4387;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4389 = n4386 & n4388;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4390 = n4386 & n4387;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4391 = n4385 & n4388;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4392 = n4385 & n4387;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4393 = bit_cnt[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4394 = ~n4393;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4395 = n4389 & n4394;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4396 = n4389 & n4393;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4397 = n4390 & n4394;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4398 = n4390 & n4393;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4399 = n4391 & n4394;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4400 = n4391 & n4393;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4401 = n4392 & n4394;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4402 = n4392 & n4393;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4403 = rx_shift[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4404 = n4395 ? 1'b1 : n4403;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4405 = rx_shift[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4406 = n4396 ? 1'b1 : n4405;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4407 = rx_shift[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4408 = n4397 ? 1'b1 : n4407;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4409 = rx_shift[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4410 = n4398 ? 1'b1 : n4409;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4411 = rx_shift[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4412 = n4399 ? 1'b1 : n4411;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4413 = rx_shift[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4414 = n4400 ? 1'b1 : n4413;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4415 = rx_shift[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4416 = n4401 ? 1'b1 : n4415;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4417 = rx_shift[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4418 = n4402 ? 1'b1 : n4417;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/i2c_master.vhd:485:33 */
  assign n4419 = {n4418, n4416, n4414, n4412, n4410, n4408, n4406, n4404};
endmodule
