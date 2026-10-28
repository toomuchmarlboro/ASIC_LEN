// DO NOT EDIT. Regenerate with synth/convert_vhdl.sh; see notes/conversion.md.
// Generated from legacy/rtl/adau_sequencer.vhd with patches/0009 applied,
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
  wire [7:0] n3600;
  wire [7:0] n3601;
  wire [7:0] n3602;
  wire [1:0] n3604;
  wire [7:0] n3605;
  localparam [7:0] n3607 = 8'b00010001;
  wire n3612;
  wire n3615;
  wire [31:0] n3616;
  wire n3618;
  wire [31:0] n3619;
  wire [31:0] n3621;
  wire [22:0] n3622;
  wire n3623;
  wire [3:0] n3626;
  wire [3:0] n3627;
  wire [22:0] n3628;
  wire n3630;
  wire n3632;
  wire [3:0] n3634;
  wire n3636;
  wire n3637;
  wire n3638;
  wire [7:0] n3640;
  wire n3643;
  wire n3646;
  wire n3649;
  wire n3652;
  wire [3:0] n3653;
  wire n3654;
  reg n3655;
  wire n3656;
  reg n3657;
  wire n3658;
  reg n3659;
  wire n3660;
  reg n3661;
  wire n3668;
  wire n3670;
  wire [7:0] n3671;
  wire [3:0] n3673;
  wire [3:0] n3674;
  wire n3675;
  wire n3677;
  wire [6:0] n3679;
  wire n3681;
  wire [3:0] n3684;
  wire [6:0] n3685;
  wire n3687;
  wire n3688;
  wire [3:0] n3689;
  wire [6:0] n3690;
  wire n3691;
  wire n3693;
  wire n3694;
  wire n3695;
  wire n3697;
  wire [15:0] n3705;
  wire [15:0] n3707;
  wire [7:0] n3709;
  wire n3711;
  wire [15:0] n3718;
  wire [7:0] n3719;
  wire n3721;
  wire [15:0] n3728;
  wire [15:0] n3729;
  wire [15:0] n3730;
  wire n3738;
  wire n3741;
  wire n3744;
  wire n3747;
  wire [3:0] n3749;
  reg [6:0] n3750;
  wire [7:0] n3751;
  wire [7:0] n3752;
  wire n3754;
  wire [3:0] n3756;
  wire n3758;
  wire n3759;
  wire n3761;
  wire n3762;
  wire n3764;
  wire n3765;
  wire n3767;
  wire [1:0] n3769;
  wire [3:0] n3772;
  wire [1:0] n3774;
  wire [20:0] n3776;
  wire [3:0] n3778;
  wire [3:0] n3780;
  wire [1:0] n3781;
  wire [3:0] n3783;
  wire n3784;
  wire n3785;
  wire [3:0] n3786;
  wire n3787;
  wire [3:0] n3788;
  wire n3789;
  wire n3791;
  wire [31:0] n3792;
  wire n3794;
  wire n3795;
  wire n3796;
  wire [31:0] n3797;
  wire n3799;
  wire n3800;
  wire n3801;
  wire [31:0] n3802;
  wire [31:0] n3804;
  wire [20:0] n3805;
  wire n3806;
  wire [3:0] n3809;
  wire [1:0] n3811;
  wire [3:0] n3813;
  wire [2:0] n3815;
  wire n3817;
  wire [3:0] n3819;
  wire [1:0] n3821;
  wire [3:0] n3823;
  wire [2:0] n3824;
  wire n3826;
  wire n3827;
  wire [3:0] n3828;
  wire [1:0] n3829;
  wire [3:0] n3830;
  wire [2:0] n3831;
  wire n3832;
  wire [20:0] n3833;
  wire n3834;
  wire n3836;
  wire n3844;
  wire n3847;
  wire n3850;
  wire n3853;
  wire [3:0] n3855;
  reg [6:0] n3856;
  wire [6:0] n3859;
  wire [2:0] n3862;
  localparam [95:0] n3864 = 96'b000000010000000000001001000000000001100100000000000000000000000100000101010110110000011000001000;
  wire [2:0] n3868;
  localparam [95:0] n3870 = 96'b000000000000000100000001000000110000010000111111000001010101101100000110000010000000100111111000;
  wire [7:0] n3872;
  wire n3874;
  wire [3:0] n3876;
  wire n3878;
  wire n3879;
  wire n3881;
  wire n3882;
  wire n3884;
  wire n3885;
  wire n3887;
  wire n3888;
  wire [30:0] n3889;
  wire n3892;
  wire n3894;
  wire n3895;
  wire n3896;
  wire [3:0] n3901;
  wire n3903;
  wire n3908;
  wire [3:0] n3913;
  wire n3915;
  wire [3:0] n3916;
  wire n3918;
  wire [3:0] n3923;
  wire n3925;
  wire [2:0] n3928;
  wire n3931;
  wire [3:0] n3936;
  wire [2:0] n3937;
  reg [3:0] n3938;
  reg [3:0] n3939;
  reg [3:0] n3940;
  reg [3:0] n3941;
  reg [3:0] n3943;
  wire n3945;
  wire [3:0] n3950;
  wire [3:0] n3951;
  wire [3:0] n3952;
  wire [3:0] n3953;
  wire [3:0] n3954;
  wire [3:0] n3956;
  wire n3958;
  wire n3960;
  wire [2:0] n3962;
  wire [2:0] n3964;
  wire [2:0] n3965;
  wire [1:0] n3967;
  wire n3968;
  wire n3970;
  wire [7:0] n3972;
  wire n3974;
  wire n3976;
  wire n3977;
  wire n3979;
  wire [7:0] n3981;
  wire n3983;
  wire n3985;
  wire n3986;
  wire [2:0] n3989;
  wire n3992;
  wire [5:0] n3997;
  wire [4:0] n3998;
  wire [4:0] n3999;
  wire [4:0] n4000;
  wire n4001;
  wire n4002;
  wire [5:0] n4003;
  wire n4004;
  wire n4005;
  wire n4006;
  wire n4007;
  wire n4008;
  wire [3:0] n4009;
  wire [3:0] n4010;
  wire [3:0] n4011;
  wire [5:0] n4012;
  wire [5:0] n4013;
  wire n4015;
  wire [7:0] n4016;
  wire n4018;
  wire n4020;
  wire n4022;
  wire n4024;
  wire n4026;
  wire n4028;
  wire n4029;
  wire n4030;
  wire n4032;
  wire n4033;
  wire [7:0] n4034;
  wire n4035;
  wire [7:0] n4036;
  wire n4037;
  wire n4039;
  wire [31:0] n4040;
  wire n4042;
  wire n4043;
  wire [31:0] n4044;
  wire [31:0] n4046;
  wire [3:0] n4047;
  wire [3:0] n4050;
  wire n4052;
  wire [3:0] n4053;
  wire [2:0] n4055;
  wire n4057;
  wire [3:0] n4059;
  wire [2:0] n4060;
  wire n4061;
  wire [3:0] n4062;
  wire n4064;
  wire n4065;
  wire [7:0] n4066;
  wire [7:0] n4067;
  wire [3:0] n4069;
  wire [2:0] n4070;
  wire [5:0] n4071;
  wire n4072;
  wire n4073;
  wire [3:0] n4074;
  wire [1:0] n4075;
  wire n4077;
  wire [3:0] n4078;
  wire n4079;
  wire n4080;
  wire n4081;
  wire n4082;
  wire n4084;
  wire n4085;
  wire n4086;
  wire n4087;
  wire [7:0] n4088;
  wire [7:0] n4089;
  wire [3:0] n4090;
  wire [2:0] n4091;
  wire [5:0] n4092;
  wire n4093;
  wire n4094;
  wire [3:0] n4095;
  wire n4096;
  wire n4097;
  wire n4098;
  wire n4099;
  wire n4100;
  wire n4101;
  wire n4102;
  wire n4104;
  wire n4106;
  wire [31:0] n4107;
  wire n4109;
  wire [31:0] n4110;
  wire [31:0] n4112;
  wire [24:0] n4113;
  wire [3:0] n4115;
  wire [2:0] n4117;
  wire [24:0] n4119;
  wire n4121;
  wire n4122;
  wire n4123;
  wire [24:0] n4124;
  wire n4125;
  wire [3:0] n4127;
  wire [2:0] n4128;
  wire [24:0] n4129;
  wire n4130;
  wire n4132;
  wire n4140;
  wire n4143;
  wire n4146;
  wire n4149;
  wire [3:0] n4151;
  reg [6:0] n4152;
  wire n4154;
  wire n4156;
  wire n4158;
  wire n4160;
  wire [3:0] n4161;
  reg [7:0] n4167;
  wire n4169;
  wire [3:0] n4171;
  wire n4173;
  wire n4174;
  wire n4177;
  wire [3:0] n4179;
  wire n4181;
  wire [15:0] n4182;
  reg n4184;
  reg n4191;
  reg [6:0] n4193;
  reg [7:0] n4194;
  reg [7:0] n4195;
  reg n4198;
  reg n4200;
  reg n4201;
  reg n4202;
  reg [7:0] n4203;
  reg [7:0] n4204;
  reg [3:0] n4211;
  reg [22:0] n4213;
  reg [1:0] n4215;
  reg [3:0] n4217;
  reg [2:0] n4218;
  reg [5:0] n4219;
  reg n4220;
  reg n4222;
  reg [6:0] n4223;
  reg [7:0] n4224;
  reg n4226;
  reg [3:0] n4227;
  reg [3:0] n4228;
  reg n4229;
  reg n4230;
  reg [20:0] n4231;
  reg n4232;
  reg [24:0] n4233;
  reg [1:0] n4234;
  reg n4235;
  reg [3:0] n4236;
  reg [2:0] n4237;
  reg [3:0] n4238;
  reg [3:0] n4239;
  reg [3:0] n4240;
  reg [3:0] n4242;
  reg n4368;
  reg n4369;
  reg [6:0] n4370;
  reg [7:0] n4371;
  reg [7:0] n4372;
  reg n4373;
  reg n4374;
  reg n4375;
  reg n4376;
  reg [7:0] n4377;
  reg [7:0] n4378;
  reg [3:0] n4379;
  reg [22:0] n4380;
  reg [1:0] n4381;
  reg [3:0] n4382;
  reg [2:0] n4383;
  wire n4384;
  wire [5:0] n4385;
  reg [5:0] n4386;
  reg n4387;
  reg n4388;
  reg [6:0] n4389;
  reg [7:0] n4390;
  reg n4391;
  reg [3:0] n4392;
  reg [3:0] n4393;
  reg n4394;
  reg n4395;
  reg [20:0] n4396;
  reg n4397;
  reg [24:0] n4398;
  reg [1:0] n4399;
  reg n4400;
  reg [3:0] n4401;
  reg [2:0] n4402;
  reg [3:0] n4403;
  reg [3:0] n4404;
  reg [3:0] n4405;
  reg [3:0] n4406;
  wire [15:0] n4409; // mem_rd
  wire [7:0] n4412; // mem_rd
  wire [7:0] n4415; // mem_rd
  wire [87:0] n4416;
  wire [127:0] n4418;
  wire [15:0] n4419;
  wire [7:0] n4420;
  wire [87:0] n4421;
  wire [127:0] n4423;
  wire [15:0] n4424;
  wire [7:0] n4425;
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
  wire n4438;
  wire n4439;
  wire n4440;
  wire n4441;
  wire [3:0] n4442;
  wire n4443;
  wire n4444;
  wire n4445;
  wire n4446;
  wire n4447;
  wire n4448;
  wire n4449;
  wire n4450;
  wire n4451;
  wire n4452;
  wire n4453;
  wire n4454;
  wire n4455;
  wire n4456;
  wire n4457;
  wire n4458;
  wire [3:0] n4459;
  wire n4460;
  wire n4461;
  wire n4462;
  wire n4463;
  wire n4464;
  wire n4465;
  wire n4466;
  wire n4467;
  wire n4468;
  wire n4469;
  wire n4470;
  wire n4471;
  wire n4472;
  wire n4473;
  wire n4474;
  wire n4475;
  wire [3:0] n4476;
  wire n4477;
  wire n4478;
  wire n4479;
  wire n4480;
  wire n4481;
  wire n4482;
  wire n4483;
  wire n4484;
  wire n4485;
  wire n4486;
  wire n4487;
  wire n4488;
  wire n4489;
  wire n4490;
  wire n4491;
  wire n4492;
  wire [3:0] n4493;
  wire [127:0] n4495;
  wire [15:0] n4496;
  wire [7:0] n4497;
  wire n4498;
  wire n4499;
  wire n4500;
  wire n4501;
  wire n4502;
  wire n4503;
  wire n4504;
  wire n4505;
  wire n4506;
  wire n4507;
  wire n4508;
  wire n4509;
  wire n4510;
  wire n4511;
  wire n4512;
  wire n4513;
  wire [3:0] n4514;
  wire n4515;
  wire n4516;
  wire n4517;
  wire n4518;
  wire n4519;
  wire n4520;
  wire n4521;
  wire n4522;
  wire n4523;
  wire n4524;
  wire n4525;
  wire n4526;
  wire n4527;
  wire n4528;
  wire n4529;
  wire n4530;
  wire [3:0] n4531;
  wire [127:0] n4533;
  wire [15:0] n4534;
  wire [7:0] n4535;
  wire n4536;
  wire n4537;
  wire n4538;
  wire n4539;
  wire n4540;
  wire n4541;
  wire n4542;
  wire n4543;
  wire n4544;
  wire n4545;
  wire n4546;
  wire n4547;
  wire n4548;
  wire n4549;
  wire n4550;
  wire n4551;
  wire n4552;
  wire n4553;
  wire n4554;
  wire n4555;
  wire n4556;
  wire n4557;
  wire n4558;
  wire n4559;
  wire n4560;
  wire n4561;
  wire n4562;
  wire [5:0] n4563;
  assign boot_done = boot_done_i; //(module output)
  assign udp_ack = n4368; //(module output)
  assign i2c_ena = n4369; //(module output)
  assign i2c_addr = n4370; //(module output)
  assign i2c_reg_addr = n4371; //(module output)
  assign i2c_data_wr = n4372; //(module output)
  assign i2c_rd_mode = n4373; //(module output)
  assign i2c_probe = n4374; //(module output)
  assign i2c_fault = n4375; //(module output)
  assign adc_pll_lock = n4376; //(module output)
  assign adc_cfg_ok = cfg_ok_i; //(module output)
  assign dbg_rd_pll = n4377; //(module output)
  assign dbg_rd_sai = n4378; //(module output)
  assign dbg_scan_cnt = found_cnt; //(module output)
  assign dbg_scan_addr = n3607; //(module output)
  assign dbg_scan_mask = n3600; //(module output)
  assign dbg_ot = n3601; //(module output)
  assign dbg_health = n3602; //(module output)
  assign dbg_vfy_mask = n3605; //(module output)
  /*# adau_sequencer.vhd:90:12 */
  assign state = n4379; // (signal)
  /*# adau_sequencer.vhd:93:12 */
  assign delay_cnt = n4380; // (signal)
  /*# adau_sequencer.vhd:94:12 */
  assign adc_idx = n4381; // (signal)
  /*# adau_sequencer.vhd:95:12 */
  assign reg_idx = n4382; // (signal)
  /*# adau_sequencer.vhd:96:12 */
  assign vfy_idx = n4383; // (signal)
  /*# adau_sequencer.vhd:109:12 */
  always @*
    vfy_mask = n4386; // (isignal)
  initial
    vfy_mask = 6'b000000;
  /*# adau_sequencer.vhd:110:12 */
  assign cfg_ok_i = n4387; // (signal)
  /*# adau_sequencer.vhd:111:12 */
  assign boot_done_i = n4388; // (signal)
  /*# adau_sequencer.vhd:112:12 */
  assign scan_addr = n4389; // (signal)
  /*# adau_sequencer.vhd:113:12 */
  assign found_cnt = n4390; // (signal)
  /*# adau_sequencer.vhd:115:12 */
  assign scanned = n4391; // (signal)
  /*# adau_sequencer.vhd:120:12 */
  always @*
    try_cnt = n4392; // (isignal)
  initial
    try_cnt = 4'b0000;
  /*# adau_sequencer.vhd:121:12 */
  always @*
    adr_mask = n4393; // (isignal)
  initial
    adr_mask = 4'b0000;
  /*# adau_sequencer.vhd:125:12 */
  always @*
    scan_bad = n4394; // (isignal)
  initial
    scan_bad = 1'b0;
  /*# adau_sequencer.vhd:187:12 */
  always @*
    srst_pass = n4395; // (isignal)
  initial
    srst_pass = 1'b1;
  /*# adau_sequencer.vhd:204:12 */
  always @*
    settle_cnt = n4396; // (isignal)
  initial
    settle_cnt = 21'b000000000000000000000;
  /*# adau_sequencer.vhd:205:12 */
  always @*
    pwup_pass = n4397; // (isignal)
  initial
    pwup_pass = 1'b0;
  /*# adau_sequencer.vhd:208:12 */
  always @*
    poll_cnt = n4398; // (isignal)
  initial
    poll_cnt = 25'b0000000000000000000000000;
  /*# adau_sequencer.vhd:209:12 */
  always @*
    poll_idx = n4399; // (isignal)
  initial
    poll_idx = 2'b00;
  /*# adau_sequencer.vhd:210:12 */
  always @*
    polling = n4400; // (isignal)
  initial
    polling = 1'b0;
  /*# adau_sequencer.vhd:212:12 */
  always @*
    pll_mask = n4401; // (isignal)
  initial
    pll_mask = 4'b0000;
  /*# adau_sequencer.vhd:245:12 */
  always @*
    poll_reg = n4402; // (isignal)
  initial
    poll_reg = 3'b000;
  /*# adau_sequencer.vhd:246:12 */
  always @*
    clip_ever = n4403; // (isignal)
  initial
    clip_ever = 4'b0000;
  /*# adau_sequencer.vhd:247:12 */
  always @*
    cfg_bad = n4404; // (isignal)
  initial
    cfg_bad = 4'b0000;
  /*# adau_sequencer.vhd:253:12 */
  always @*
    pll_lost = n4405; // (isignal)
  initial
    pll_lost = 4'b0000;
  /*# adau_sequencer.vhd:256:12 */
  always @*
    ot_ever = n4406; // (isignal)
  initial
    ot_ever = 4'b0000;
  /*# adau_sequencer.vhd:471:31 */
  assign n3600 = {pll_mask, adr_mask};
  /*# adau_sequencer.vhd:474:30 */
  assign n3601 = {ot_ever, pll_lost};
  /*# adau_sequencer.vhd:475:30 */
  assign n3602 = {cfg_bad, clip_ever};
  /*# adau_sequencer.vhd:476:31 */
  assign n3604 = {scan_bad, 1'b0};
  /*# adau_sequencer.vhd:476:37 */
  assign n3605 = {n3604, vfy_mask};
  /*# adau_sequencer.vhd:487:18 */
  assign n3612 = ~rst_n;
  /*# adau_sequencer.vhd:543:17 */
  assign n3615 = state == 4'b0000;
  /*# adau_sequencer.vhd:552:34 */
  assign n3616 = {9'b0, delay_cnt};  // uext
  /*# adau_sequencer.vhd:552:34 */
  assign n3618 = $signed(n3616) < $signed(32'b00000000011100100111000011100000);
  /*# adau_sequencer.vhd:553:48 */
  assign n3619 = {9'b0, delay_cnt};  // uext
  /*# adau_sequencer.vhd:553:48 */
  assign n3621 = n3619 + 32'b00000000000000000000000000000001;
  /*# adau_sequencer.vhd:553:38 */
  assign n3622 = n3621[22:0];  // trunc
  /*# adau_sequencer.vhd:554:35 */
  assign n3623 = ~scanned;
  /*# adau_sequencer.vhd:554:21 */
  assign n3626 = n3623 ? 4'b0010 : 4'b0101;
  /*# adau_sequencer.vhd:552:21 */
  assign n3627 = n3618 ? state : n3626;
  /*# adau_sequencer.vhd:552:21 */
  assign n3628 = n3618 ? n3622 : delay_cnt;
  /*# adau_sequencer.vhd:550:17 */
  assign n3630 = state == 4'b0001;
  /*# adau_sequencer.vhd:566:17 */
  assign n3632 = state == 4'b0010;
  /*# adau_sequencer.vhd:574:21 */
  assign n3634 = i2c_busy ? 4'b0100 : state;
  /*# adau_sequencer.vhd:573:17 */
  assign n3636 = state == 4'b0011;
  /*# adau_sequencer.vhd:579:33 */
  assign n3637 = ~i2c_busy;
  /*# adau_sequencer.vhd:580:42 */
  assign n3638 = ~i2c_addr_nack;
  /*# adau_sequencer.vhd:581:52 */
  assign n3640 = found_cnt + 8'b00000001;
  /*# adau_sequencer.vhd:583:33 */
  assign n3643 = scan_addr == 7'b0010001;
  /*# adau_sequencer.vhd:584:33 */
  assign n3646 = scan_addr == 7'b0110001;
  /*# adau_sequencer.vhd:585:33 */
  assign n3649 = scan_addr == 7'b1010001;
  /*# adau_sequencer.vhd:586:33 */
  assign n3652 = scan_addr == 7'b1110001;
  /*# adau_sequencer.vhd:582:29 */
  assign n3653 = {n3652, n3649, n3646, n3643};
  /*# adau_sequencer.vhd:121:12 */
  assign n3654 = adr_mask[0]; // extract
  /*# adau_sequencer.vhd:582:29 */
  always @*
    case (n3653)
      4'b1000: n3655 = n3654;
      4'b0100: n3655 = n3654;
      4'b0010: n3655 = n3654;
      4'b0001: n3655 = 1'b1;
      default: n3655 = n3654;
    endcase
  /*# adau_sequencer.vhd:121:12 */
  assign n3656 = adr_mask[1]; // extract
  /*# adau_sequencer.vhd:582:29 */
  always @*
    case (n3653)
      4'b1000: n3657 = n3656;
      4'b0100: n3657 = n3656;
      4'b0010: n3657 = 1'b1;
      4'b0001: n3657 = n3656;
      default: n3657 = n3656;
    endcase
  /*# adau_sequencer.vhd:121:12 */
  assign n3658 = adr_mask[2]; // extract
  /*# adau_sequencer.vhd:582:29 */
  always @*
    case (n3653)
      4'b1000: n3659 = n3658;
      4'b0100: n3659 = 1'b1;
      4'b0010: n3659 = n3658;
      4'b0001: n3659 = n3658;
      default: n3659 = n3658;
    endcase
  /*# adau_sequencer.vhd:121:12 */
  assign n3660 = adr_mask[3]; // extract
  /*# adau_sequencer.vhd:582:29 */
  always @*
    case (n3653)
      4'b1000: n3661 = 1'b1;
      4'b0100: n3661 = n3660;
      4'b0010: n3661 = n3660;
      4'b0001: n3661 = n3660;
      default: n3661 = n3660;
    endcase
  /*# adau_sequencer.vhd:596:42 */
  assign n3668 = $unsigned(found_cnt) >= $unsigned(8'b00000100);
  /*# adau_sequencer.vhd:579:21 */
  assign n3670 = n3695 ? 1'b1 : scan_bad;
  /*# adau_sequencer.vhd:579:21 */
  assign n3671 = n3691 ? n3640 : found_cnt;
  /*# adau_sequencer.vhd:580:25 */
  assign n3673 = {n3661, n3659, n3657, n3655};
  /*# adau_sequencer.vhd:579:21 */
  assign n3674 = n3694 ? n3673 : adr_mask;
  /*# adau_sequencer.vhd:580:25 */
  assign n3675 = n3668 & n3638;
  /*# adau_sequencer.vhd:604:38 */
  assign n3677 = scan_addr == 7'b1111111;
  /*# adau_sequencer.vhd:609:52 */
  assign n3679 = scan_addr + 7'b0000001;
  /*# adau_sequencer.vhd:579:21 */
  assign n3681 = n3688 ? 1'b0 : n4374;
  /*# adau_sequencer.vhd:604:25 */
  assign n3684 = n3677 ? 4'b0101 : 4'b0010;
  /*# adau_sequencer.vhd:604:25 */
  assign n3685 = n3677 ? scan_addr : n3679;
  /*# adau_sequencer.vhd:579:21 */
  assign n3687 = n3693 ? 1'b1 : scanned;
  /*# adau_sequencer.vhd:579:21 */
  assign n3688 = n3677 & n3637;
  /*# adau_sequencer.vhd:579:21 */
  assign n3689 = n3637 ? n3684 : state;
  /*# adau_sequencer.vhd:579:21 */
  assign n3690 = n3637 ? n3685 : scan_addr;
  /*# adau_sequencer.vhd:579:21 */
  assign n3691 = n3638 & n3637;
  /*# adau_sequencer.vhd:579:21 */
  assign n3693 = n3677 & n3637;
  /*# adau_sequencer.vhd:579:21 */
  assign n3694 = n3638 & n3637;
  /*# adau_sequencer.vhd:579:21 */
  assign n3695 = n3675 & n3637;
  /*# adau_sequencer.vhd:578:17 */
  assign n3697 = state == 4'b0100;
  /*# adau_sequencer.vhd:619:21 */
  assign n3705 = pwup_pass ? 16'b0000000000000001 : n4409;
  /*# adau_sequencer.vhd:617:21 */
  assign n3707 = srst_pass ? 16'b0000000010000000 : n3705;
  /*# adau_sequencer.vhd:675:41 */
  assign n3709 = n3707[15:8]; // extract
  /*# adau_sequencer.vhd:675:55 */
  assign n3711 = n3709 == 8'b00000111;
  /*# adau_sequencer.vhd:676:52 */
  assign n3718 = {8'b00000111, n4412};
  /*# adau_sequencer.vhd:677:44 */
  assign n3719 = n3707[15:8]; // extract
  /*# adau_sequencer.vhd:677:58 */
  assign n3721 = n3719 == 8'b00001000;
  /*# adau_sequencer.vhd:678:52 */
  assign n3728 = {8'b00001000, n4415};
  /*# adau_sequencer.vhd:677:21 */
  assign n3729 = n3721 ? n3728 : n3707;
  /*# adau_sequencer.vhd:675:21 */
  assign n3730 = n3711 ? n3718 : n3729;
  /*# adau_sequencer.vhd:458:13 */
  assign n3738 = adc_idx == 2'b00;
  /*# adau_sequencer.vhd:459:13 */
  assign n3741 = adc_idx == 2'b01;
  /*# adau_sequencer.vhd:460:13 */
  assign n3744 = adc_idx == 2'b10;
  /*# adau_sequencer.vhd:461:13 */
  assign n3747 = adc_idx == 2'b11;
  /*# adau_sequencer.vhd:457:9 */
  assign n3749 = {n3747, n3744, n3741, n3738};
  /*# adau_sequencer.vhd:457:9 */
  always @*
    case (n3749)
      4'b1000: n3750 = 7'b1110001;
      4'b0100: n3750 = 7'b1010001;
      4'b0010: n3750 = 7'b0110001;
      4'b0001: n3750 = 7'b0010001;
      default: n3750 = 7'b0000000;
    endcase
  /*# adau_sequencer.vhd:682:54 */
  assign n3751 = n3730[15:8]; // extract
  /*# adau_sequencer.vhd:683:54 */
  assign n3752 = n3730[7:0]; // extract
  /*# adau_sequencer.vhd:614:17 */
  assign n3754 = state == 4'b0101;
  /*# adau_sequencer.vhd:690:21 */
  assign n3756 = i2c_busy ? 4'b0111 : state;
  /*# adau_sequencer.vhd:688:17 */
  assign n3758 = state == 4'b0110;
  /*# adau_sequencer.vhd:696:33 */
  assign n3759 = ~i2c_busy;
  /*# adau_sequencer.vhd:696:21 */
  assign n3761 = n3785 ? 1'b1 : n4375;
  /*# adau_sequencer.vhd:705:44 */
  assign n3762 = srst_pass | pwup_pass;
  /*# adau_sequencer.vhd:706:39 */
  assign n3764 = reg_idx == 4'b1010;
  /*# adau_sequencer.vhd:706:28 */
  assign n3765 = n3762 | n3764;
  /*# adau_sequencer.vhd:708:40 */
  assign n3767 = adc_idx == 2'b11;
  /*# adau_sequencer.vhd:716:52 */
  assign n3769 = adc_idx + 2'b01;
  /*# adau_sequencer.vhd:708:29 */
  assign n3772 = n3767 ? 4'b1000 : 4'b0101;
  /*# adau_sequencer.vhd:708:29 */
  assign n3774 = n3767 ? 2'b00 : n3769;
  /*# adau_sequencer.vhd:696:21 */
  assign n3776 = n3789 ? 21'b000000000000000000000 : settle_cnt;
  /*# adau_sequencer.vhd:720:48 */
  assign n3778 = reg_idx + 4'b0001;
  /*# adau_sequencer.vhd:705:25 */
  assign n3780 = n3765 ? n3772 : 4'b0101;
  /*# adau_sequencer.vhd:696:21 */
  assign n3781 = n3787 ? n3774 : adc_idx;
  /*# adau_sequencer.vhd:705:25 */
  assign n3783 = n3765 ? 4'b0000 : n3778;
  /*# adau_sequencer.vhd:705:25 */
  assign n3784 = n3767 & n3765;
  /*# adau_sequencer.vhd:696:21 */
  assign n3785 = i2c_ack_error & n3759;
  /*# adau_sequencer.vhd:696:21 */
  assign n3786 = n3759 ? n3780 : state;
  /*# adau_sequencer.vhd:696:21 */
  assign n3787 = n3765 & n3759;
  /*# adau_sequencer.vhd:696:21 */
  assign n3788 = n3759 ? n3783 : reg_idx;
  /*# adau_sequencer.vhd:696:21 */
  assign n3789 = n3784 & n3759;
  /*# adau_sequencer.vhd:694:17 */
  assign n3791 = state == 4'b0111;
  /*# adau_sequencer.vhd:733:56 */
  assign n3792 = {11'b0, settle_cnt};  // uext
  /*# adau_sequencer.vhd:733:56 */
  assign n3794 = $signed(n3792) < $signed(32'b00000000000000001100001101010000);
  /*# adau_sequencer.vhd:733:41 */
  assign n3795 = n3794 & srst_pass;
  /*# adau_sequencer.vhd:734:38 */
  assign n3796 = ~srst_pass;
  /*# adau_sequencer.vhd:734:59 */
  assign n3797 = {11'b0, settle_cnt};  // uext
  /*# adau_sequencer.vhd:734:59 */
  assign n3799 = $signed(n3797) < $signed(32'b00000000000101101110001101100000);
  /*# adau_sequencer.vhd:734:44 */
  assign n3800 = n3799 & n3796;
  /*# adau_sequencer.vhd:734:24 */
  assign n3801 = n3795 | n3800;
  /*# adau_sequencer.vhd:735:50 */
  assign n3802 = {11'b0, settle_cnt};  // uext
  /*# adau_sequencer.vhd:735:50 */
  assign n3804 = n3802 + 32'b00000000000000000000000000000001;
  /*# adau_sequencer.vhd:735:39 */
  assign n3805 = n3804[20:0];  // trunc
  /*# adau_sequencer.vhd:742:37 */
  assign n3806 = ~pwup_pass;
  /*# adau_sequencer.vhd:742:21 */
  assign n3809 = n3806 ? 4'b0101 : 4'b1001;
  /*# adau_sequencer.vhd:742:21 */
  assign n3811 = n3806 ? 2'b00 : adc_idx;
  /*# adau_sequencer.vhd:742:21 */
  assign n3813 = n3806 ? 4'b1011 : reg_idx;
  /*# adau_sequencer.vhd:742:21 */
  assign n3815 = n3806 ? vfy_idx : 3'b000;
  /*# adau_sequencer.vhd:742:21 */
  assign n3817 = n3806 ? 1'b1 : pwup_pass;
  /*# adau_sequencer.vhd:736:21 */
  assign n3819 = srst_pass ? 4'b0101 : n3809;
  /*# adau_sequencer.vhd:736:21 */
  assign n3821 = srst_pass ? 2'b00 : n3811;
  /*# adau_sequencer.vhd:736:21 */
  assign n3823 = srst_pass ? 4'b0000 : n3813;
  /*# adau_sequencer.vhd:736:21 */
  assign n3824 = srst_pass ? vfy_idx : n3815;
  /*# adau_sequencer.vhd:736:21 */
  assign n3826 = srst_pass ? 1'b0 : srst_pass;
  /*# adau_sequencer.vhd:736:21 */
  assign n3827 = srst_pass ? pwup_pass : n3817;
  /*# adau_sequencer.vhd:733:21 */
  assign n3828 = n3801 ? state : n3819;
  /*# adau_sequencer.vhd:733:21 */
  assign n3829 = n3801 ? adc_idx : n3821;
  /*# adau_sequencer.vhd:733:21 */
  assign n3830 = n3801 ? reg_idx : n3823;
  /*# adau_sequencer.vhd:733:21 */
  assign n3831 = n3801 ? vfy_idx : n3824;
  /*# adau_sequencer.vhd:733:21 */
  assign n3832 = n3801 ? srst_pass : n3826;
  /*# adau_sequencer.vhd:733:21 */
  assign n3833 = n3801 ? n3805 : settle_cnt;
  /*# adau_sequencer.vhd:733:21 */
  assign n3834 = n3801 ? pwup_pass : n3827;
  /*# adau_sequencer.vhd:725:17 */
  assign n3836 = state == 4'b1000;
  /*# adau_sequencer.vhd:458:13 */
  assign n3844 = poll_idx == 2'b00;
  /*# adau_sequencer.vhd:459:13 */
  assign n3847 = poll_idx == 2'b01;
  /*# adau_sequencer.vhd:460:13 */
  assign n3850 = poll_idx == 2'b10;
  /*# adau_sequencer.vhd:461:13 */
  assign n3853 = poll_idx == 2'b11;
  /*# adau_sequencer.vhd:457:9 */
  assign n3855 = {n3853, n3850, n3847, n3844};
  /*# adau_sequencer.vhd:457:9 */
  always @*
    case (n3855)
      4'b1000: n3856 = 7'b1110001;
      4'b0100: n3856 = 7'b1010001;
      4'b0010: n3856 = 7'b0110001;
      4'b0001: n3856 = 7'b0010001;
      default: n3856 = 7'b0000000;
    endcase
  /*# adau_sequencer.vhd:762:21 */
  assign n3859 = polling ? n3856 : 7'b0010001;
  /*# adau_sequencer.vhd:776:51 */
  assign n3862 = 3'b101 - poll_reg;
  /*# adau_sequencer.vhd:778:50 */
  assign n3868 = 3'b101 - vfy_idx;
  /*# adau_sequencer.vhd:775:21 */
  assign n3872 = polling ? n4420 : n4425;
  /*# adau_sequencer.vhd:758:17 */
  assign n3874 = state == 4'b1001;
  /*# adau_sequencer.vhd:784:21 */
  assign n3876 = i2c_busy ? 4'b1011 : state;
  /*# adau_sequencer.vhd:783:17 */
  assign n3878 = state == 4'b1010;
  /*# adau_sequencer.vhd:789:33 */
  assign n3879 = ~i2c_busy;
  /*# adau_sequencer.vhd:789:21 */
  assign n3881 = n4086 ? 1'b1 : n4375;
  /*# adau_sequencer.vhd:803:46 */
  assign n3882 = ~i2c_addr_nack;
  /*# adau_sequencer.vhd:804:48 */
  assign n3884 = i2c_data_rd != 8'b11111111;
  /*# adau_sequencer.vhd:804:32 */
  assign n3885 = n3884 & n3882;
  /*# adau_sequencer.vhd:805:48 */
  assign n3887 = i2c_data_rd != 8'b00000000;
  /*# adau_sequencer.vhd:805:32 */
  assign n3888 = n3887 & n3885;
  /*# adau_sequencer.vhd:806:38 */
  assign n3889 = {28'b0, poll_reg};  // uext
  /*# adau_sequencer.vhd:808:86 */
  assign n3892 = i2c_data_rd[7]; // extract
  /*# adau_sequencer.vhd:809:55 */
  assign n3894 = i2c_data_rd[7]; // extract
  /*# adau_sequencer.vhd:809:59 */
  assign n3895 = ~n3894;
  /*# adau_sequencer.vhd:809:65 */
  assign n3896 = boot_done_i & n3895;
  /*# adau_sequencer.vhd:809:41 */
  assign n3901 = n3896 ? n4459 : pll_lost;
  /*# adau_sequencer.vhd:807:37 */
  assign n3903 = n3889 == 31'b0000000000000000000000000000000;
  /*# adau_sequencer.vhd:814:55 */
  assign n3908 = i2c_data_rd[0]; // extract
  /*# adau_sequencer.vhd:814:41 */
  assign n3913 = n3908 ? n4476 : ot_ever;
  /*# adau_sequencer.vhd:812:37 */
  assign n3915 = n3889 == 31'b0000000000000000000000000000001;
  /*# adau_sequencer.vhd:818:55 */
  assign n3916 = i2c_data_rd[3:0]; // extract
  /*# adau_sequencer.vhd:818:68 */
  assign n3918 = n3916 != 4'b0000;
  /*# adau_sequencer.vhd:818:41 */
  assign n3923 = n3918 ? n4493 : clip_ever;
  /*# adau_sequencer.vhd:817:37 */
  assign n3925 = n3889 == 31'b0000000000000000000000000000010;
  /*# adau_sequencer.vhd:823:57 */
  assign n3928 = 3'b101 - poll_reg;
  /*# adau_sequencer.vhd:823:44 */
  assign n3931 = i2c_data_rd != n4497;
  /*# adau_sequencer.vhd:822:41 */
  assign n3936 = n3931 ? n4514 : cfg_bad;
  /*# adau_sequencer.vhd:806:33 */
  assign n3937 = {n3925, n3915, n3903};
  /*# adau_sequencer.vhd:806:33 */
  always @*
    case (n3937)
      3'b100: n3938 = pll_mask;
      3'b010: n3938 = pll_mask;
      3'b001: n3938 = n4442;
      default: n3938 = pll_mask;
    endcase
  /*# adau_sequencer.vhd:806:33 */
  always @*
    case (n3937)
      3'b100: n3939 = n3923;
      3'b010: n3939 = clip_ever;
      3'b001: n3939 = clip_ever;
      default: n3939 = clip_ever;
    endcase
  /*# adau_sequencer.vhd:806:33 */
  always @*
    case (n3937)
      3'b100: n3940 = cfg_bad;
      3'b010: n3940 = cfg_bad;
      3'b001: n3940 = cfg_bad;
      default: n3940 = n3936;
    endcase
  /*# adau_sequencer.vhd:806:33 */
  always @*
    case (n3937)
      3'b100: n3941 = pll_lost;
      3'b010: n3941 = pll_lost;
      3'b001: n3941 = n3901;
      default: n3941 = pll_lost;
    endcase
  /*# adau_sequencer.vhd:806:33 */
  always @*
    case (n3937)
      3'b100: n3943 = ot_ever;
      3'b010: n3943 = n3913;
      3'b001: n3943 = ot_ever;
      default: n3943 = ot_ever;
    endcase
  /*# adau_sequencer.vhd:827:44 */
  assign n3945 = poll_reg == 3'b000;
  /*# adau_sequencer.vhd:827:29 */
  assign n3950 = n3945 ? n4531 : pll_mask;
  /*# adau_sequencer.vhd:803:29 */
  assign n3951 = n3888 ? n3938 : n3950;
  /*# adau_sequencer.vhd:789:21 */
  assign n3952 = n4100 ? n3939 : clip_ever;
  /*# adau_sequencer.vhd:789:21 */
  assign n3953 = n4101 ? n3940 : cfg_bad;
  /*# adau_sequencer.vhd:789:21 */
  assign n3954 = n4102 ? n3941 : pll_lost;
  /*# adau_sequencer.vhd:789:21 */
  assign n3956 = n4104 ? n3943 : ot_ever;
  /*# adau_sequencer.vhd:831:41 */
  assign n3958 = poll_idx == 2'b11;
  /*# adau_sequencer.vhd:832:45 */
  assign n3960 = poll_reg == 3'b101;
  /*# adau_sequencer.vhd:835:58 */
  assign n3962 = poll_reg + 3'b001;
  /*# adau_sequencer.vhd:832:33 */
  assign n3964 = n3960 ? 3'b000 : n3962;
  /*# adau_sequencer.vhd:789:21 */
  assign n3965 = n4099 ? n3964 : poll_reg;
  /*# adau_sequencer.vhd:841:54 */
  assign n3967 = poll_idx + 2'b01;
  /*# adau_sequencer.vhd:849:46 */
  assign n3968 = ~i2c_addr_nack;
  /*# adau_sequencer.vhd:850:44 */
  assign n3970 = vfy_idx == 3'b001;
  /*# adau_sequencer.vhd:851:53 */
  assign n3972 = i2c_data_rd & 8'b01111111;
  /*# adau_sequencer.vhd:852:40 */
  assign n3974 = n3972 == 8'b00000011;
  /*# adau_sequencer.vhd:109:12 */
  assign n3976 = vfy_mask[1]; // extract
  /*# adau_sequencer.vhd:851:37 */
  assign n3977 = n3974 ? 1'b1 : n3976;
  /*# adau_sequencer.vhd:855:47 */
  assign n3979 = vfy_idx == 3'b101;
  /*# adau_sequencer.vhd:856:53 */
  assign n3981 = i2c_data_rd & 8'b11111110;
  /*# adau_sequencer.vhd:857:40 */
  assign n3983 = n3981 == 8'b11111000;
  /*# adau_sequencer.vhd:109:12 */
  assign n3985 = vfy_mask[5]; // extract
  /*# adau_sequencer.vhd:856:37 */
  assign n3986 = n3983 ? 1'b1 : n3985;
  /*# adau_sequencer.vhd:860:62 */
  assign n3989 = 3'b101 - vfy_idx;
  /*# adau_sequencer.vhd:860:51 */
  assign n3992 = i2c_data_rd == n4535;
  /*# adau_sequencer.vhd:860:33 */
  assign n3997 = n3992 ? n4563 : vfy_mask;
  /*# adau_sequencer.vhd:860:33 */
  assign n3998 = n3997[4:0]; // extract
  /*# adau_sequencer.vhd:109:12 */
  assign n3999 = vfy_mask[4:0]; // extract
  /*# adau_sequencer.vhd:855:33 */
  assign n4000 = n3979 ? n3999 : n3998;
  /*# adau_sequencer.vhd:860:33 */
  assign n4001 = n3997[5]; // extract
  /*# adau_sequencer.vhd:855:33 */
  assign n4002 = n3979 ? n3986 : n4001;
  /*# adau_sequencer.vhd:850:33 */
  assign n4003 = {n4002, n4000};
  /*# adau_sequencer.vhd:850:33 */
  assign n4004 = n4003[0]; // extract
  /*# adau_sequencer.vhd:109:12 */
  assign n4005 = vfy_mask[0]; // extract
  /*# adau_sequencer.vhd:850:33 */
  assign n4006 = n3970 ? n4005 : n4004;
  /*# adau_sequencer.vhd:850:33 */
  assign n4007 = n4003[1]; // extract
  /*# adau_sequencer.vhd:850:33 */
  assign n4008 = n3970 ? n3977 : n4007;
  /*# adau_sequencer.vhd:850:33 */
  assign n4009 = n4003[5:2]; // extract
  /*# adau_sequencer.vhd:109:12 */
  assign n4010 = vfy_mask[5:2]; // extract
  /*# adau_sequencer.vhd:850:33 */
  assign n4011 = n3970 ? n4010 : n4009;
  /*# adau_sequencer.vhd:849:29 */
  assign n4012 = {n4011, n4008, n4006};
  /*# adau_sequencer.vhd:849:29 */
  assign n4013 = n3968 ? n4012 : vfy_mask;
  /*# adau_sequencer.vhd:865:40 */
  assign n4015 = vfy_idx == 3'b101;
  /*# adau_sequencer.vhd:865:29 */
  assign n4016 = n4015 ? i2c_data_rd : n4378;
  /*# adau_sequencer.vhd:871:40 */
  assign n4018 = vfy_idx == 3'b011;
  /*# adau_sequencer.vhd:884:48 */
  assign n4020 = i2c_data_rd == 8'b01011011;
  /*# adau_sequencer.vhd:871:29 */
  assign n4022 = n4037 ? 1'b1 : cfg_ok_i;
  /*# adau_sequencer.vhd:887:43 */
  assign n4024 = vfy_idx == 3'b001;
  /*# adau_sequencer.vhd:889:48 */
  assign n4026 = i2c_data_rd != 8'b00000000;
  /*# adau_sequencer.vhd:889:73 */
  assign n4028 = i2c_data_rd != 8'b11111111;
  /*# adau_sequencer.vhd:889:57 */
  assign n4029 = n4028 & n4026;
  /*# adau_sequencer.vhd:890:64 */
  assign n4030 = i2c_data_rd[7]; // extract
  /*# adau_sequencer.vhd:889:33 */
  assign n4032 = n4029 ? n4030 : 1'b0;
  /*# adau_sequencer.vhd:887:29 */
  assign n4033 = n4024 ? n4032 : n4376;
  /*# adau_sequencer.vhd:887:29 */
  assign n4034 = n4024 ? i2c_data_rd : n4377;
  /*# adau_sequencer.vhd:871:29 */
  assign n4035 = n4018 ? n4376 : n4033;
  /*# adau_sequencer.vhd:871:29 */
  assign n4036 = n4018 ? n4377 : n4034;
  /*# adau_sequencer.vhd:871:29 */
  assign n4037 = n4020 & n4018;
  /*# adau_sequencer.vhd:896:40 */
  assign n4039 = vfy_idx == 3'b101;
  /*# adau_sequencer.vhd:898:62 */
  assign n4040 = {28'b0, try_cnt};  // uext
  /*# adau_sequencer.vhd:898:62 */
  assign n4042 = n4040 == 32'b00000000000000000000000000001000;
  /*# adau_sequencer.vhd:898:51 */
  assign n4043 = cfg_ok_i | n4042;
  /*# adau_sequencer.vhd:902:56 */
  assign n4044 = {28'b0, try_cnt};  // uext
  /*# adau_sequencer.vhd:902:56 */
  assign n4046 = n4044 + 32'b00000000000000000000000000000001;
  /*# adau_sequencer.vhd:902:48 */
  assign n4047 = n4046[3:0];  // trunc
  /*# adau_sequencer.vhd:898:33 */
  assign n4050 = n4043 ? 4'b1100 : 4'b0000;
  /*# adau_sequencer.vhd:896:29 */
  assign n4052 = n4061 ? 1'b1 : boot_done_i;
  /*# adau_sequencer.vhd:898:33 */
  assign n4053 = n4043 ? try_cnt : n4047;
  /*# adau_sequencer.vhd:906:52 */
  assign n4055 = vfy_idx + 3'b001;
  /*# adau_sequencer.vhd:896:29 */
  assign n4057 = n4039 ? 1'b0 : n4373;
  /*# adau_sequencer.vhd:896:29 */
  assign n4059 = n4039 ? n4050 : 4'b1001;
  /*# adau_sequencer.vhd:896:29 */
  assign n4060 = n4039 ? vfy_idx : n4055;
  /*# adau_sequencer.vhd:896:29 */
  assign n4061 = n4043 & n4039;
  /*# adau_sequencer.vhd:896:29 */
  assign n4062 = n4039 ? n4053 : try_cnt;
  /*# adau_sequencer.vhd:793:25 */
  assign n4064 = polling ? 1'b0 : n4057;
  /*# adau_sequencer.vhd:793:25 */
  assign n4065 = polling ? n4376 : n4035;
  /*# adau_sequencer.vhd:793:25 */
  assign n4066 = polling ? n4377 : n4036;
  /*# adau_sequencer.vhd:793:25 */
  assign n4067 = polling ? n4378 : n4016;
  /*# adau_sequencer.vhd:793:25 */
  assign n4069 = polling ? 4'b1100 : n4059;
  /*# adau_sequencer.vhd:793:25 */
  assign n4070 = polling ? vfy_idx : n4060;
  /*# adau_sequencer.vhd:793:25 */
  assign n4071 = polling ? vfy_mask : n4013;
  /*# adau_sequencer.vhd:793:25 */
  assign n4072 = polling ? cfg_ok_i : n4022;
  /*# adau_sequencer.vhd:793:25 */
  assign n4073 = polling ? boot_done_i : n4052;
  /*# adau_sequencer.vhd:793:25 */
  assign n4074 = polling ? try_cnt : n4062;
  /*# adau_sequencer.vhd:789:21 */
  assign n4075 = n4096 ? n3967 : poll_idx;
  /*# adau_sequencer.vhd:789:21 */
  assign n4077 = n4097 ? 1'b0 : polling;
  /*# adau_sequencer.vhd:789:21 */
  assign n4078 = n4098 ? n3951 : pll_mask;
  /*# adau_sequencer.vhd:793:25 */
  assign n4079 = n3958 & polling;
  /*# adau_sequencer.vhd:793:25 */
  assign n4080 = n3888 & polling;
  /*# adau_sequencer.vhd:793:25 */
  assign n4081 = n3888 & polling;
  /*# adau_sequencer.vhd:793:25 */
  assign n4082 = n3888 & polling;
  /*# adau_sequencer.vhd:793:25 */
  assign n4084 = n3888 & polling;
  /*# adau_sequencer.vhd:789:21 */
  assign n4085 = n3879 ? n4064 : n4373;
  /*# adau_sequencer.vhd:789:21 */
  assign n4086 = i2c_ack_error & n3879;
  /*# adau_sequencer.vhd:789:21 */
  assign n4087 = n3879 ? n4065 : n4376;
  /*# adau_sequencer.vhd:789:21 */
  assign n4088 = n3879 ? n4066 : n4377;
  /*# adau_sequencer.vhd:789:21 */
  assign n4089 = n3879 ? n4067 : n4378;
  /*# adau_sequencer.vhd:789:21 */
  assign n4090 = n3879 ? n4069 : state;
  /*# adau_sequencer.vhd:789:21 */
  assign n4091 = n3879 ? n4070 : vfy_idx;
  /*# adau_sequencer.vhd:789:21 */
  assign n4092 = n3879 ? n4071 : vfy_mask;
  /*# adau_sequencer.vhd:789:21 */
  assign n4093 = n3879 ? n4072 : cfg_ok_i;
  /*# adau_sequencer.vhd:789:21 */
  assign n4094 = n3879 ? n4073 : boot_done_i;
  /*# adau_sequencer.vhd:789:21 */
  assign n4095 = n3879 ? n4074 : try_cnt;
  /*# adau_sequencer.vhd:789:21 */
  assign n4096 = polling & n3879;
  /*# adau_sequencer.vhd:789:21 */
  assign n4097 = polling & n3879;
  /*# adau_sequencer.vhd:789:21 */
  assign n4098 = polling & n3879;
  /*# adau_sequencer.vhd:789:21 */
  assign n4099 = n4079 & n3879;
  /*# adau_sequencer.vhd:789:21 */
  assign n4100 = n4080 & n3879;
  /*# adau_sequencer.vhd:789:21 */
  assign n4101 = n4081 & n3879;
  /*# adau_sequencer.vhd:789:21 */
  assign n4102 = n4082 & n3879;
  /*# adau_sequencer.vhd:789:21 */
  assign n4104 = n4084 & n3879;
  /*# adau_sequencer.vhd:788:17 */
  assign n4106 = state == 4'b1011;
  /*# adau_sequencer.vhd:925:37 */
  assign n4107 = {7'b0, poll_cnt};  // uext
  /*# adau_sequencer.vhd:925:37 */
  assign n4109 = n4107 == 32'b00000001011111010111100001000000;
  /*# adau_sequencer.vhd:931:50 */
  assign n4110 = {7'b0, poll_cnt};  // uext
  /*# adau_sequencer.vhd:931:50 */
  assign n4112 = n4110 + 32'b00000000000000000000000000000001;
  /*# adau_sequencer.vhd:931:41 */
  assign n4113 = n4112[24:0];  // trunc
  /*# adau_sequencer.vhd:923:21 */
  assign n4115 = n4122 ? 4'b1001 : state;
  /*# adau_sequencer.vhd:923:21 */
  assign n4117 = n4123 ? 3'b001 : vfy_idx;
  /*# adau_sequencer.vhd:925:25 */
  assign n4119 = n4109 ? 25'b0000000000000000000000000 : n4113;
  /*# adau_sequencer.vhd:923:21 */
  assign n4121 = n4125 ? 1'b1 : polling;
  /*# adau_sequencer.vhd:923:21 */
  assign n4122 = n4109 & boot_done_i;
  /*# adau_sequencer.vhd:923:21 */
  assign n4123 = n4109 & boot_done_i;
  /*# adau_sequencer.vhd:923:21 */
  assign n4124 = boot_done_i ? n4119 : poll_cnt;
  /*# adau_sequencer.vhd:923:21 */
  assign n4125 = n4109 & boot_done_i;
  /*# adau_sequencer.vhd:917:21 */
  assign n4127 = udp_req ? 4'b1101 : n4115;
  /*# adau_sequencer.vhd:917:21 */
  assign n4128 = udp_req ? vfy_idx : n4117;
  /*# adau_sequencer.vhd:917:21 */
  assign n4129 = udp_req ? poll_cnt : n4124;
  /*# adau_sequencer.vhd:917:21 */
  assign n4130 = udp_req ? polling : n4121;
  /*# adau_sequencer.vhd:915:17 */
  assign n4132 = state == 4'b1100;
  /*# adau_sequencer.vhd:458:13 */
  assign n4140 = udp_adc_sel == 2'b00;
  /*# adau_sequencer.vhd:459:13 */
  assign n4143 = udp_adc_sel == 2'b01;
  /*# adau_sequencer.vhd:460:13 */
  assign n4146 = udp_adc_sel == 2'b10;
  /*# adau_sequencer.vhd:461:13 */
  assign n4149 = udp_adc_sel == 2'b11;
  /*# adau_sequencer.vhd:457:9 */
  assign n4151 = {n4149, n4146, n4143, n4140};
  /*# adau_sequencer.vhd:457:9 */
  always @*
    case (n4151)
      4'b1000: n4152 = 7'b1110001;
      4'b0100: n4152 = 7'b1010001;
      4'b0010: n4152 = 7'b0110001;
      4'b0001: n4152 = 7'b0010001;
      default: n4152 = 7'b0000000;
    endcase
  /*# adau_sequencer.vhd:942:25 */
  assign n4154 = udp_ch_sel == 2'b00;
  /*# adau_sequencer.vhd:943:25 */
  assign n4156 = udp_ch_sel == 2'b01;
  /*# adau_sequencer.vhd:944:25 */
  assign n4158 = udp_ch_sel == 2'b10;
  /*# adau_sequencer.vhd:945:25 */
  assign n4160 = udp_ch_sel == 2'b11;
  /*# adau_sequencer.vhd:941:21 */
  assign n4161 = {n4160, n4158, n4156, n4154};
  /*# adau_sequencer.vhd:941:21 */
  always @*
    case (n4161)
      4'b1000: n4167 = 8'b00001101;
      4'b0100: n4167 = 8'b00001100;
      4'b0010: n4167 = 8'b00001011;
      4'b0001: n4167 = 8'b00001010;
      default: n4167 = 8'b00001010;
    endcase
  /*# adau_sequencer.vhd:935:17 */
  assign n4169 = state == 4'b1101;
  /*# adau_sequencer.vhd:953:21 */
  assign n4171 = i2c_busy ? 4'b1111 : state;
  /*# adau_sequencer.vhd:952:17 */
  assign n4173 = state == 4'b1110;
  /*# adau_sequencer.vhd:958:33 */
  assign n4174 = ~i2c_busy;
  /*# adau_sequencer.vhd:958:21 */
  assign n4177 = n4174 ? 1'b1 : 1'b0;
  /*# adau_sequencer.vhd:958:21 */
  assign n4179 = n4174 ? 4'b1100 : state;
  /*# adau_sequencer.vhd:957:17 */
  assign n4181 = state == 4'b1111;
  /*# adau_sequencer.vhd:538:13 */
  assign n4182 = {n4181, n4173, n4169, n4132, n4106, n3878, n3874, n3836, n3791, n3758, n3754, n3697, n3636, n3632, n3630, n3615};
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4184 = n4177;
      16'b0100000000000000: n4184 = 1'b0;
      16'b0010000000000000: n4184 = 1'b0;
      16'b0001000000000000: n4184 = 1'b0;
      16'b0000100000000000: n4184 = 1'b0;
      16'b0000010000000000: n4184 = 1'b0;
      16'b0000001000000000: n4184 = 1'b0;
      16'b0000000100000000: n4184 = 1'b0;
      16'b0000000010000000: n4184 = 1'b0;
      16'b0000000001000000: n4184 = 1'b0;
      16'b0000000000100000: n4184 = 1'b0;
      16'b0000000000010000: n4184 = 1'b0;
      16'b0000000000001000: n4184 = 1'b0;
      16'b0000000000000100: n4184 = 1'b0;
      16'b0000000000000010: n4184 = 1'b0;
      16'b0000000000000001: n4184 = 1'b0;
      default: n4184 = 1'b0;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4191 = 1'b0;
      16'b0100000000000000: n4191 = 1'b0;
      16'b0010000000000000: n4191 = 1'b1;
      16'b0001000000000000: n4191 = 1'b0;
      16'b0000100000000000: n4191 = 1'b0;
      16'b0000010000000000: n4191 = 1'b0;
      16'b0000001000000000: n4191 = 1'b1;
      16'b0000000100000000: n4191 = 1'b0;
      16'b0000000010000000: n4191 = 1'b0;
      16'b0000000001000000: n4191 = 1'b0;
      16'b0000000000100000: n4191 = 1'b1;
      16'b0000000000010000: n4191 = 1'b0;
      16'b0000000000001000: n4191 = 1'b0;
      16'b0000000000000100: n4191 = 1'b1;
      16'b0000000000000010: n4191 = 1'b0;
      16'b0000000000000001: n4191 = 1'b0;
      default: n4191 = 1'b0;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4193 = n4370;
      16'b0100000000000000: n4193 = n4370;
      16'b0010000000000000: n4193 = n4152;
      16'b0001000000000000: n4193 = n4370;
      16'b0000100000000000: n4193 = n4370;
      16'b0000010000000000: n4193 = n4370;
      16'b0000001000000000: n4193 = n3859;
      16'b0000000100000000: n4193 = n4370;
      16'b0000000010000000: n4193 = n4370;
      16'b0000000001000000: n4193 = n4370;
      16'b0000000000100000: n4193 = n3750;
      16'b0000000000010000: n4193 = n4370;
      16'b0000000000001000: n4193 = n4370;
      16'b0000000000000100: n4193 = scan_addr;
      16'b0000000000000010: n4193 = n4370;
      16'b0000000000000001: n4193 = n4370;
      default: n4193 = n4370;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4194 = n4371;
      16'b0100000000000000: n4194 = n4371;
      16'b0010000000000000: n4194 = n4167;
      16'b0001000000000000: n4194 = n4371;
      16'b0000100000000000: n4194 = n4371;
      16'b0000010000000000: n4194 = n4371;
      16'b0000001000000000: n4194 = n3872;
      16'b0000000100000000: n4194 = n4371;
      16'b0000000010000000: n4194 = n4371;
      16'b0000000001000000: n4194 = n4371;
      16'b0000000000100000: n4194 = n3751;
      16'b0000000000010000: n4194 = n4371;
      16'b0000000000001000: n4194 = n4371;
      16'b0000000000000100: n4194 = n4371;
      16'b0000000000000010: n4194 = n4371;
      16'b0000000000000001: n4194 = n4371;
      default: n4194 = n4371;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4195 = n4372;
      16'b0100000000000000: n4195 = n4372;
      16'b0010000000000000: n4195 = udp_gain;
      16'b0001000000000000: n4195 = n4372;
      16'b0000100000000000: n4195 = n4372;
      16'b0000010000000000: n4195 = n4372;
      16'b0000001000000000: n4195 = n4372;
      16'b0000000100000000: n4195 = n4372;
      16'b0000000010000000: n4195 = n4372;
      16'b0000000001000000: n4195 = n4372;
      16'b0000000000100000: n4195 = n3752;
      16'b0000000000010000: n4195 = n4372;
      16'b0000000000001000: n4195 = n4372;
      16'b0000000000000100: n4195 = n4372;
      16'b0000000000000010: n4195 = n4372;
      16'b0000000000000001: n4195 = n4372;
      default: n4195 = n4372;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4198 = n4373;
      16'b0100000000000000: n4198 = n4373;
      16'b0010000000000000: n4198 = n4373;
      16'b0001000000000000: n4198 = n4373;
      16'b0000100000000000: n4198 = n4085;
      16'b0000010000000000: n4198 = n4373;
      16'b0000001000000000: n4198 = 1'b1;
      16'b0000000100000000: n4198 = n4373;
      16'b0000000010000000: n4198 = n4373;
      16'b0000000001000000: n4198 = n4373;
      16'b0000000000100000: n4198 = n4373;
      16'b0000000000010000: n4198 = n4373;
      16'b0000000000001000: n4198 = n4373;
      16'b0000000000000100: n4198 = 1'b0;
      16'b0000000000000010: n4198 = n4373;
      16'b0000000000000001: n4198 = n4373;
      default: n4198 = n4373;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4200 = n4374;
      16'b0100000000000000: n4200 = n4374;
      16'b0010000000000000: n4200 = n4374;
      16'b0001000000000000: n4200 = n4374;
      16'b0000100000000000: n4200 = n4374;
      16'b0000010000000000: n4200 = n4374;
      16'b0000001000000000: n4200 = n4374;
      16'b0000000100000000: n4200 = n4374;
      16'b0000000010000000: n4200 = n4374;
      16'b0000000001000000: n4200 = n4374;
      16'b0000000000100000: n4200 = n4374;
      16'b0000000000010000: n4200 = n3681;
      16'b0000000000001000: n4200 = n4374;
      16'b0000000000000100: n4200 = 1'b1;
      16'b0000000000000010: n4200 = n4374;
      16'b0000000000000001: n4200 = n4374;
      default: n4200 = n4374;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4201 = n4375;
      16'b0100000000000000: n4201 = n4375;
      16'b0010000000000000: n4201 = n4375;
      16'b0001000000000000: n4201 = n4375;
      16'b0000100000000000: n4201 = n3881;
      16'b0000010000000000: n4201 = n4375;
      16'b0000001000000000: n4201 = n4375;
      16'b0000000100000000: n4201 = n4375;
      16'b0000000010000000: n4201 = n3761;
      16'b0000000001000000: n4201 = n4375;
      16'b0000000000100000: n4201 = n4375;
      16'b0000000000010000: n4201 = n4375;
      16'b0000000000001000: n4201 = n4375;
      16'b0000000000000100: n4201 = n4375;
      16'b0000000000000010: n4201 = n4375;
      16'b0000000000000001: n4201 = n4375;
      default: n4201 = n4375;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4202 = n4376;
      16'b0100000000000000: n4202 = n4376;
      16'b0010000000000000: n4202 = n4376;
      16'b0001000000000000: n4202 = n4376;
      16'b0000100000000000: n4202 = n4087;
      16'b0000010000000000: n4202 = n4376;
      16'b0000001000000000: n4202 = n4376;
      16'b0000000100000000: n4202 = n4376;
      16'b0000000010000000: n4202 = n4376;
      16'b0000000001000000: n4202 = n4376;
      16'b0000000000100000: n4202 = n4376;
      16'b0000000000010000: n4202 = n4376;
      16'b0000000000001000: n4202 = n4376;
      16'b0000000000000100: n4202 = n4376;
      16'b0000000000000010: n4202 = n4376;
      16'b0000000000000001: n4202 = n4376;
      default: n4202 = n4376;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4203 = n4377;
      16'b0100000000000000: n4203 = n4377;
      16'b0010000000000000: n4203 = n4377;
      16'b0001000000000000: n4203 = n4377;
      16'b0000100000000000: n4203 = n4088;
      16'b0000010000000000: n4203 = n4377;
      16'b0000001000000000: n4203 = n4377;
      16'b0000000100000000: n4203 = n4377;
      16'b0000000010000000: n4203 = n4377;
      16'b0000000001000000: n4203 = n4377;
      16'b0000000000100000: n4203 = n4377;
      16'b0000000000010000: n4203 = n4377;
      16'b0000000000001000: n4203 = n4377;
      16'b0000000000000100: n4203 = n4377;
      16'b0000000000000010: n4203 = n4377;
      16'b0000000000000001: n4203 = n4377;
      default: n4203 = n4377;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4204 = n4378;
      16'b0100000000000000: n4204 = n4378;
      16'b0010000000000000: n4204 = n4378;
      16'b0001000000000000: n4204 = n4378;
      16'b0000100000000000: n4204 = n4089;
      16'b0000010000000000: n4204 = n4378;
      16'b0000001000000000: n4204 = n4378;
      16'b0000000100000000: n4204 = n4378;
      16'b0000000010000000: n4204 = n4378;
      16'b0000000001000000: n4204 = n4378;
      16'b0000000000100000: n4204 = n4378;
      16'b0000000000010000: n4204 = n4378;
      16'b0000000000001000: n4204 = n4378;
      16'b0000000000000100: n4204 = n4378;
      16'b0000000000000010: n4204 = n4378;
      16'b0000000000000001: n4204 = n4378;
      default: n4204 = n4378;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4211 = n4179;
      16'b0100000000000000: n4211 = n4171;
      16'b0010000000000000: n4211 = 4'b1110;
      16'b0001000000000000: n4211 = n4127;
      16'b0000100000000000: n4211 = n4090;
      16'b0000010000000000: n4211 = n3876;
      16'b0000001000000000: n4211 = 4'b1010;
      16'b0000000100000000: n4211 = n3828;
      16'b0000000010000000: n4211 = n3786;
      16'b0000000001000000: n4211 = n3756;
      16'b0000000000100000: n4211 = 4'b0110;
      16'b0000000000010000: n4211 = n3689;
      16'b0000000000001000: n4211 = n3634;
      16'b0000000000000100: n4211 = 4'b0011;
      16'b0000000000000010: n4211 = n3627;
      16'b0000000000000001: n4211 = 4'b0001;
      default: n4211 = 4'b0000;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4213 = delay_cnt;
      16'b0100000000000000: n4213 = delay_cnt;
      16'b0010000000000000: n4213 = delay_cnt;
      16'b0001000000000000: n4213 = delay_cnt;
      16'b0000100000000000: n4213 = delay_cnt;
      16'b0000010000000000: n4213 = delay_cnt;
      16'b0000001000000000: n4213 = delay_cnt;
      16'b0000000100000000: n4213 = delay_cnt;
      16'b0000000010000000: n4213 = delay_cnt;
      16'b0000000001000000: n4213 = delay_cnt;
      16'b0000000000100000: n4213 = delay_cnt;
      16'b0000000000010000: n4213 = delay_cnt;
      16'b0000000000001000: n4213 = delay_cnt;
      16'b0000000000000100: n4213 = delay_cnt;
      16'b0000000000000010: n4213 = n3628;
      16'b0000000000000001: n4213 = 23'b00000000000000000000000;
      default: n4213 = delay_cnt;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4215 = adc_idx;
      16'b0100000000000000: n4215 = adc_idx;
      16'b0010000000000000: n4215 = adc_idx;
      16'b0001000000000000: n4215 = adc_idx;
      16'b0000100000000000: n4215 = adc_idx;
      16'b0000010000000000: n4215 = adc_idx;
      16'b0000001000000000: n4215 = adc_idx;
      16'b0000000100000000: n4215 = n3829;
      16'b0000000010000000: n4215 = n3781;
      16'b0000000001000000: n4215 = adc_idx;
      16'b0000000000100000: n4215 = adc_idx;
      16'b0000000000010000: n4215 = adc_idx;
      16'b0000000000001000: n4215 = adc_idx;
      16'b0000000000000100: n4215 = adc_idx;
      16'b0000000000000010: n4215 = adc_idx;
      16'b0000000000000001: n4215 = 2'b00;
      default: n4215 = adc_idx;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4217 = reg_idx;
      16'b0100000000000000: n4217 = reg_idx;
      16'b0010000000000000: n4217 = reg_idx;
      16'b0001000000000000: n4217 = reg_idx;
      16'b0000100000000000: n4217 = reg_idx;
      16'b0000010000000000: n4217 = reg_idx;
      16'b0000001000000000: n4217 = reg_idx;
      16'b0000000100000000: n4217 = n3830;
      16'b0000000010000000: n4217 = n3788;
      16'b0000000001000000: n4217 = reg_idx;
      16'b0000000000100000: n4217 = reg_idx;
      16'b0000000000010000: n4217 = reg_idx;
      16'b0000000000001000: n4217 = reg_idx;
      16'b0000000000000100: n4217 = reg_idx;
      16'b0000000000000010: n4217 = reg_idx;
      16'b0000000000000001: n4217 = 4'b0000;
      default: n4217 = reg_idx;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4218 = vfy_idx;
      16'b0100000000000000: n4218 = vfy_idx;
      16'b0010000000000000: n4218 = vfy_idx;
      16'b0001000000000000: n4218 = n4128;
      16'b0000100000000000: n4218 = n4091;
      16'b0000010000000000: n4218 = vfy_idx;
      16'b0000001000000000: n4218 = vfy_idx;
      16'b0000000100000000: n4218 = n3831;
      16'b0000000010000000: n4218 = vfy_idx;
      16'b0000000001000000: n4218 = vfy_idx;
      16'b0000000000100000: n4218 = vfy_idx;
      16'b0000000000010000: n4218 = vfy_idx;
      16'b0000000000001000: n4218 = vfy_idx;
      16'b0000000000000100: n4218 = vfy_idx;
      16'b0000000000000010: n4218 = vfy_idx;
      16'b0000000000000001: n4218 = vfy_idx;
      default: n4218 = vfy_idx;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4219 = vfy_mask;
      16'b0100000000000000: n4219 = vfy_mask;
      16'b0010000000000000: n4219 = vfy_mask;
      16'b0001000000000000: n4219 = vfy_mask;
      16'b0000100000000000: n4219 = n4092;
      16'b0000010000000000: n4219 = vfy_mask;
      16'b0000001000000000: n4219 = vfy_mask;
      16'b0000000100000000: n4219 = vfy_mask;
      16'b0000000010000000: n4219 = vfy_mask;
      16'b0000000001000000: n4219 = vfy_mask;
      16'b0000000000100000: n4219 = vfy_mask;
      16'b0000000000010000: n4219 = vfy_mask;
      16'b0000000000001000: n4219 = vfy_mask;
      16'b0000000000000100: n4219 = vfy_mask;
      16'b0000000000000010: n4219 = vfy_mask;
      16'b0000000000000001: n4219 = vfy_mask;
      default: n4219 = vfy_mask;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4220 = cfg_ok_i;
      16'b0100000000000000: n4220 = cfg_ok_i;
      16'b0010000000000000: n4220 = cfg_ok_i;
      16'b0001000000000000: n4220 = cfg_ok_i;
      16'b0000100000000000: n4220 = n4093;
      16'b0000010000000000: n4220 = cfg_ok_i;
      16'b0000001000000000: n4220 = cfg_ok_i;
      16'b0000000100000000: n4220 = cfg_ok_i;
      16'b0000000010000000: n4220 = cfg_ok_i;
      16'b0000000001000000: n4220 = cfg_ok_i;
      16'b0000000000100000: n4220 = cfg_ok_i;
      16'b0000000000010000: n4220 = cfg_ok_i;
      16'b0000000000001000: n4220 = cfg_ok_i;
      16'b0000000000000100: n4220 = cfg_ok_i;
      16'b0000000000000010: n4220 = cfg_ok_i;
      16'b0000000000000001: n4220 = cfg_ok_i;
      default: n4220 = cfg_ok_i;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4222 = boot_done_i;
      16'b0100000000000000: n4222 = boot_done_i;
      16'b0010000000000000: n4222 = boot_done_i;
      16'b0001000000000000: n4222 = boot_done_i;
      16'b0000100000000000: n4222 = n4094;
      16'b0000010000000000: n4222 = boot_done_i;
      16'b0000001000000000: n4222 = boot_done_i;
      16'b0000000100000000: n4222 = boot_done_i;
      16'b0000000010000000: n4222 = boot_done_i;
      16'b0000000001000000: n4222 = boot_done_i;
      16'b0000000000100000: n4222 = boot_done_i;
      16'b0000000000010000: n4222 = boot_done_i;
      16'b0000000000001000: n4222 = boot_done_i;
      16'b0000000000000100: n4222 = boot_done_i;
      16'b0000000000000010: n4222 = boot_done_i;
      16'b0000000000000001: n4222 = 1'b0;
      default: n4222 = boot_done_i;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4223 = scan_addr;
      16'b0100000000000000: n4223 = scan_addr;
      16'b0010000000000000: n4223 = scan_addr;
      16'b0001000000000000: n4223 = scan_addr;
      16'b0000100000000000: n4223 = scan_addr;
      16'b0000010000000000: n4223 = scan_addr;
      16'b0000001000000000: n4223 = scan_addr;
      16'b0000000100000000: n4223 = scan_addr;
      16'b0000000010000000: n4223 = scan_addr;
      16'b0000000001000000: n4223 = scan_addr;
      16'b0000000000100000: n4223 = scan_addr;
      16'b0000000000010000: n4223 = n3690;
      16'b0000000000001000: n4223 = scan_addr;
      16'b0000000000000100: n4223 = scan_addr;
      16'b0000000000000010: n4223 = scan_addr;
      16'b0000000000000001: n4223 = scan_addr;
      default: n4223 = scan_addr;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4224 = found_cnt;
      16'b0100000000000000: n4224 = found_cnt;
      16'b0010000000000000: n4224 = found_cnt;
      16'b0001000000000000: n4224 = found_cnt;
      16'b0000100000000000: n4224 = found_cnt;
      16'b0000010000000000: n4224 = found_cnt;
      16'b0000001000000000: n4224 = found_cnt;
      16'b0000000100000000: n4224 = found_cnt;
      16'b0000000010000000: n4224 = found_cnt;
      16'b0000000001000000: n4224 = found_cnt;
      16'b0000000000100000: n4224 = found_cnt;
      16'b0000000000010000: n4224 = n3671;
      16'b0000000000001000: n4224 = found_cnt;
      16'b0000000000000100: n4224 = found_cnt;
      16'b0000000000000010: n4224 = found_cnt;
      16'b0000000000000001: n4224 = found_cnt;
      default: n4224 = found_cnt;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4226 = scanned;
      16'b0100000000000000: n4226 = scanned;
      16'b0010000000000000: n4226 = scanned;
      16'b0001000000000000: n4226 = scanned;
      16'b0000100000000000: n4226 = scanned;
      16'b0000010000000000: n4226 = scanned;
      16'b0000001000000000: n4226 = scanned;
      16'b0000000100000000: n4226 = scanned;
      16'b0000000010000000: n4226 = scanned;
      16'b0000000001000000: n4226 = scanned;
      16'b0000000000100000: n4226 = scanned;
      16'b0000000000010000: n4226 = n3687;
      16'b0000000000001000: n4226 = scanned;
      16'b0000000000000100: n4226 = scanned;
      16'b0000000000000010: n4226 = scanned;
      16'b0000000000000001: n4226 = scanned;
      default: n4226 = scanned;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4227 = try_cnt;
      16'b0100000000000000: n4227 = try_cnt;
      16'b0010000000000000: n4227 = try_cnt;
      16'b0001000000000000: n4227 = try_cnt;
      16'b0000100000000000: n4227 = n4095;
      16'b0000010000000000: n4227 = try_cnt;
      16'b0000001000000000: n4227 = try_cnt;
      16'b0000000100000000: n4227 = try_cnt;
      16'b0000000010000000: n4227 = try_cnt;
      16'b0000000001000000: n4227 = try_cnt;
      16'b0000000000100000: n4227 = try_cnt;
      16'b0000000000010000: n4227 = try_cnt;
      16'b0000000000001000: n4227 = try_cnt;
      16'b0000000000000100: n4227 = try_cnt;
      16'b0000000000000010: n4227 = try_cnt;
      16'b0000000000000001: n4227 = try_cnt;
      default: n4227 = try_cnt;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4228 = adr_mask;
      16'b0100000000000000: n4228 = adr_mask;
      16'b0010000000000000: n4228 = adr_mask;
      16'b0001000000000000: n4228 = adr_mask;
      16'b0000100000000000: n4228 = adr_mask;
      16'b0000010000000000: n4228 = adr_mask;
      16'b0000001000000000: n4228 = adr_mask;
      16'b0000000100000000: n4228 = adr_mask;
      16'b0000000010000000: n4228 = adr_mask;
      16'b0000000001000000: n4228 = adr_mask;
      16'b0000000000100000: n4228 = adr_mask;
      16'b0000000000010000: n4228 = n3674;
      16'b0000000000001000: n4228 = adr_mask;
      16'b0000000000000100: n4228 = adr_mask;
      16'b0000000000000010: n4228 = adr_mask;
      16'b0000000000000001: n4228 = adr_mask;
      default: n4228 = adr_mask;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4229 = scan_bad;
      16'b0100000000000000: n4229 = scan_bad;
      16'b0010000000000000: n4229 = scan_bad;
      16'b0001000000000000: n4229 = scan_bad;
      16'b0000100000000000: n4229 = scan_bad;
      16'b0000010000000000: n4229 = scan_bad;
      16'b0000001000000000: n4229 = scan_bad;
      16'b0000000100000000: n4229 = scan_bad;
      16'b0000000010000000: n4229 = scan_bad;
      16'b0000000001000000: n4229 = scan_bad;
      16'b0000000000100000: n4229 = scan_bad;
      16'b0000000000010000: n4229 = n3670;
      16'b0000000000001000: n4229 = scan_bad;
      16'b0000000000000100: n4229 = scan_bad;
      16'b0000000000000010: n4229 = scan_bad;
      16'b0000000000000001: n4229 = scan_bad;
      default: n4229 = scan_bad;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4230 = srst_pass;
      16'b0100000000000000: n4230 = srst_pass;
      16'b0010000000000000: n4230 = srst_pass;
      16'b0001000000000000: n4230 = srst_pass;
      16'b0000100000000000: n4230 = srst_pass;
      16'b0000010000000000: n4230 = srst_pass;
      16'b0000001000000000: n4230 = srst_pass;
      16'b0000000100000000: n4230 = n3832;
      16'b0000000010000000: n4230 = srst_pass;
      16'b0000000001000000: n4230 = srst_pass;
      16'b0000000000100000: n4230 = srst_pass;
      16'b0000000000010000: n4230 = srst_pass;
      16'b0000000000001000: n4230 = srst_pass;
      16'b0000000000000100: n4230 = srst_pass;
      16'b0000000000000010: n4230 = srst_pass;
      16'b0000000000000001: n4230 = srst_pass;
      default: n4230 = srst_pass;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4231 = settle_cnt;
      16'b0100000000000000: n4231 = settle_cnt;
      16'b0010000000000000: n4231 = settle_cnt;
      16'b0001000000000000: n4231 = settle_cnt;
      16'b0000100000000000: n4231 = settle_cnt;
      16'b0000010000000000: n4231 = settle_cnt;
      16'b0000001000000000: n4231 = settle_cnt;
      16'b0000000100000000: n4231 = n3833;
      16'b0000000010000000: n4231 = n3776;
      16'b0000000001000000: n4231 = settle_cnt;
      16'b0000000000100000: n4231 = settle_cnt;
      16'b0000000000010000: n4231 = settle_cnt;
      16'b0000000000001000: n4231 = settle_cnt;
      16'b0000000000000100: n4231 = settle_cnt;
      16'b0000000000000010: n4231 = settle_cnt;
      16'b0000000000000001: n4231 = settle_cnt;
      default: n4231 = settle_cnt;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4232 = pwup_pass;
      16'b0100000000000000: n4232 = pwup_pass;
      16'b0010000000000000: n4232 = pwup_pass;
      16'b0001000000000000: n4232 = pwup_pass;
      16'b0000100000000000: n4232 = pwup_pass;
      16'b0000010000000000: n4232 = pwup_pass;
      16'b0000001000000000: n4232 = pwup_pass;
      16'b0000000100000000: n4232 = n3834;
      16'b0000000010000000: n4232 = pwup_pass;
      16'b0000000001000000: n4232 = pwup_pass;
      16'b0000000000100000: n4232 = pwup_pass;
      16'b0000000000010000: n4232 = pwup_pass;
      16'b0000000000001000: n4232 = pwup_pass;
      16'b0000000000000100: n4232 = pwup_pass;
      16'b0000000000000010: n4232 = pwup_pass;
      16'b0000000000000001: n4232 = pwup_pass;
      default: n4232 = pwup_pass;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4233 = poll_cnt;
      16'b0100000000000000: n4233 = poll_cnt;
      16'b0010000000000000: n4233 = poll_cnt;
      16'b0001000000000000: n4233 = n4129;
      16'b0000100000000000: n4233 = poll_cnt;
      16'b0000010000000000: n4233 = poll_cnt;
      16'b0000001000000000: n4233 = poll_cnt;
      16'b0000000100000000: n4233 = poll_cnt;
      16'b0000000010000000: n4233 = poll_cnt;
      16'b0000000001000000: n4233 = poll_cnt;
      16'b0000000000100000: n4233 = poll_cnt;
      16'b0000000000010000: n4233 = poll_cnt;
      16'b0000000000001000: n4233 = poll_cnt;
      16'b0000000000000100: n4233 = poll_cnt;
      16'b0000000000000010: n4233 = poll_cnt;
      16'b0000000000000001: n4233 = poll_cnt;
      default: n4233 = poll_cnt;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4234 = poll_idx;
      16'b0100000000000000: n4234 = poll_idx;
      16'b0010000000000000: n4234 = poll_idx;
      16'b0001000000000000: n4234 = poll_idx;
      16'b0000100000000000: n4234 = n4075;
      16'b0000010000000000: n4234 = poll_idx;
      16'b0000001000000000: n4234 = poll_idx;
      16'b0000000100000000: n4234 = poll_idx;
      16'b0000000010000000: n4234 = poll_idx;
      16'b0000000001000000: n4234 = poll_idx;
      16'b0000000000100000: n4234 = poll_idx;
      16'b0000000000010000: n4234 = poll_idx;
      16'b0000000000001000: n4234 = poll_idx;
      16'b0000000000000100: n4234 = poll_idx;
      16'b0000000000000010: n4234 = poll_idx;
      16'b0000000000000001: n4234 = poll_idx;
      default: n4234 = poll_idx;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4235 = polling;
      16'b0100000000000000: n4235 = polling;
      16'b0010000000000000: n4235 = polling;
      16'b0001000000000000: n4235 = n4130;
      16'b0000100000000000: n4235 = n4077;
      16'b0000010000000000: n4235 = polling;
      16'b0000001000000000: n4235 = polling;
      16'b0000000100000000: n4235 = polling;
      16'b0000000010000000: n4235 = polling;
      16'b0000000001000000: n4235 = polling;
      16'b0000000000100000: n4235 = polling;
      16'b0000000000010000: n4235 = polling;
      16'b0000000000001000: n4235 = polling;
      16'b0000000000000100: n4235 = polling;
      16'b0000000000000010: n4235 = polling;
      16'b0000000000000001: n4235 = polling;
      default: n4235 = polling;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4236 = pll_mask;
      16'b0100000000000000: n4236 = pll_mask;
      16'b0010000000000000: n4236 = pll_mask;
      16'b0001000000000000: n4236 = pll_mask;
      16'b0000100000000000: n4236 = n4078;
      16'b0000010000000000: n4236 = pll_mask;
      16'b0000001000000000: n4236 = pll_mask;
      16'b0000000100000000: n4236 = pll_mask;
      16'b0000000010000000: n4236 = pll_mask;
      16'b0000000001000000: n4236 = pll_mask;
      16'b0000000000100000: n4236 = pll_mask;
      16'b0000000000010000: n4236 = pll_mask;
      16'b0000000000001000: n4236 = pll_mask;
      16'b0000000000000100: n4236 = pll_mask;
      16'b0000000000000010: n4236 = pll_mask;
      16'b0000000000000001: n4236 = pll_mask;
      default: n4236 = pll_mask;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4237 = poll_reg;
      16'b0100000000000000: n4237 = poll_reg;
      16'b0010000000000000: n4237 = poll_reg;
      16'b0001000000000000: n4237 = poll_reg;
      16'b0000100000000000: n4237 = n3965;
      16'b0000010000000000: n4237 = poll_reg;
      16'b0000001000000000: n4237 = poll_reg;
      16'b0000000100000000: n4237 = poll_reg;
      16'b0000000010000000: n4237 = poll_reg;
      16'b0000000001000000: n4237 = poll_reg;
      16'b0000000000100000: n4237 = poll_reg;
      16'b0000000000010000: n4237 = poll_reg;
      16'b0000000000001000: n4237 = poll_reg;
      16'b0000000000000100: n4237 = poll_reg;
      16'b0000000000000010: n4237 = poll_reg;
      16'b0000000000000001: n4237 = poll_reg;
      default: n4237 = poll_reg;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4238 = clip_ever;
      16'b0100000000000000: n4238 = clip_ever;
      16'b0010000000000000: n4238 = clip_ever;
      16'b0001000000000000: n4238 = clip_ever;
      16'b0000100000000000: n4238 = n3952;
      16'b0000010000000000: n4238 = clip_ever;
      16'b0000001000000000: n4238 = clip_ever;
      16'b0000000100000000: n4238 = clip_ever;
      16'b0000000010000000: n4238 = clip_ever;
      16'b0000000001000000: n4238 = clip_ever;
      16'b0000000000100000: n4238 = clip_ever;
      16'b0000000000010000: n4238 = clip_ever;
      16'b0000000000001000: n4238 = clip_ever;
      16'b0000000000000100: n4238 = clip_ever;
      16'b0000000000000010: n4238 = clip_ever;
      16'b0000000000000001: n4238 = clip_ever;
      default: n4238 = clip_ever;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4239 = cfg_bad;
      16'b0100000000000000: n4239 = cfg_bad;
      16'b0010000000000000: n4239 = cfg_bad;
      16'b0001000000000000: n4239 = cfg_bad;
      16'b0000100000000000: n4239 = n3953;
      16'b0000010000000000: n4239 = cfg_bad;
      16'b0000001000000000: n4239 = cfg_bad;
      16'b0000000100000000: n4239 = cfg_bad;
      16'b0000000010000000: n4239 = cfg_bad;
      16'b0000000001000000: n4239 = cfg_bad;
      16'b0000000000100000: n4239 = cfg_bad;
      16'b0000000000010000: n4239 = cfg_bad;
      16'b0000000000001000: n4239 = cfg_bad;
      16'b0000000000000100: n4239 = cfg_bad;
      16'b0000000000000010: n4239 = cfg_bad;
      16'b0000000000000001: n4239 = cfg_bad;
      default: n4239 = cfg_bad;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4240 = pll_lost;
      16'b0100000000000000: n4240 = pll_lost;
      16'b0010000000000000: n4240 = pll_lost;
      16'b0001000000000000: n4240 = pll_lost;
      16'b0000100000000000: n4240 = n3954;
      16'b0000010000000000: n4240 = pll_lost;
      16'b0000001000000000: n4240 = pll_lost;
      16'b0000000100000000: n4240 = pll_lost;
      16'b0000000010000000: n4240 = pll_lost;
      16'b0000000001000000: n4240 = pll_lost;
      16'b0000000000100000: n4240 = pll_lost;
      16'b0000000000010000: n4240 = pll_lost;
      16'b0000000000001000: n4240 = pll_lost;
      16'b0000000000000100: n4240 = pll_lost;
      16'b0000000000000010: n4240 = pll_lost;
      16'b0000000000000001: n4240 = pll_lost;
      default: n4240 = pll_lost;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n4182)
      16'b1000000000000000: n4242 = ot_ever;
      16'b0100000000000000: n4242 = ot_ever;
      16'b0010000000000000: n4242 = ot_ever;
      16'b0001000000000000: n4242 = ot_ever;
      16'b0000100000000000: n4242 = n3956;
      16'b0000010000000000: n4242 = ot_ever;
      16'b0000001000000000: n4242 = ot_ever;
      16'b0000000100000000: n4242 = ot_ever;
      16'b0000000010000000: n4242 = ot_ever;
      16'b0000000001000000: n4242 = ot_ever;
      16'b0000000000100000: n4242 = ot_ever;
      16'b0000000000010000: n4242 = ot_ever;
      16'b0000000000001000: n4242 = ot_ever;
      16'b0000000000000100: n4242 = ot_ever;
      16'b0000000000000010: n4242 = ot_ever;
      16'b0000000000000001: n4242 = ot_ever;
      default: n4242 = ot_ever;
    endcase
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4368 <= 1'b0;
    else
      n4368 <= n4184;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4369 <= 1'b0;
    else
      n4369 <= n4191;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4370 <= 7'b0000000;
    else
      n4370 <= n4193;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4371 <= 8'b00000000;
    else
      n4371 <= n4194;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4372 <= 8'b00000000;
    else
      n4372 <= n4195;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4373 <= 1'b0;
    else
      n4373 <= n4198;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4374 <= 1'b0;
    else
      n4374 <= n4200;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4375 <= 1'b0;
    else
      n4375 <= n4201;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4376 <= 1'b0;
    else
      n4376 <= n4202;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4377 <= 8'b00000000;
    else
      n4377 <= n4203;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4378 <= 8'b00000000;
    else
      n4378 <= n4204;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4379 <= 4'b0000;
    else
      n4379 <= n4211;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4380 <= 23'b00000000000000000000000;
    else
      n4380 <= n4213;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4381 <= 2'b00;
    else
      n4381 <= n4215;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4382 <= 4'b0000;
    else
      n4382 <= n4217;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4383 <= 3'b000;
    else
      n4383 <= n4218;
  /*# adau_sequencer.vhd:109:12 */
  assign n4384 = ~n3612;
  /*# adau_sequencer.vhd:532:9 */
  assign n4385 = n4384 ? n4219 : vfy_mask;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk)
    n4386 <= n4385;
  initial
    n4386 = 6'b000000;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4387 <= 1'b0;
    else
      n4387 <= n4220;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4388 <= 1'b0;
    else
      n4388 <= n4222;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4389 <= 7'b0000000;
    else
      n4389 <= n4223;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4390 <= 8'b00000000;
    else
      n4390 <= n4224;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4391 <= 1'b0;
    else
      n4391 <= n4226;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4392 <= 4'b0000;
    else
      n4392 <= n4227;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4393 <= 4'b0000;
    else
      n4393 <= n4228;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4394 <= 1'b0;
    else
      n4394 <= n4229;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4395 <= 1'b1;
    else
      n4395 <= n4230;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4396 <= 21'b000000000000000000000;
    else
      n4396 <= n4231;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4397 <= 1'b0;
    else
      n4397 <= n4232;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4398 <= 25'b0000000000000000000000000;
    else
      n4398 <= n4233;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4399 <= 2'b00;
    else
      n4399 <= n4234;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4400 <= 1'b0;
    else
      n4400 <= n4235;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4401 <= 4'b0000;
    else
      n4401 <= n4236;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4402 <= 3'b000;
    else
      n4402 <= n4237;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4403 <= 4'b0000;
    else
      n4403 <= n4238;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4404 <= 4'b0000;
    else
      n4404 <= n4239;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4405 <= 4'b0000;
    else
      n4405 <= n4240;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n3612)
    if (n3612)
      n4406 <= 4'b0000;
    else
      n4406 <= n4242;
  /*# adau_sequencer.vhd:616:51 */
  reg [15:0] n4407[11:0] ; // memory
  initial begin
    n4407[11] = 16'b0000000000000001;
    n4407[10] = 16'b0000110110100000;
    n4407[9] = 16'b0000110010100000;
    n4407[8] = 16'b0000101110100000;
    n4407[7] = 16'b0000101010100000;
    n4407[6] = 16'b0000010000111111;
    n4407[5] = 16'b0000100111111000;
    n4407[4] = 16'b0000100000110010;
    n4407[3] = 16'b0000011100010000;
    n4407[2] = 16'b0000011000001000;
    n4407[1] = 16'b0000010101011011;
    n4407[0] = 16'b0000000100000011;
    end
  assign n4409 = n4407[reg_idx];
  /*# adau_sequencer.vhd:616:51 */
  /*# adau_sequencer.vhd:676:68 */
  reg [7:0] n4410[3:0] ; // memory
  initial begin
    n4410[3] = 8'b01010100;
    n4410[2] = 8'b00010000;
    n4410[1] = 8'b01010100;
    n4410[0] = 8'b00010000;
    end
  assign n4412 = n4410[adc_idx];
  /*# adau_sequencer.vhd:676:68 */
  /*# adau_sequencer.vhd:678:68 */
  reg [7:0] n4413[3:0] ; // memory
  initial begin
    n4413[3] = 8'b01110110;
    n4413[2] = 8'b00110010;
    n4413[1] = 8'b01110110;
    n4413[0] = 8'b00110010;
    end
  assign n4415 = n4413[adc_idx];
  /*# adau_sequencer.vhd:678:68 */
  /*# adau_sequencer.vhd:776:72 */
  assign n4416 = n3864[95:8]; // extract
  /*# adau_sequencer.vhd:776:51 */
  assign n4418 = {40'bX, n4416};
  /*# adau_sequencer.vhd:776:51 */
  assign n4419 = n4418[n3862 * 16 +: 16]; //(Bmux)
  /*# adau_sequencer.vhd:776:72 */
  assign n4420 = n4419[7:0]; // extract
  /*# adau_sequencer.vhd:778:70 */
  assign n4421 = n3870[95:8]; // extract
  /*# adau_sequencer.vhd:778:50 */
  assign n4423 = {40'bX, n4421};
  /*# adau_sequencer.vhd:778:50 */
  assign n4424 = n4423[n3868 * 16 +: 16]; //(Bmux)
  /*# adau_sequencer.vhd:778:70 */
  assign n4425 = n4424[7:0]; // extract
  /*# adau_sequencer.vhd:808:41 */
  assign n4426 = poll_idx[1]; // extract
  /*# adau_sequencer.vhd:808:41 */
  assign n4427 = ~n4426;
  /*# adau_sequencer.vhd:808:41 */
  assign n4428 = poll_idx[0]; // extract
  /*# adau_sequencer.vhd:808:41 */
  assign n4429 = ~n4428;
  /*# adau_sequencer.vhd:808:41 */
  assign n4430 = n4427 & n4429;
  /*# adau_sequencer.vhd:808:41 */
  assign n4431 = n4427 & n4428;
  /*# adau_sequencer.vhd:808:41 */
  assign n4432 = n4426 & n4429;
  /*# adau_sequencer.vhd:808:41 */
  assign n4433 = n4426 & n4428;
  /*# adau_sequencer.vhd:808:41 */
  assign n4434 = pll_mask[0]; // extract
  /*# adau_sequencer.vhd:808:41 */
  assign n4435 = n4430 ? n3892 : n4434;
  /*# adau_sequencer.vhd:808:41 */
  assign n4436 = pll_mask[1]; // extract
  /*# adau_sequencer.vhd:808:41 */
  assign n4437 = n4431 ? n3892 : n4436;
  /*# adau_sequencer.vhd:808:41 */
  assign n4438 = pll_mask[2]; // extract
  /*# adau_sequencer.vhd:808:41 */
  assign n4439 = n4432 ? n3892 : n4438;
  /*# adau_sequencer.vhd:808:41 */
  assign n4440 = pll_mask[3]; // extract
  /*# adau_sequencer.vhd:808:41 */
  assign n4441 = n4433 ? n3892 : n4440;
  /*# adau_sequencer.vhd:808:41 */
  assign n4442 = {n4441, n4439, n4437, n4435};
  /*# adau_sequencer.vhd:810:45 */
  assign n4443 = poll_idx[1]; // extract
  /*# adau_sequencer.vhd:810:45 */
  assign n4444 = ~n4443;
  /*# adau_sequencer.vhd:810:45 */
  assign n4445 = poll_idx[0]; // extract
  /*# adau_sequencer.vhd:810:45 */
  assign n4446 = ~n4445;
  /*# adau_sequencer.vhd:810:45 */
  assign n4447 = n4444 & n4446;
  /*# adau_sequencer.vhd:810:45 */
  assign n4448 = n4444 & n4445;
  /*# adau_sequencer.vhd:810:45 */
  assign n4449 = n4443 & n4446;
  /*# adau_sequencer.vhd:810:45 */
  assign n4450 = n4443 & n4445;
  /*# adau_sequencer.vhd:810:45 */
  assign n4451 = pll_lost[0]; // extract
  /*# adau_sequencer.vhd:810:45 */
  assign n4452 = n4447 ? 1'b1 : n4451;
  /*# adau_sequencer.vhd:810:45 */
  assign n4453 = pll_lost[1]; // extract
  /*# adau_sequencer.vhd:810:45 */
  assign n4454 = n4448 ? 1'b1 : n4453;
  /*# adau_sequencer.vhd:810:45 */
  assign n4455 = pll_lost[2]; // extract
  /*# adau_sequencer.vhd:810:45 */
  assign n4456 = n4449 ? 1'b1 : n4455;
  /*# adau_sequencer.vhd:810:45 */
  assign n4457 = pll_lost[3]; // extract
  /*# adau_sequencer.vhd:810:45 */
  assign n4458 = n4450 ? 1'b1 : n4457;
  /*# adau_sequencer.vhd:810:45 */
  assign n4459 = {n4458, n4456, n4454, n4452};
  /*# adau_sequencer.vhd:815:45 */
  assign n4460 = poll_idx[1]; // extract
  /*# adau_sequencer.vhd:815:45 */
  assign n4461 = ~n4460;
  /*# adau_sequencer.vhd:815:45 */
  assign n4462 = poll_idx[0]; // extract
  /*# adau_sequencer.vhd:815:45 */
  assign n4463 = ~n4462;
  /*# adau_sequencer.vhd:815:45 */
  assign n4464 = n4461 & n4463;
  /*# adau_sequencer.vhd:815:45 */
  assign n4465 = n4461 & n4462;
  /*# adau_sequencer.vhd:815:45 */
  assign n4466 = n4460 & n4463;
  /*# adau_sequencer.vhd:815:45 */
  assign n4467 = n4460 & n4462;
  /*# adau_sequencer.vhd:815:45 */
  assign n4468 = ot_ever[0]; // extract
  /*# adau_sequencer.vhd:815:45 */
  assign n4469 = n4464 ? 1'b1 : n4468;
  /*# adau_sequencer.vhd:815:45 */
  assign n4470 = ot_ever[1]; // extract
  /*# adau_sequencer.vhd:815:45 */
  assign n4471 = n4465 ? 1'b1 : n4470;
  /*# adau_sequencer.vhd:815:45 */
  assign n4472 = ot_ever[2]; // extract
  /*# adau_sequencer.vhd:815:45 */
  assign n4473 = n4466 ? 1'b1 : n4472;
  /*# adau_sequencer.vhd:815:45 */
  assign n4474 = ot_ever[3]; // extract
  /*# adau_sequencer.vhd:815:45 */
  assign n4475 = n4467 ? 1'b1 : n4474;
  /*# adau_sequencer.vhd:815:45 */
  assign n4476 = {n4475, n4473, n4471, n4469};
  /*# adau_sequencer.vhd:819:45 */
  assign n4477 = poll_idx[1]; // extract
  /*# adau_sequencer.vhd:819:45 */
  assign n4478 = ~n4477;
  /*# adau_sequencer.vhd:819:45 */
  assign n4479 = poll_idx[0]; // extract
  /*# adau_sequencer.vhd:819:45 */
  assign n4480 = ~n4479;
  /*# adau_sequencer.vhd:819:45 */
  assign n4481 = n4478 & n4480;
  /*# adau_sequencer.vhd:819:45 */
  assign n4482 = n4478 & n4479;
  /*# adau_sequencer.vhd:819:45 */
  assign n4483 = n4477 & n4480;
  /*# adau_sequencer.vhd:819:45 */
  assign n4484 = n4477 & n4479;
  /*# adau_sequencer.vhd:819:45 */
  assign n4485 = clip_ever[0]; // extract
  /*# adau_sequencer.vhd:819:45 */
  assign n4486 = n4481 ? 1'b1 : n4485;
  /*# adau_sequencer.vhd:819:45 */
  assign n4487 = clip_ever[1]; // extract
  /*# adau_sequencer.vhd:819:45 */
  assign n4488 = n4482 ? 1'b1 : n4487;
  /*# adau_sequencer.vhd:819:45 */
  assign n4489 = clip_ever[2]; // extract
  /*# adau_sequencer.vhd:819:45 */
  assign n4490 = n4483 ? 1'b1 : n4489;
  /*# adau_sequencer.vhd:819:45 */
  assign n4491 = clip_ever[3]; // extract
  /*# adau_sequencer.vhd:819:45 */
  assign n4492 = n4484 ? 1'b1 : n4491;
  /*# adau_sequencer.vhd:819:45 */
  assign n4493 = {n4492, n4490, n4488, n4486};
  /*# adau_sequencer.vhd:823:57 */
  assign n4495 = {32'bX, 96'b000000010000000000001001000000000001100100000000000000000000000100000101010110110000011000001000};
  /*# adau_sequencer.vhd:823:57 */
  assign n4496 = n4495[n3928 * 16 +: 16]; //(Bmux)
  /*# adau_sequencer.vhd:823:78 */
  assign n4497 = n4496[7:0]; // extract
  /*# adau_sequencer.vhd:824:45 */
  assign n4498 = poll_idx[1]; // extract
  /*# adau_sequencer.vhd:824:45 */
  assign n4499 = ~n4498;
  /*# adau_sequencer.vhd:824:45 */
  assign n4500 = poll_idx[0]; // extract
  /*# adau_sequencer.vhd:824:45 */
  assign n4501 = ~n4500;
  /*# adau_sequencer.vhd:824:45 */
  assign n4502 = n4499 & n4501;
  /*# adau_sequencer.vhd:824:45 */
  assign n4503 = n4499 & n4500;
  /*# adau_sequencer.vhd:824:45 */
  assign n4504 = n4498 & n4501;
  /*# adau_sequencer.vhd:824:45 */
  assign n4505 = n4498 & n4500;
  /*# adau_sequencer.vhd:824:45 */
  assign n4506 = cfg_bad[0]; // extract
  /*# adau_sequencer.vhd:824:45 */
  assign n4507 = n4502 ? 1'b1 : n4506;
  /*# adau_sequencer.vhd:824:45 */
  assign n4508 = cfg_bad[1]; // extract
  /*# adau_sequencer.vhd:824:45 */
  assign n4509 = n4503 ? 1'b1 : n4508;
  /*# adau_sequencer.vhd:824:45 */
  assign n4510 = cfg_bad[2]; // extract
  /*# adau_sequencer.vhd:824:45 */
  assign n4511 = n4504 ? 1'b1 : n4510;
  /*# adau_sequencer.vhd:824:45 */
  assign n4512 = cfg_bad[3]; // extract
  /*# adau_sequencer.vhd:824:45 */
  assign n4513 = n4505 ? 1'b1 : n4512;
  /*# adau_sequencer.vhd:824:45 */
  assign n4514 = {n4513, n4511, n4509, n4507};
  /*# adau_sequencer.vhd:828:33 */
  assign n4515 = poll_idx[1]; // extract
  /*# adau_sequencer.vhd:828:33 */
  assign n4516 = ~n4515;
  /*# adau_sequencer.vhd:828:33 */
  assign n4517 = poll_idx[0]; // extract
  /*# adau_sequencer.vhd:828:33 */
  assign n4518 = ~n4517;
  /*# adau_sequencer.vhd:828:33 */
  assign n4519 = n4516 & n4518;
  /*# adau_sequencer.vhd:828:33 */
  assign n4520 = n4516 & n4517;
  /*# adau_sequencer.vhd:828:33 */
  assign n4521 = n4515 & n4518;
  /*# adau_sequencer.vhd:828:33 */
  assign n4522 = n4515 & n4517;
  /*# adau_sequencer.vhd:828:33 */
  assign n4523 = pll_mask[0]; // extract
  /*# adau_sequencer.vhd:828:33 */
  assign n4524 = n4519 ? 1'b0 : n4523;
  /*# adau_sequencer.vhd:828:33 */
  assign n4525 = pll_mask[1]; // extract
  /*# adau_sequencer.vhd:828:33 */
  assign n4526 = n4520 ? 1'b0 : n4525;
  /*# adau_sequencer.vhd:828:33 */
  assign n4527 = pll_mask[2]; // extract
  /*# adau_sequencer.vhd:828:33 */
  assign n4528 = n4521 ? 1'b0 : n4527;
  /*# adau_sequencer.vhd:828:33 */
  assign n4529 = pll_mask[3]; // extract
  /*# adau_sequencer.vhd:828:33 */
  assign n4530 = n4522 ? 1'b0 : n4529;
  /*# adau_sequencer.vhd:828:33 */
  assign n4531 = {n4530, n4528, n4526, n4524};
  /*# adau_sequencer.vhd:860:62 */
  assign n4533 = {32'bX, 96'b000000000000000100000001000000110000010000111111000001010101101100000110000010000000100111111000};
  /*# adau_sequencer.vhd:860:62 */
  assign n4534 = n4533[n3989 * 16 +: 16]; //(Bmux)
  /*# adau_sequencer.vhd:860:82 */
  assign n4535 = n4534[7:0]; // extract
  /*# adau_sequencer.vhd:861:37 */
  assign n4536 = vfy_idx[2]; // extract
  /*# adau_sequencer.vhd:861:37 */
  assign n4537 = ~n4536;
  /*# adau_sequencer.vhd:861:37 */
  assign n4538 = vfy_idx[1]; // extract
  /*# adau_sequencer.vhd:861:37 */
  assign n4539 = ~n4538;
  /*# adau_sequencer.vhd:861:37 */
  assign n4540 = n4537 & n4539;
  /*# adau_sequencer.vhd:861:37 */
  assign n4541 = n4537 & n4538;
  /*# adau_sequencer.vhd:861:37 */
  assign n4542 = n4536 & n4539;
  /*# adau_sequencer.vhd:861:37 */
  assign n4543 = vfy_idx[0]; // extract
  /*# adau_sequencer.vhd:861:37 */
  assign n4544 = ~n4543;
  /*# adau_sequencer.vhd:861:37 */
  assign n4545 = n4540 & n4544;
  /*# adau_sequencer.vhd:861:37 */
  assign n4546 = n4540 & n4543;
  /*# adau_sequencer.vhd:861:37 */
  assign n4547 = n4541 & n4544;
  /*# adau_sequencer.vhd:861:37 */
  assign n4548 = n4541 & n4543;
  /*# adau_sequencer.vhd:861:37 */
  assign n4549 = n4542 & n4544;
  /*# adau_sequencer.vhd:861:37 */
  assign n4550 = n4542 & n4543;
  /*# adau_sequencer.vhd:861:37 */
  assign n4551 = vfy_mask[0]; // extract
  /*# adau_sequencer.vhd:861:37 */
  assign n4552 = n4545 ? 1'b1 : n4551;
  /*# adau_sequencer.vhd:861:37 */
  assign n4553 = vfy_mask[1]; // extract
  /*# adau_sequencer.vhd:861:37 */
  assign n4554 = n4546 ? 1'b1 : n4553;
  /*# adau_sequencer.vhd:861:37 */
  assign n4555 = vfy_mask[2]; // extract
  /*# adau_sequencer.vhd:861:37 */
  assign n4556 = n4547 ? 1'b1 : n4555;
  /*# adau_sequencer.vhd:861:37 */
  assign n4557 = vfy_mask[3]; // extract
  /*# adau_sequencer.vhd:861:37 */
  assign n4558 = n4548 ? 1'b1 : n4557;
  /*# adau_sequencer.vhd:861:37 */
  assign n4559 = vfy_mask[4]; // extract
  /*# adau_sequencer.vhd:861:37 */
  assign n4560 = n4549 ? 1'b1 : n4559;
  /*# adau_sequencer.vhd:861:37 */
  assign n4561 = vfy_mask[5]; // extract
  /*# adau_sequencer.vhd:861:37 */
  assign n4562 = n4550 ? 1'b1 : n4561;
  /*# adau_sequencer.vhd:861:37 */
  assign n4563 = {n4562, n4560, n4558, n4556, n4554, n4552};
endmodule
