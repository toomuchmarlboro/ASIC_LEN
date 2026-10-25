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
  wire [7:0] n4457;
  wire [7:0] n4458;
  wire [7:0] n4459;
  wire [1:0] n4461;
  wire [7:0] n4462;
  localparam [7:0] n4464 = 8'b00010001;
  wire n4469;
  wire n4472;
  wire [31:0] n4473;
  wire n4475;
  wire [31:0] n4476;
  wire [31:0] n4478;
  wire [22:0] n4479;
  wire n4480;
  wire [3:0] n4483;
  wire [3:0] n4484;
  wire [22:0] n4485;
  wire n4487;
  wire n4489;
  wire [3:0] n4491;
  wire n4493;
  wire n4494;
  wire n4495;
  wire [7:0] n4497;
  wire n4500;
  wire n4503;
  wire n4506;
  wire n4509;
  wire [3:0] n4510;
  wire n4511;
  reg n4512;
  wire n4513;
  reg n4514;
  wire n4515;
  reg n4516;
  wire n4517;
  reg n4518;
  wire n4525;
  wire n4527;
  wire [7:0] n4528;
  wire [3:0] n4530;
  wire [3:0] n4531;
  wire n4532;
  wire n4534;
  wire [6:0] n4536;
  wire n4538;
  wire [3:0] n4541;
  wire [6:0] n4542;
  wire n4544;
  wire n4545;
  wire [3:0] n4546;
  wire [6:0] n4547;
  wire n4548;
  wire n4550;
  wire n4551;
  wire n4552;
  wire n4554;
  wire [15:0] n4562;
  wire [15:0] n4564;
  wire [7:0] n4566;
  wire n4568;
  wire [15:0] n4575;
  wire [7:0] n4576;
  wire n4578;
  wire [15:0] n4585;
  wire [15:0] n4586;
  wire [15:0] n4587;
  wire n4595;
  wire n4598;
  wire n4601;
  wire n4604;
  wire [3:0] n4606;
  reg [6:0] n4607;
  wire [7:0] n4608;
  wire [7:0] n4609;
  wire n4611;
  wire [3:0] n4613;
  wire n4615;
  wire n4616;
  wire n4618;
  wire n4619;
  wire n4621;
  wire n4622;
  wire n4624;
  wire [1:0] n4626;
  wire [3:0] n4629;
  wire [1:0] n4631;
  wire [20:0] n4633;
  wire [3:0] n4635;
  wire [3:0] n4637;
  wire [1:0] n4638;
  wire [3:0] n4640;
  wire n4641;
  wire n4642;
  wire [3:0] n4643;
  wire n4644;
  wire [3:0] n4645;
  wire n4646;
  wire n4648;
  wire [31:0] n4649;
  wire n4651;
  wire n4652;
  wire n4653;
  wire [31:0] n4654;
  wire n4656;
  wire n4657;
  wire n4658;
  wire [31:0] n4659;
  wire [31:0] n4661;
  wire [20:0] n4662;
  wire n4663;
  wire [3:0] n4666;
  wire [1:0] n4668;
  wire [3:0] n4670;
  wire [2:0] n4672;
  wire n4674;
  wire [3:0] n4676;
  wire [1:0] n4678;
  wire [3:0] n4680;
  wire [2:0] n4681;
  wire n4683;
  wire n4684;
  wire [3:0] n4685;
  wire [1:0] n4686;
  wire [3:0] n4687;
  wire [2:0] n4688;
  wire n4689;
  wire [20:0] n4690;
  wire n4691;
  wire n4693;
  wire n4701;
  wire n4704;
  wire n4707;
  wire n4710;
  wire [3:0] n4712;
  reg [6:0] n4713;
  wire [6:0] n4716;
  wire [2:0] n4719;
  localparam [95:0] n4721 = 96'b000000010000000000001001000000000001100100000000000000000000000100000101010110110000011000001000;
  wire [2:0] n4725;
  localparam [95:0] n4727 = 96'b000000000000000100000001000000110000010000111111000001010101101100000110000010000000100111111000;
  wire [7:0] n4729;
  wire n4731;
  wire [3:0] n4733;
  wire n4735;
  wire n4736;
  wire n4738;
  wire n4739;
  wire n4741;
  wire n4742;
  wire n4744;
  wire n4745;
  wire [30:0] n4746;
  wire n4749;
  wire n4751;
  wire n4752;
  wire n4753;
  wire [3:0] n4758;
  wire n4760;
  wire n4765;
  wire [3:0] n4770;
  wire n4772;
  wire [3:0] n4773;
  wire n4775;
  wire [3:0] n4780;
  wire n4782;
  wire [2:0] n4785;
  wire n4788;
  wire [3:0] n4793;
  wire [2:0] n4794;
  reg [3:0] n4795;
  reg [3:0] n4796;
  reg [3:0] n4797;
  reg [3:0] n4798;
  reg [3:0] n4800;
  wire n4802;
  wire [3:0] n4807;
  wire [3:0] n4808;
  wire [3:0] n4809;
  wire [3:0] n4810;
  wire [3:0] n4811;
  wire [3:0] n4813;
  wire n4815;
  wire n4817;
  wire [2:0] n4819;
  wire [2:0] n4821;
  wire [2:0] n4822;
  wire [1:0] n4824;
  wire n4825;
  wire n4827;
  wire [7:0] n4829;
  wire n4831;
  wire n4833;
  wire n4834;
  wire n4836;
  wire [7:0] n4838;
  wire n4840;
  wire n4842;
  wire n4843;
  wire [2:0] n4846;
  wire n4849;
  wire [5:0] n4854;
  wire [4:0] n4855;
  wire [4:0] n4856;
  wire [4:0] n4857;
  wire n4858;
  wire n4859;
  wire [5:0] n4860;
  wire n4861;
  wire n4862;
  wire n4863;
  wire n4864;
  wire n4865;
  wire [3:0] n4866;
  wire [3:0] n4867;
  wire [3:0] n4868;
  wire [5:0] n4869;
  wire [5:0] n4870;
  wire n4872;
  wire [7:0] n4873;
  wire n4875;
  wire n4877;
  wire n4879;
  wire n4881;
  wire n4883;
  wire n4885;
  wire n4886;
  wire n4887;
  wire n4889;
  wire n4890;
  wire [7:0] n4891;
  wire n4892;
  wire [7:0] n4893;
  wire n4894;
  wire n4896;
  wire [31:0] n4897;
  wire n4899;
  wire n4900;
  wire [31:0] n4901;
  wire [31:0] n4903;
  wire [3:0] n4904;
  wire [3:0] n4907;
  wire n4909;
  wire [3:0] n4910;
  wire [2:0] n4912;
  wire n4914;
  wire [3:0] n4916;
  wire [2:0] n4917;
  wire n4918;
  wire [3:0] n4919;
  wire n4921;
  wire n4922;
  wire [7:0] n4923;
  wire [7:0] n4924;
  wire [3:0] n4926;
  wire [2:0] n4927;
  wire [5:0] n4928;
  wire n4929;
  wire n4930;
  wire [3:0] n4931;
  wire [1:0] n4932;
  wire n4934;
  wire [3:0] n4935;
  wire n4936;
  wire n4937;
  wire n4938;
  wire n4939;
  wire n4941;
  wire n4942;
  wire n4943;
  wire n4944;
  wire [7:0] n4945;
  wire [7:0] n4946;
  wire [3:0] n4947;
  wire [2:0] n4948;
  wire [5:0] n4949;
  wire n4950;
  wire n4951;
  wire [3:0] n4952;
  wire n4953;
  wire n4954;
  wire n4955;
  wire n4956;
  wire n4957;
  wire n4958;
  wire n4959;
  wire n4961;
  wire n4963;
  wire [31:0] n4964;
  wire n4966;
  wire [31:0] n4967;
  wire [31:0] n4969;
  wire [24:0] n4970;
  wire [3:0] n4972;
  wire [2:0] n4974;
  wire [24:0] n4976;
  wire n4978;
  wire n4979;
  wire n4980;
  wire [24:0] n4981;
  wire n4982;
  wire [3:0] n4984;
  wire [2:0] n4985;
  wire [24:0] n4986;
  wire n4987;
  wire n4989;
  wire n4997;
  wire n5000;
  wire n5003;
  wire n5006;
  wire [3:0] n5008;
  reg [6:0] n5009;
  wire n5011;
  wire n5013;
  wire n5015;
  wire n5017;
  wire [3:0] n5018;
  reg [7:0] n5024;
  wire n5026;
  wire [3:0] n5028;
  wire n5030;
  wire n5031;
  wire n5034;
  wire [3:0] n5036;
  wire n5038;
  wire [15:0] n5039;
  reg n5041;
  reg n5048;
  reg [6:0] n5050;
  reg [7:0] n5051;
  reg [7:0] n5052;
  reg n5055;
  reg n5057;
  reg n5058;
  reg n5059;
  reg [7:0] n5060;
  reg [7:0] n5061;
  reg [3:0] n5068;
  reg [22:0] n5070;
  reg [1:0] n5072;
  reg [3:0] n5074;
  reg [2:0] n5075;
  reg [5:0] n5076;
  reg n5077;
  reg n5079;
  reg [6:0] n5080;
  reg [7:0] n5081;
  reg n5083;
  reg [3:0] n5084;
  reg [3:0] n5085;
  reg n5086;
  reg n5087;
  reg [20:0] n5088;
  reg n5089;
  reg [24:0] n5090;
  reg [1:0] n5091;
  reg n5092;
  reg [3:0] n5093;
  reg [2:0] n5094;
  reg [3:0] n5095;
  reg [3:0] n5096;
  reg [3:0] n5097;
  reg [3:0] n5099;
  reg n5225;
  reg n5226;
  reg [6:0] n5227;
  reg [7:0] n5228;
  reg [7:0] n5229;
  reg n5230;
  reg n5231;
  reg n5232;
  reg n5233;
  reg [7:0] n5234;
  reg [7:0] n5235;
  reg [3:0] n5236;
  reg [22:0] n5237;
  reg [1:0] n5238;
  reg [3:0] n5239;
  reg [2:0] n5240;
  wire n5241;
  wire [5:0] n5242;
  reg [5:0] n5243;
  reg n5244;
  reg n5245;
  reg [6:0] n5246;
  reg [7:0] n5247;
  reg n5248;
  reg [3:0] n5249;
  reg [3:0] n5250;
  reg n5251;
  reg n5252;
  reg [20:0] n5253;
  reg n5254;
  reg [24:0] n5255;
  reg [1:0] n5256;
  reg n5257;
  reg [3:0] n5258;
  reg [2:0] n5259;
  reg [3:0] n5260;
  reg [3:0] n5261;
  reg [3:0] n5262;
  reg [3:0] n5263;
  wire [15:0] n5266; // mem_rd
  wire [7:0] n5269; // mem_rd
  wire [7:0] n5272; // mem_rd
  wire [87:0] n5273;
  wire [127:0] n5275;
  wire [15:0] n5276;
  wire [7:0] n5277;
  wire [87:0] n5278;
  wire [127:0] n5280;
  wire [15:0] n5281;
  wire [7:0] n5282;
  wire n5283;
  wire n5284;
  wire n5285;
  wire n5286;
  wire n5287;
  wire n5288;
  wire n5289;
  wire n5290;
  wire n5291;
  wire n5292;
  wire n5293;
  wire n5294;
  wire n5295;
  wire n5296;
  wire n5297;
  wire n5298;
  wire [3:0] n5299;
  wire n5300;
  wire n5301;
  wire n5302;
  wire n5303;
  wire n5304;
  wire n5305;
  wire n5306;
  wire n5307;
  wire n5308;
  wire n5309;
  wire n5310;
  wire n5311;
  wire n5312;
  wire n5313;
  wire n5314;
  wire n5315;
  wire [3:0] n5316;
  wire n5317;
  wire n5318;
  wire n5319;
  wire n5320;
  wire n5321;
  wire n5322;
  wire n5323;
  wire n5324;
  wire n5325;
  wire n5326;
  wire n5327;
  wire n5328;
  wire n5329;
  wire n5330;
  wire n5331;
  wire n5332;
  wire [3:0] n5333;
  wire n5334;
  wire n5335;
  wire n5336;
  wire n5337;
  wire n5338;
  wire n5339;
  wire n5340;
  wire n5341;
  wire n5342;
  wire n5343;
  wire n5344;
  wire n5345;
  wire n5346;
  wire n5347;
  wire n5348;
  wire n5349;
  wire [3:0] n5350;
  wire [127:0] n5352;
  wire [15:0] n5353;
  wire [7:0] n5354;
  wire n5355;
  wire n5356;
  wire n5357;
  wire n5358;
  wire n5359;
  wire n5360;
  wire n5361;
  wire n5362;
  wire n5363;
  wire n5364;
  wire n5365;
  wire n5366;
  wire n5367;
  wire n5368;
  wire n5369;
  wire n5370;
  wire [3:0] n5371;
  wire n5372;
  wire n5373;
  wire n5374;
  wire n5375;
  wire n5376;
  wire n5377;
  wire n5378;
  wire n5379;
  wire n5380;
  wire n5381;
  wire n5382;
  wire n5383;
  wire n5384;
  wire n5385;
  wire n5386;
  wire n5387;
  wire [3:0] n5388;
  wire [127:0] n5390;
  wire [15:0] n5391;
  wire [7:0] n5392;
  wire n5393;
  wire n5394;
  wire n5395;
  wire n5396;
  wire n5397;
  wire n5398;
  wire n5399;
  wire n5400;
  wire n5401;
  wire n5402;
  wire n5403;
  wire n5404;
  wire n5405;
  wire n5406;
  wire n5407;
  wire n5408;
  wire n5409;
  wire n5410;
  wire n5411;
  wire n5412;
  wire n5413;
  wire n5414;
  wire n5415;
  wire n5416;
  wire n5417;
  wire n5418;
  wire n5419;
  wire [5:0] n5420;
  assign boot_done = boot_done_i; //(module output)
  assign udp_ack = n5225; //(module output)
  assign i2c_ena = n5226; //(module output)
  assign i2c_addr = n5227; //(module output)
  assign i2c_reg_addr = n5228; //(module output)
  assign i2c_data_wr = n5229; //(module output)
  assign i2c_rd_mode = n5230; //(module output)
  assign i2c_probe = n5231; //(module output)
  assign i2c_fault = n5232; //(module output)
  assign adc_pll_lock = n5233; //(module output)
  assign adc_cfg_ok = cfg_ok_i; //(module output)
  assign dbg_rd_pll = n5234; //(module output)
  assign dbg_rd_sai = n5235; //(module output)
  assign dbg_scan_cnt = found_cnt; //(module output)
  assign dbg_scan_addr = n4464; //(module output)
  assign dbg_scan_mask = n4457; //(module output)
  assign dbg_ot = n4458; //(module output)
  assign dbg_health = n4459; //(module output)
  assign dbg_vfy_mask = n4462; //(module output)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:85:12 */
  assign state = n5236; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:88:12 */
  assign delay_cnt = n5237; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:89:12 */
  assign adc_idx = n5238; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:90:12 */
  assign reg_idx = n5239; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:91:12 */
  assign vfy_idx = n5240; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:104:12 */
  always @*
    vfy_mask = n5243; // (isignal)
  initial
    vfy_mask = 6'b000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:105:12 */
  assign cfg_ok_i = n5244; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:106:12 */
  assign boot_done_i = n5245; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:107:12 */
  assign scan_addr = n5246; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:108:12 */
  assign found_cnt = n5247; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:110:12 */
  assign scanned = n5248; // (signal)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:115:12 */
  always @*
    try_cnt = n5249; // (isignal)
  initial
    try_cnt = 4'b0000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:116:12 */
  always @*
    adr_mask = n5250; // (isignal)
  initial
    adr_mask = 4'b0000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:120:12 */
  always @*
    scan_bad = n5251; // (isignal)
  initial
    scan_bad = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:182:12 */
  always @*
    srst_pass = n5252; // (isignal)
  initial
    srst_pass = 1'b1;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:199:12 */
  always @*
    settle_cnt = n5253; // (isignal)
  initial
    settle_cnt = 21'b000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:200:12 */
  always @*
    pwup_pass = n5254; // (isignal)
  initial
    pwup_pass = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:203:12 */
  always @*
    poll_cnt = n5255; // (isignal)
  initial
    poll_cnt = 25'b0000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:204:12 */
  always @*
    poll_idx = n5256; // (isignal)
  initial
    poll_idx = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:205:12 */
  always @*
    polling = n5257; // (isignal)
  initial
    polling = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:207:12 */
  always @*
    pll_mask = n5258; // (isignal)
  initial
    pll_mask = 4'b0000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:240:12 */
  always @*
    poll_reg = n5259; // (isignal)
  initial
    poll_reg = 3'b000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:241:12 */
  always @*
    clip_ever = n5260; // (isignal)
  initial
    clip_ever = 4'b0000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:242:12 */
  always @*
    cfg_bad = n5261; // (isignal)
  initial
    cfg_bad = 4'b0000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:248:12 */
  always @*
    pll_lost = n5262; // (isignal)
  initial
    pll_lost = 4'b0000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:251:12 */
  always @*
    ot_ever = n5263; // (isignal)
  initial
    ot_ever = 4'b0000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:466:31 */
  assign n4457 = {pll_mask, adr_mask};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:469:30 */
  assign n4458 = {ot_ever, pll_lost};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:470:30 */
  assign n4459 = {cfg_bad, clip_ever};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:471:31 */
  assign n4461 = {scan_bad, 1'b0};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:471:37 */
  assign n4462 = {n4461, vfy_mask};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:482:18 */
  assign n4469 = ~rst_n;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:538:17 */
  assign n4472 = state == 4'b0000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:547:34 */
  assign n4473 = {9'b0, delay_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:547:34 */
  assign n4475 = $signed(n4473) < $signed(32'b00000000011100100111000011100000);
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:548:48 */
  assign n4476 = {9'b0, delay_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:548:48 */
  assign n4478 = n4476 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:548:38 */
  assign n4479 = n4478[22:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:549:35 */
  assign n4480 = ~scanned;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:549:21 */
  assign n4483 = n4480 ? 4'b0010 : 4'b0101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:547:21 */
  assign n4484 = n4475 ? state : n4483;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:547:21 */
  assign n4485 = n4475 ? n4479 : delay_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:545:17 */
  assign n4487 = state == 4'b0001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:561:17 */
  assign n4489 = state == 4'b0010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:569:21 */
  assign n4491 = i2c_busy ? 4'b0100 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:568:17 */
  assign n4493 = state == 4'b0011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:574:33 */
  assign n4494 = ~i2c_busy;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:575:42 */
  assign n4495 = ~i2c_addr_nack;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:576:52 */
  assign n4497 = found_cnt + 8'b00000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:578:33 */
  assign n4500 = scan_addr == 7'b0010001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:579:33 */
  assign n4503 = scan_addr == 7'b0110001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:580:33 */
  assign n4506 = scan_addr == 7'b1010001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:581:33 */
  assign n4509 = scan_addr == 7'b1110001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:577:29 */
  assign n4510 = {n4509, n4506, n4503, n4500};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:116:12 */
  assign n4511 = adr_mask[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:577:29 */
  always @*
    case (n4510)
      4'b1000: n4512 = n4511;
      4'b0100: n4512 = n4511;
      4'b0010: n4512 = n4511;
      4'b0001: n4512 = 1'b1;
      default: n4512 = n4511;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:116:12 */
  assign n4513 = adr_mask[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:577:29 */
  always @*
    case (n4510)
      4'b1000: n4514 = n4513;
      4'b0100: n4514 = n4513;
      4'b0010: n4514 = 1'b1;
      4'b0001: n4514 = n4513;
      default: n4514 = n4513;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:116:12 */
  assign n4515 = adr_mask[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:577:29 */
  always @*
    case (n4510)
      4'b1000: n4516 = n4515;
      4'b0100: n4516 = 1'b1;
      4'b0010: n4516 = n4515;
      4'b0001: n4516 = n4515;
      default: n4516 = n4515;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:116:12 */
  assign n4517 = adr_mask[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:577:29 */
  always @*
    case (n4510)
      4'b1000: n4518 = 1'b1;
      4'b0100: n4518 = n4517;
      4'b0010: n4518 = n4517;
      4'b0001: n4518 = n4517;
      default: n4518 = n4517;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:591:42 */
  assign n4525 = $unsigned(found_cnt) >= $unsigned(8'b00000100);
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:574:21 */
  assign n4527 = n4552 ? 1'b1 : scan_bad;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:574:21 */
  assign n4528 = n4548 ? n4497 : found_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:575:25 */
  assign n4530 = {n4518, n4516, n4514, n4512};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:574:21 */
  assign n4531 = n4551 ? n4530 : adr_mask;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:575:25 */
  assign n4532 = n4525 & n4495;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:599:38 */
  assign n4534 = scan_addr == 7'b1111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:604:52 */
  assign n4536 = scan_addr + 7'b0000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:574:21 */
  assign n4538 = n4545 ? 1'b0 : n5231;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:599:25 */
  assign n4541 = n4534 ? 4'b0101 : 4'b0010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:599:25 */
  assign n4542 = n4534 ? scan_addr : n4536;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:574:21 */
  assign n4544 = n4550 ? 1'b1 : scanned;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:574:21 */
  assign n4545 = n4534 & n4494;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:574:21 */
  assign n4546 = n4494 ? n4541 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:574:21 */
  assign n4547 = n4494 ? n4542 : scan_addr;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:574:21 */
  assign n4548 = n4495 & n4494;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:574:21 */
  assign n4550 = n4534 & n4494;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:574:21 */
  assign n4551 = n4495 & n4494;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:574:21 */
  assign n4552 = n4532 & n4494;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:573:17 */
  assign n4554 = state == 4'b0100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:614:21 */
  assign n4562 = pwup_pass ? 16'b0000000000000001 : n5266;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:612:21 */
  assign n4564 = srst_pass ? 16'b0000000010000000 : n4562;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:670:41 */
  assign n4566 = n4564[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:670:55 */
  assign n4568 = n4566 == 8'b00000111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:671:52 */
  assign n4575 = {8'b00000111, n5269};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:672:44 */
  assign n4576 = n4564[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:672:58 */
  assign n4578 = n4576 == 8'b00001000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:673:52 */
  assign n4585 = {8'b00001000, n5272};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:672:21 */
  assign n4586 = n4578 ? n4585 : n4564;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:670:21 */
  assign n4587 = n4568 ? n4575 : n4586;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:453:13 */
  assign n4595 = adc_idx == 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:454:13 */
  assign n4598 = adc_idx == 2'b01;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:455:13 */
  assign n4601 = adc_idx == 2'b10;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:456:13 */
  assign n4604 = adc_idx == 2'b11;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:452:9 */
  assign n4606 = {n4604, n4601, n4598, n4595};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:452:9 */
  always @*
    case (n4606)
      4'b1000: n4607 = 7'b1110001;
      4'b0100: n4607 = 7'b1010001;
      4'b0010: n4607 = 7'b0110001;
      4'b0001: n4607 = 7'b0010001;
      default: n4607 = 7'b0000000;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:677:54 */
  assign n4608 = n4587[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:678:54 */
  assign n4609 = n4587[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:609:17 */
  assign n4611 = state == 4'b0101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:685:21 */
  assign n4613 = i2c_busy ? 4'b0111 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:683:17 */
  assign n4615 = state == 4'b0110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:691:33 */
  assign n4616 = ~i2c_busy;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:691:21 */
  assign n4618 = n4642 ? 1'b1 : n5232;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:700:44 */
  assign n4619 = srst_pass | pwup_pass;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:701:39 */
  assign n4621 = reg_idx == 4'b1010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:701:28 */
  assign n4622 = n4619 | n4621;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:703:40 */
  assign n4624 = adc_idx == 2'b11;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:711:52 */
  assign n4626 = adc_idx + 2'b01;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:703:29 */
  assign n4629 = n4624 ? 4'b1000 : 4'b0101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:703:29 */
  assign n4631 = n4624 ? 2'b00 : n4626;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:691:21 */
  assign n4633 = n4646 ? 21'b000000000000000000000 : settle_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:715:48 */
  assign n4635 = reg_idx + 4'b0001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:700:25 */
  assign n4637 = n4622 ? n4629 : 4'b0101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:691:21 */
  assign n4638 = n4644 ? n4631 : adc_idx;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:700:25 */
  assign n4640 = n4622 ? 4'b0000 : n4635;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:700:25 */
  assign n4641 = n4624 & n4622;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:691:21 */
  assign n4642 = i2c_ack_error & n4616;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:691:21 */
  assign n4643 = n4616 ? n4637 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:691:21 */
  assign n4644 = n4622 & n4616;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:691:21 */
  assign n4645 = n4616 ? n4640 : reg_idx;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:691:21 */
  assign n4646 = n4641 & n4616;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:689:17 */
  assign n4648 = state == 4'b0111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:728:56 */
  assign n4649 = {11'b0, settle_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:728:56 */
  assign n4651 = $signed(n4649) < $signed(32'b00000000000000001100001101010000);
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:728:41 */
  assign n4652 = n4651 & srst_pass;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:729:38 */
  assign n4653 = ~srst_pass;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:729:59 */
  assign n4654 = {11'b0, settle_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:729:59 */
  assign n4656 = $signed(n4654) < $signed(32'b00000000000101101110001101100000);
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:729:44 */
  assign n4657 = n4656 & n4653;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:729:24 */
  assign n4658 = n4652 | n4657;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:730:50 */
  assign n4659 = {11'b0, settle_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:730:50 */
  assign n4661 = n4659 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:730:39 */
  assign n4662 = n4661[20:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:737:37 */
  assign n4663 = ~pwup_pass;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:737:21 */
  assign n4666 = n4663 ? 4'b0101 : 4'b1001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:737:21 */
  assign n4668 = n4663 ? 2'b00 : adc_idx;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:737:21 */
  assign n4670 = n4663 ? 4'b1011 : reg_idx;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:737:21 */
  assign n4672 = n4663 ? vfy_idx : 3'b000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:737:21 */
  assign n4674 = n4663 ? 1'b1 : pwup_pass;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:731:21 */
  assign n4676 = srst_pass ? 4'b0101 : n4666;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:731:21 */
  assign n4678 = srst_pass ? 2'b00 : n4668;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:731:21 */
  assign n4680 = srst_pass ? 4'b0000 : n4670;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:731:21 */
  assign n4681 = srst_pass ? vfy_idx : n4672;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:731:21 */
  assign n4683 = srst_pass ? 1'b0 : srst_pass;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:731:21 */
  assign n4684 = srst_pass ? pwup_pass : n4674;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:728:21 */
  assign n4685 = n4658 ? state : n4676;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:728:21 */
  assign n4686 = n4658 ? adc_idx : n4678;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:728:21 */
  assign n4687 = n4658 ? reg_idx : n4680;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:728:21 */
  assign n4688 = n4658 ? vfy_idx : n4681;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:728:21 */
  assign n4689 = n4658 ? srst_pass : n4683;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:728:21 */
  assign n4690 = n4658 ? n4662 : settle_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:728:21 */
  assign n4691 = n4658 ? pwup_pass : n4684;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:720:17 */
  assign n4693 = state == 4'b1000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:453:13 */
  assign n4701 = poll_idx == 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:454:13 */
  assign n4704 = poll_idx == 2'b01;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:455:13 */
  assign n4707 = poll_idx == 2'b10;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:456:13 */
  assign n4710 = poll_idx == 2'b11;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:452:9 */
  assign n4712 = {n4710, n4707, n4704, n4701};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:452:9 */
  always @*
    case (n4712)
      4'b1000: n4713 = 7'b1110001;
      4'b0100: n4713 = 7'b1010001;
      4'b0010: n4713 = 7'b0110001;
      4'b0001: n4713 = 7'b0010001;
      default: n4713 = 7'b0000000;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:757:21 */
  assign n4716 = polling ? n4713 : 7'b0010001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:771:51 */
  assign n4719 = 3'b101 - poll_reg;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:773:50 */
  assign n4725 = 3'b101 - vfy_idx;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:770:21 */
  assign n4729 = polling ? n5277 : n5282;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:753:17 */
  assign n4731 = state == 4'b1001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:779:21 */
  assign n4733 = i2c_busy ? 4'b1011 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:778:17 */
  assign n4735 = state == 4'b1010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:33 */
  assign n4736 = ~i2c_busy;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n4738 = n4943 ? 1'b1 : n5232;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:798:46 */
  assign n4739 = ~i2c_addr_nack;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:799:48 */
  assign n4741 = i2c_data_rd != 8'b11111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:799:32 */
  assign n4742 = n4741 & n4739;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:800:48 */
  assign n4744 = i2c_data_rd != 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:800:32 */
  assign n4745 = n4744 & n4742;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:801:38 */
  assign n4746 = {28'b0, poll_reg};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:86 */
  assign n4749 = i2c_data_rd[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:804:55 */
  assign n4751 = i2c_data_rd[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:804:59 */
  assign n4752 = ~n4751;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:804:65 */
  assign n4753 = boot_done_i & n4752;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:804:41 */
  assign n4758 = n4753 ? n5316 : pll_lost;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:802:37 */
  assign n4760 = n4746 == 31'b0000000000000000000000000000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:809:55 */
  assign n4765 = i2c_data_rd[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:809:41 */
  assign n4770 = n4765 ? n5333 : ot_ever;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:807:37 */
  assign n4772 = n4746 == 31'b0000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:813:55 */
  assign n4773 = i2c_data_rd[3:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:813:68 */
  assign n4775 = n4773 != 4'b0000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:813:41 */
  assign n4780 = n4775 ? n5350 : clip_ever;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:812:37 */
  assign n4782 = n4746 == 31'b0000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:818:57 */
  assign n4785 = 3'b101 - poll_reg;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:818:44 */
  assign n4788 = i2c_data_rd != n5354;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:817:41 */
  assign n4793 = n4788 ? n5371 : cfg_bad;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:801:33 */
  assign n4794 = {n4782, n4772, n4760};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:801:33 */
  always @*
    case (n4794)
      3'b100: n4795 = pll_mask;
      3'b010: n4795 = pll_mask;
      3'b001: n4795 = n5299;
      default: n4795 = pll_mask;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:801:33 */
  always @*
    case (n4794)
      3'b100: n4796 = n4780;
      3'b010: n4796 = clip_ever;
      3'b001: n4796 = clip_ever;
      default: n4796 = clip_ever;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:801:33 */
  always @*
    case (n4794)
      3'b100: n4797 = cfg_bad;
      3'b010: n4797 = cfg_bad;
      3'b001: n4797 = cfg_bad;
      default: n4797 = n4793;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:801:33 */
  always @*
    case (n4794)
      3'b100: n4798 = pll_lost;
      3'b010: n4798 = pll_lost;
      3'b001: n4798 = n4758;
      default: n4798 = pll_lost;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:801:33 */
  always @*
    case (n4794)
      3'b100: n4800 = ot_ever;
      3'b010: n4800 = n4770;
      3'b001: n4800 = ot_ever;
      default: n4800 = ot_ever;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:822:44 */
  assign n4802 = poll_reg == 3'b000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:822:29 */
  assign n4807 = n4802 ? n5388 : pll_mask;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:798:29 */
  assign n4808 = n4745 ? n4795 : n4807;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n4809 = n4957 ? n4796 : clip_ever;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n4810 = n4958 ? n4797 : cfg_bad;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n4811 = n4959 ? n4798 : pll_lost;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n4813 = n4961 ? n4800 : ot_ever;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:826:41 */
  assign n4815 = poll_idx == 2'b11;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:827:45 */
  assign n4817 = poll_reg == 3'b101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:830:58 */
  assign n4819 = poll_reg + 3'b001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:827:33 */
  assign n4821 = n4817 ? 3'b000 : n4819;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n4822 = n4956 ? n4821 : poll_reg;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:833:53 */
  assign n4824 = poll_idx + 2'b01;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:840:46 */
  assign n4825 = ~i2c_addr_nack;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:841:44 */
  assign n4827 = vfy_idx == 3'b001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:842:53 */
  assign n4829 = i2c_data_rd & 8'b01111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:843:40 */
  assign n4831 = n4829 == 8'b00000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:104:12 */
  assign n4833 = vfy_mask[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:842:37 */
  assign n4834 = n4831 ? 1'b1 : n4833;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:846:47 */
  assign n4836 = vfy_idx == 3'b101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:847:53 */
  assign n4838 = i2c_data_rd & 8'b11111110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:848:40 */
  assign n4840 = n4838 == 8'b11111000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:104:12 */
  assign n4842 = vfy_mask[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:847:37 */
  assign n4843 = n4840 ? 1'b1 : n4842;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:851:62 */
  assign n4846 = 3'b101 - vfy_idx;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:851:51 */
  assign n4849 = i2c_data_rd == n5392;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:851:33 */
  assign n4854 = n4849 ? n5420 : vfy_mask;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:851:33 */
  assign n4855 = n4854[4:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:104:12 */
  assign n4856 = vfy_mask[4:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:846:33 */
  assign n4857 = n4836 ? n4856 : n4855;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:851:33 */
  assign n4858 = n4854[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:846:33 */
  assign n4859 = n4836 ? n4843 : n4858;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:841:33 */
  assign n4860 = {n4859, n4857};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:841:33 */
  assign n4861 = n4860[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:104:12 */
  assign n4862 = vfy_mask[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:841:33 */
  assign n4863 = n4827 ? n4862 : n4861;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:841:33 */
  assign n4864 = n4860[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:841:33 */
  assign n4865 = n4827 ? n4834 : n4864;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:841:33 */
  assign n4866 = n4860[5:2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:104:12 */
  assign n4867 = vfy_mask[5:2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:841:33 */
  assign n4868 = n4827 ? n4867 : n4866;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:840:29 */
  assign n4869 = {n4868, n4865, n4863};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:840:29 */
  assign n4870 = n4825 ? n4869 : vfy_mask;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:856:40 */
  assign n4872 = vfy_idx == 3'b101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:856:29 */
  assign n4873 = n4872 ? i2c_data_rd : n5235;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:862:40 */
  assign n4875 = vfy_idx == 3'b011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:875:48 */
  assign n4877 = i2c_data_rd == 8'b01011011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:862:29 */
  assign n4879 = n4894 ? 1'b1 : cfg_ok_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:878:43 */
  assign n4881 = vfy_idx == 3'b001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:880:48 */
  assign n4883 = i2c_data_rd != 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:880:73 */
  assign n4885 = i2c_data_rd != 8'b11111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:880:57 */
  assign n4886 = n4885 & n4883;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:881:64 */
  assign n4887 = i2c_data_rd[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:880:33 */
  assign n4889 = n4886 ? n4887 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:878:29 */
  assign n4890 = n4881 ? n4889 : n5233;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:878:29 */
  assign n4891 = n4881 ? i2c_data_rd : n5234;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:862:29 */
  assign n4892 = n4875 ? n5233 : n4890;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:862:29 */
  assign n4893 = n4875 ? n5234 : n4891;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:862:29 */
  assign n4894 = n4877 & n4875;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:887:40 */
  assign n4896 = vfy_idx == 3'b101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:889:62 */
  assign n4897 = {28'b0, try_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:889:62 */
  assign n4899 = n4897 == 32'b00000000000000000000000000001000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:889:51 */
  assign n4900 = cfg_ok_i | n4899;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:893:56 */
  assign n4901 = {28'b0, try_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:893:56 */
  assign n4903 = n4901 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:893:48 */
  assign n4904 = n4903[3:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:889:33 */
  assign n4907 = n4900 ? 4'b1100 : 4'b0000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:887:29 */
  assign n4909 = n4918 ? 1'b1 : boot_done_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:889:33 */
  assign n4910 = n4900 ? try_cnt : n4904;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:897:52 */
  assign n4912 = vfy_idx + 3'b001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:887:29 */
  assign n4914 = n4896 ? 1'b0 : n5230;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:887:29 */
  assign n4916 = n4896 ? n4907 : 4'b1001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:887:29 */
  assign n4917 = n4896 ? vfy_idx : n4912;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:887:29 */
  assign n4918 = n4900 & n4896;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:887:29 */
  assign n4919 = n4896 ? n4910 : try_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:788:25 */
  assign n4921 = polling ? 1'b0 : n4914;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:788:25 */
  assign n4922 = polling ? n5233 : n4892;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:788:25 */
  assign n4923 = polling ? n5234 : n4893;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:788:25 */
  assign n4924 = polling ? n5235 : n4873;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:788:25 */
  assign n4926 = polling ? 4'b1100 : n4916;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:788:25 */
  assign n4927 = polling ? vfy_idx : n4917;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:788:25 */
  assign n4928 = polling ? vfy_mask : n4870;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:788:25 */
  assign n4929 = polling ? cfg_ok_i : n4879;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:788:25 */
  assign n4930 = polling ? boot_done_i : n4909;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:788:25 */
  assign n4931 = polling ? try_cnt : n4919;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n4932 = n4953 ? n4824 : poll_idx;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n4934 = n4954 ? 1'b0 : polling;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n4935 = n4955 ? n4808 : pll_mask;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:788:25 */
  assign n4936 = n4815 & polling;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:788:25 */
  assign n4937 = n4745 & polling;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:788:25 */
  assign n4938 = n4745 & polling;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:788:25 */
  assign n4939 = n4745 & polling;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:788:25 */
  assign n4941 = n4745 & polling;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n4942 = n4736 ? n4921 : n5230;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n4943 = i2c_ack_error & n4736;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n4944 = n4736 ? n4922 : n5233;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n4945 = n4736 ? n4923 : n5234;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n4946 = n4736 ? n4924 : n5235;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n4947 = n4736 ? n4926 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n4948 = n4736 ? n4927 : vfy_idx;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n4949 = n4736 ? n4928 : vfy_mask;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n4950 = n4736 ? n4929 : cfg_ok_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n4951 = n4736 ? n4930 : boot_done_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n4952 = n4736 ? n4931 : try_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n4953 = polling & n4736;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n4954 = polling & n4736;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n4955 = polling & n4736;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n4956 = n4936 & n4736;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n4957 = n4937 & n4736;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n4958 = n4938 & n4736;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n4959 = n4939 & n4736;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:784:21 */
  assign n4961 = n4941 & n4736;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:783:17 */
  assign n4963 = state == 4'b1011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:916:37 */
  assign n4964 = {7'b0, poll_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:916:37 */
  assign n4966 = n4964 == 32'b00000001011111010111100001000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:922:50 */
  assign n4967 = {7'b0, poll_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:922:50 */
  assign n4969 = n4967 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:922:41 */
  assign n4970 = n4969[24:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:914:21 */
  assign n4972 = n4979 ? 4'b1001 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:914:21 */
  assign n4974 = n4980 ? 3'b001 : vfy_idx;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:916:25 */
  assign n4976 = n4966 ? 25'b0000000000000000000000000 : n4970;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:914:21 */
  assign n4978 = n4982 ? 1'b1 : polling;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:914:21 */
  assign n4979 = n4966 & boot_done_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:914:21 */
  assign n4980 = n4966 & boot_done_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:914:21 */
  assign n4981 = boot_done_i ? n4976 : poll_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:914:21 */
  assign n4982 = n4966 & boot_done_i;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:908:21 */
  assign n4984 = udp_req ? 4'b1101 : n4972;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:908:21 */
  assign n4985 = udp_req ? vfy_idx : n4974;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:908:21 */
  assign n4986 = udp_req ? poll_cnt : n4981;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:908:21 */
  assign n4987 = udp_req ? polling : n4978;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:906:17 */
  assign n4989 = state == 4'b1100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:453:13 */
  assign n4997 = udp_adc_sel == 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:454:13 */
  assign n5000 = udp_adc_sel == 2'b01;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:455:13 */
  assign n5003 = udp_adc_sel == 2'b10;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:456:13 */
  assign n5006 = udp_adc_sel == 2'b11;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:452:9 */
  assign n5008 = {n5006, n5003, n5000, n4997};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:452:9 */
  always @*
    case (n5008)
      4'b1000: n5009 = 7'b1110001;
      4'b0100: n5009 = 7'b1010001;
      4'b0010: n5009 = 7'b0110001;
      4'b0001: n5009 = 7'b0010001;
      default: n5009 = 7'b0000000;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:933:25 */
  assign n5011 = udp_ch_sel == 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:934:25 */
  assign n5013 = udp_ch_sel == 2'b01;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:935:25 */
  assign n5015 = udp_ch_sel == 2'b10;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:936:25 */
  assign n5017 = udp_ch_sel == 2'b11;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:932:21 */
  assign n5018 = {n5017, n5015, n5013, n5011};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:932:21 */
  always @*
    case (n5018)
      4'b1000: n5024 = 8'b00001101;
      4'b0100: n5024 = 8'b00001100;
      4'b0010: n5024 = 8'b00001011;
      4'b0001: n5024 = 8'b00001010;
      default: n5024 = 8'b00001010;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:926:17 */
  assign n5026 = state == 4'b1101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:944:21 */
  assign n5028 = i2c_busy ? 4'b1111 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:943:17 */
  assign n5030 = state == 4'b1110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:949:33 */
  assign n5031 = ~i2c_busy;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:949:21 */
  assign n5034 = n5031 ? 1'b1 : 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:949:21 */
  assign n5036 = n5031 ? 4'b1100 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:948:17 */
  assign n5038 = state == 4'b1111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  assign n5039 = {n5038, n5030, n5026, n4989, n4963, n4735, n4731, n4693, n4648, n4615, n4611, n4554, n4493, n4489, n4487, n4472};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5041 = n5034;
      16'b0100000000000000: n5041 = 1'b0;
      16'b0010000000000000: n5041 = 1'b0;
      16'b0001000000000000: n5041 = 1'b0;
      16'b0000100000000000: n5041 = 1'b0;
      16'b0000010000000000: n5041 = 1'b0;
      16'b0000001000000000: n5041 = 1'b0;
      16'b0000000100000000: n5041 = 1'b0;
      16'b0000000010000000: n5041 = 1'b0;
      16'b0000000001000000: n5041 = 1'b0;
      16'b0000000000100000: n5041 = 1'b0;
      16'b0000000000010000: n5041 = 1'b0;
      16'b0000000000001000: n5041 = 1'b0;
      16'b0000000000000100: n5041 = 1'b0;
      16'b0000000000000010: n5041 = 1'b0;
      16'b0000000000000001: n5041 = 1'b0;
      default: n5041 = 1'b0;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5048 = 1'b0;
      16'b0100000000000000: n5048 = 1'b0;
      16'b0010000000000000: n5048 = 1'b1;
      16'b0001000000000000: n5048 = 1'b0;
      16'b0000100000000000: n5048 = 1'b0;
      16'b0000010000000000: n5048 = 1'b0;
      16'b0000001000000000: n5048 = 1'b1;
      16'b0000000100000000: n5048 = 1'b0;
      16'b0000000010000000: n5048 = 1'b0;
      16'b0000000001000000: n5048 = 1'b0;
      16'b0000000000100000: n5048 = 1'b1;
      16'b0000000000010000: n5048 = 1'b0;
      16'b0000000000001000: n5048 = 1'b0;
      16'b0000000000000100: n5048 = 1'b1;
      16'b0000000000000010: n5048 = 1'b0;
      16'b0000000000000001: n5048 = 1'b0;
      default: n5048 = 1'b0;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5050 = n5227;
      16'b0100000000000000: n5050 = n5227;
      16'b0010000000000000: n5050 = n5009;
      16'b0001000000000000: n5050 = n5227;
      16'b0000100000000000: n5050 = n5227;
      16'b0000010000000000: n5050 = n5227;
      16'b0000001000000000: n5050 = n4716;
      16'b0000000100000000: n5050 = n5227;
      16'b0000000010000000: n5050 = n5227;
      16'b0000000001000000: n5050 = n5227;
      16'b0000000000100000: n5050 = n4607;
      16'b0000000000010000: n5050 = n5227;
      16'b0000000000001000: n5050 = n5227;
      16'b0000000000000100: n5050 = scan_addr;
      16'b0000000000000010: n5050 = n5227;
      16'b0000000000000001: n5050 = n5227;
      default: n5050 = n5227;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5051 = n5228;
      16'b0100000000000000: n5051 = n5228;
      16'b0010000000000000: n5051 = n5024;
      16'b0001000000000000: n5051 = n5228;
      16'b0000100000000000: n5051 = n5228;
      16'b0000010000000000: n5051 = n5228;
      16'b0000001000000000: n5051 = n4729;
      16'b0000000100000000: n5051 = n5228;
      16'b0000000010000000: n5051 = n5228;
      16'b0000000001000000: n5051 = n5228;
      16'b0000000000100000: n5051 = n4608;
      16'b0000000000010000: n5051 = n5228;
      16'b0000000000001000: n5051 = n5228;
      16'b0000000000000100: n5051 = n5228;
      16'b0000000000000010: n5051 = n5228;
      16'b0000000000000001: n5051 = n5228;
      default: n5051 = n5228;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5052 = n5229;
      16'b0100000000000000: n5052 = n5229;
      16'b0010000000000000: n5052 = udp_gain;
      16'b0001000000000000: n5052 = n5229;
      16'b0000100000000000: n5052 = n5229;
      16'b0000010000000000: n5052 = n5229;
      16'b0000001000000000: n5052 = n5229;
      16'b0000000100000000: n5052 = n5229;
      16'b0000000010000000: n5052 = n5229;
      16'b0000000001000000: n5052 = n5229;
      16'b0000000000100000: n5052 = n4609;
      16'b0000000000010000: n5052 = n5229;
      16'b0000000000001000: n5052 = n5229;
      16'b0000000000000100: n5052 = n5229;
      16'b0000000000000010: n5052 = n5229;
      16'b0000000000000001: n5052 = n5229;
      default: n5052 = n5229;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5055 = n5230;
      16'b0100000000000000: n5055 = n5230;
      16'b0010000000000000: n5055 = n5230;
      16'b0001000000000000: n5055 = n5230;
      16'b0000100000000000: n5055 = n4942;
      16'b0000010000000000: n5055 = n5230;
      16'b0000001000000000: n5055 = 1'b1;
      16'b0000000100000000: n5055 = n5230;
      16'b0000000010000000: n5055 = n5230;
      16'b0000000001000000: n5055 = n5230;
      16'b0000000000100000: n5055 = n5230;
      16'b0000000000010000: n5055 = n5230;
      16'b0000000000001000: n5055 = n5230;
      16'b0000000000000100: n5055 = 1'b0;
      16'b0000000000000010: n5055 = n5230;
      16'b0000000000000001: n5055 = n5230;
      default: n5055 = n5230;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5057 = n5231;
      16'b0100000000000000: n5057 = n5231;
      16'b0010000000000000: n5057 = n5231;
      16'b0001000000000000: n5057 = n5231;
      16'b0000100000000000: n5057 = n5231;
      16'b0000010000000000: n5057 = n5231;
      16'b0000001000000000: n5057 = n5231;
      16'b0000000100000000: n5057 = n5231;
      16'b0000000010000000: n5057 = n5231;
      16'b0000000001000000: n5057 = n5231;
      16'b0000000000100000: n5057 = n5231;
      16'b0000000000010000: n5057 = n4538;
      16'b0000000000001000: n5057 = n5231;
      16'b0000000000000100: n5057 = 1'b1;
      16'b0000000000000010: n5057 = n5231;
      16'b0000000000000001: n5057 = n5231;
      default: n5057 = n5231;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5058 = n5232;
      16'b0100000000000000: n5058 = n5232;
      16'b0010000000000000: n5058 = n5232;
      16'b0001000000000000: n5058 = n5232;
      16'b0000100000000000: n5058 = n4738;
      16'b0000010000000000: n5058 = n5232;
      16'b0000001000000000: n5058 = n5232;
      16'b0000000100000000: n5058 = n5232;
      16'b0000000010000000: n5058 = n4618;
      16'b0000000001000000: n5058 = n5232;
      16'b0000000000100000: n5058 = n5232;
      16'b0000000000010000: n5058 = n5232;
      16'b0000000000001000: n5058 = n5232;
      16'b0000000000000100: n5058 = n5232;
      16'b0000000000000010: n5058 = n5232;
      16'b0000000000000001: n5058 = n5232;
      default: n5058 = n5232;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5059 = n5233;
      16'b0100000000000000: n5059 = n5233;
      16'b0010000000000000: n5059 = n5233;
      16'b0001000000000000: n5059 = n5233;
      16'b0000100000000000: n5059 = n4944;
      16'b0000010000000000: n5059 = n5233;
      16'b0000001000000000: n5059 = n5233;
      16'b0000000100000000: n5059 = n5233;
      16'b0000000010000000: n5059 = n5233;
      16'b0000000001000000: n5059 = n5233;
      16'b0000000000100000: n5059 = n5233;
      16'b0000000000010000: n5059 = n5233;
      16'b0000000000001000: n5059 = n5233;
      16'b0000000000000100: n5059 = n5233;
      16'b0000000000000010: n5059 = n5233;
      16'b0000000000000001: n5059 = n5233;
      default: n5059 = n5233;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5060 = n5234;
      16'b0100000000000000: n5060 = n5234;
      16'b0010000000000000: n5060 = n5234;
      16'b0001000000000000: n5060 = n5234;
      16'b0000100000000000: n5060 = n4945;
      16'b0000010000000000: n5060 = n5234;
      16'b0000001000000000: n5060 = n5234;
      16'b0000000100000000: n5060 = n5234;
      16'b0000000010000000: n5060 = n5234;
      16'b0000000001000000: n5060 = n5234;
      16'b0000000000100000: n5060 = n5234;
      16'b0000000000010000: n5060 = n5234;
      16'b0000000000001000: n5060 = n5234;
      16'b0000000000000100: n5060 = n5234;
      16'b0000000000000010: n5060 = n5234;
      16'b0000000000000001: n5060 = n5234;
      default: n5060 = n5234;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5061 = n5235;
      16'b0100000000000000: n5061 = n5235;
      16'b0010000000000000: n5061 = n5235;
      16'b0001000000000000: n5061 = n5235;
      16'b0000100000000000: n5061 = n4946;
      16'b0000010000000000: n5061 = n5235;
      16'b0000001000000000: n5061 = n5235;
      16'b0000000100000000: n5061 = n5235;
      16'b0000000010000000: n5061 = n5235;
      16'b0000000001000000: n5061 = n5235;
      16'b0000000000100000: n5061 = n5235;
      16'b0000000000010000: n5061 = n5235;
      16'b0000000000001000: n5061 = n5235;
      16'b0000000000000100: n5061 = n5235;
      16'b0000000000000010: n5061 = n5235;
      16'b0000000000000001: n5061 = n5235;
      default: n5061 = n5235;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5068 = n5036;
      16'b0100000000000000: n5068 = n5028;
      16'b0010000000000000: n5068 = 4'b1110;
      16'b0001000000000000: n5068 = n4984;
      16'b0000100000000000: n5068 = n4947;
      16'b0000010000000000: n5068 = n4733;
      16'b0000001000000000: n5068 = 4'b1010;
      16'b0000000100000000: n5068 = n4685;
      16'b0000000010000000: n5068 = n4643;
      16'b0000000001000000: n5068 = n4613;
      16'b0000000000100000: n5068 = 4'b0110;
      16'b0000000000010000: n5068 = n4546;
      16'b0000000000001000: n5068 = n4491;
      16'b0000000000000100: n5068 = 4'b0011;
      16'b0000000000000010: n5068 = n4484;
      16'b0000000000000001: n5068 = 4'b0001;
      default: n5068 = 4'b0000;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5070 = delay_cnt;
      16'b0100000000000000: n5070 = delay_cnt;
      16'b0010000000000000: n5070 = delay_cnt;
      16'b0001000000000000: n5070 = delay_cnt;
      16'b0000100000000000: n5070 = delay_cnt;
      16'b0000010000000000: n5070 = delay_cnt;
      16'b0000001000000000: n5070 = delay_cnt;
      16'b0000000100000000: n5070 = delay_cnt;
      16'b0000000010000000: n5070 = delay_cnt;
      16'b0000000001000000: n5070 = delay_cnt;
      16'b0000000000100000: n5070 = delay_cnt;
      16'b0000000000010000: n5070 = delay_cnt;
      16'b0000000000001000: n5070 = delay_cnt;
      16'b0000000000000100: n5070 = delay_cnt;
      16'b0000000000000010: n5070 = n4485;
      16'b0000000000000001: n5070 = 23'b00000000000000000000000;
      default: n5070 = delay_cnt;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5072 = adc_idx;
      16'b0100000000000000: n5072 = adc_idx;
      16'b0010000000000000: n5072 = adc_idx;
      16'b0001000000000000: n5072 = adc_idx;
      16'b0000100000000000: n5072 = adc_idx;
      16'b0000010000000000: n5072 = adc_idx;
      16'b0000001000000000: n5072 = adc_idx;
      16'b0000000100000000: n5072 = n4686;
      16'b0000000010000000: n5072 = n4638;
      16'b0000000001000000: n5072 = adc_idx;
      16'b0000000000100000: n5072 = adc_idx;
      16'b0000000000010000: n5072 = adc_idx;
      16'b0000000000001000: n5072 = adc_idx;
      16'b0000000000000100: n5072 = adc_idx;
      16'b0000000000000010: n5072 = adc_idx;
      16'b0000000000000001: n5072 = 2'b00;
      default: n5072 = adc_idx;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5074 = reg_idx;
      16'b0100000000000000: n5074 = reg_idx;
      16'b0010000000000000: n5074 = reg_idx;
      16'b0001000000000000: n5074 = reg_idx;
      16'b0000100000000000: n5074 = reg_idx;
      16'b0000010000000000: n5074 = reg_idx;
      16'b0000001000000000: n5074 = reg_idx;
      16'b0000000100000000: n5074 = n4687;
      16'b0000000010000000: n5074 = n4645;
      16'b0000000001000000: n5074 = reg_idx;
      16'b0000000000100000: n5074 = reg_idx;
      16'b0000000000010000: n5074 = reg_idx;
      16'b0000000000001000: n5074 = reg_idx;
      16'b0000000000000100: n5074 = reg_idx;
      16'b0000000000000010: n5074 = reg_idx;
      16'b0000000000000001: n5074 = 4'b0000;
      default: n5074 = reg_idx;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5075 = vfy_idx;
      16'b0100000000000000: n5075 = vfy_idx;
      16'b0010000000000000: n5075 = vfy_idx;
      16'b0001000000000000: n5075 = n4985;
      16'b0000100000000000: n5075 = n4948;
      16'b0000010000000000: n5075 = vfy_idx;
      16'b0000001000000000: n5075 = vfy_idx;
      16'b0000000100000000: n5075 = n4688;
      16'b0000000010000000: n5075 = vfy_idx;
      16'b0000000001000000: n5075 = vfy_idx;
      16'b0000000000100000: n5075 = vfy_idx;
      16'b0000000000010000: n5075 = vfy_idx;
      16'b0000000000001000: n5075 = vfy_idx;
      16'b0000000000000100: n5075 = vfy_idx;
      16'b0000000000000010: n5075 = vfy_idx;
      16'b0000000000000001: n5075 = vfy_idx;
      default: n5075 = vfy_idx;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5076 = vfy_mask;
      16'b0100000000000000: n5076 = vfy_mask;
      16'b0010000000000000: n5076 = vfy_mask;
      16'b0001000000000000: n5076 = vfy_mask;
      16'b0000100000000000: n5076 = n4949;
      16'b0000010000000000: n5076 = vfy_mask;
      16'b0000001000000000: n5076 = vfy_mask;
      16'b0000000100000000: n5076 = vfy_mask;
      16'b0000000010000000: n5076 = vfy_mask;
      16'b0000000001000000: n5076 = vfy_mask;
      16'b0000000000100000: n5076 = vfy_mask;
      16'b0000000000010000: n5076 = vfy_mask;
      16'b0000000000001000: n5076 = vfy_mask;
      16'b0000000000000100: n5076 = vfy_mask;
      16'b0000000000000010: n5076 = vfy_mask;
      16'b0000000000000001: n5076 = vfy_mask;
      default: n5076 = vfy_mask;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5077 = cfg_ok_i;
      16'b0100000000000000: n5077 = cfg_ok_i;
      16'b0010000000000000: n5077 = cfg_ok_i;
      16'b0001000000000000: n5077 = cfg_ok_i;
      16'b0000100000000000: n5077 = n4950;
      16'b0000010000000000: n5077 = cfg_ok_i;
      16'b0000001000000000: n5077 = cfg_ok_i;
      16'b0000000100000000: n5077 = cfg_ok_i;
      16'b0000000010000000: n5077 = cfg_ok_i;
      16'b0000000001000000: n5077 = cfg_ok_i;
      16'b0000000000100000: n5077 = cfg_ok_i;
      16'b0000000000010000: n5077 = cfg_ok_i;
      16'b0000000000001000: n5077 = cfg_ok_i;
      16'b0000000000000100: n5077 = cfg_ok_i;
      16'b0000000000000010: n5077 = cfg_ok_i;
      16'b0000000000000001: n5077 = cfg_ok_i;
      default: n5077 = cfg_ok_i;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5079 = boot_done_i;
      16'b0100000000000000: n5079 = boot_done_i;
      16'b0010000000000000: n5079 = boot_done_i;
      16'b0001000000000000: n5079 = boot_done_i;
      16'b0000100000000000: n5079 = n4951;
      16'b0000010000000000: n5079 = boot_done_i;
      16'b0000001000000000: n5079 = boot_done_i;
      16'b0000000100000000: n5079 = boot_done_i;
      16'b0000000010000000: n5079 = boot_done_i;
      16'b0000000001000000: n5079 = boot_done_i;
      16'b0000000000100000: n5079 = boot_done_i;
      16'b0000000000010000: n5079 = boot_done_i;
      16'b0000000000001000: n5079 = boot_done_i;
      16'b0000000000000100: n5079 = boot_done_i;
      16'b0000000000000010: n5079 = boot_done_i;
      16'b0000000000000001: n5079 = 1'b0;
      default: n5079 = boot_done_i;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5080 = scan_addr;
      16'b0100000000000000: n5080 = scan_addr;
      16'b0010000000000000: n5080 = scan_addr;
      16'b0001000000000000: n5080 = scan_addr;
      16'b0000100000000000: n5080 = scan_addr;
      16'b0000010000000000: n5080 = scan_addr;
      16'b0000001000000000: n5080 = scan_addr;
      16'b0000000100000000: n5080 = scan_addr;
      16'b0000000010000000: n5080 = scan_addr;
      16'b0000000001000000: n5080 = scan_addr;
      16'b0000000000100000: n5080 = scan_addr;
      16'b0000000000010000: n5080 = n4547;
      16'b0000000000001000: n5080 = scan_addr;
      16'b0000000000000100: n5080 = scan_addr;
      16'b0000000000000010: n5080 = scan_addr;
      16'b0000000000000001: n5080 = scan_addr;
      default: n5080 = scan_addr;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5081 = found_cnt;
      16'b0100000000000000: n5081 = found_cnt;
      16'b0010000000000000: n5081 = found_cnt;
      16'b0001000000000000: n5081 = found_cnt;
      16'b0000100000000000: n5081 = found_cnt;
      16'b0000010000000000: n5081 = found_cnt;
      16'b0000001000000000: n5081 = found_cnt;
      16'b0000000100000000: n5081 = found_cnt;
      16'b0000000010000000: n5081 = found_cnt;
      16'b0000000001000000: n5081 = found_cnt;
      16'b0000000000100000: n5081 = found_cnt;
      16'b0000000000010000: n5081 = n4528;
      16'b0000000000001000: n5081 = found_cnt;
      16'b0000000000000100: n5081 = found_cnt;
      16'b0000000000000010: n5081 = found_cnt;
      16'b0000000000000001: n5081 = found_cnt;
      default: n5081 = found_cnt;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5083 = scanned;
      16'b0100000000000000: n5083 = scanned;
      16'b0010000000000000: n5083 = scanned;
      16'b0001000000000000: n5083 = scanned;
      16'b0000100000000000: n5083 = scanned;
      16'b0000010000000000: n5083 = scanned;
      16'b0000001000000000: n5083 = scanned;
      16'b0000000100000000: n5083 = scanned;
      16'b0000000010000000: n5083 = scanned;
      16'b0000000001000000: n5083 = scanned;
      16'b0000000000100000: n5083 = scanned;
      16'b0000000000010000: n5083 = n4544;
      16'b0000000000001000: n5083 = scanned;
      16'b0000000000000100: n5083 = scanned;
      16'b0000000000000010: n5083 = scanned;
      16'b0000000000000001: n5083 = scanned;
      default: n5083 = scanned;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5084 = try_cnt;
      16'b0100000000000000: n5084 = try_cnt;
      16'b0010000000000000: n5084 = try_cnt;
      16'b0001000000000000: n5084 = try_cnt;
      16'b0000100000000000: n5084 = n4952;
      16'b0000010000000000: n5084 = try_cnt;
      16'b0000001000000000: n5084 = try_cnt;
      16'b0000000100000000: n5084 = try_cnt;
      16'b0000000010000000: n5084 = try_cnt;
      16'b0000000001000000: n5084 = try_cnt;
      16'b0000000000100000: n5084 = try_cnt;
      16'b0000000000010000: n5084 = try_cnt;
      16'b0000000000001000: n5084 = try_cnt;
      16'b0000000000000100: n5084 = try_cnt;
      16'b0000000000000010: n5084 = try_cnt;
      16'b0000000000000001: n5084 = try_cnt;
      default: n5084 = try_cnt;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5085 = adr_mask;
      16'b0100000000000000: n5085 = adr_mask;
      16'b0010000000000000: n5085 = adr_mask;
      16'b0001000000000000: n5085 = adr_mask;
      16'b0000100000000000: n5085 = adr_mask;
      16'b0000010000000000: n5085 = adr_mask;
      16'b0000001000000000: n5085 = adr_mask;
      16'b0000000100000000: n5085 = adr_mask;
      16'b0000000010000000: n5085 = adr_mask;
      16'b0000000001000000: n5085 = adr_mask;
      16'b0000000000100000: n5085 = adr_mask;
      16'b0000000000010000: n5085 = n4531;
      16'b0000000000001000: n5085 = adr_mask;
      16'b0000000000000100: n5085 = adr_mask;
      16'b0000000000000010: n5085 = adr_mask;
      16'b0000000000000001: n5085 = adr_mask;
      default: n5085 = adr_mask;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5086 = scan_bad;
      16'b0100000000000000: n5086 = scan_bad;
      16'b0010000000000000: n5086 = scan_bad;
      16'b0001000000000000: n5086 = scan_bad;
      16'b0000100000000000: n5086 = scan_bad;
      16'b0000010000000000: n5086 = scan_bad;
      16'b0000001000000000: n5086 = scan_bad;
      16'b0000000100000000: n5086 = scan_bad;
      16'b0000000010000000: n5086 = scan_bad;
      16'b0000000001000000: n5086 = scan_bad;
      16'b0000000000100000: n5086 = scan_bad;
      16'b0000000000010000: n5086 = n4527;
      16'b0000000000001000: n5086 = scan_bad;
      16'b0000000000000100: n5086 = scan_bad;
      16'b0000000000000010: n5086 = scan_bad;
      16'b0000000000000001: n5086 = scan_bad;
      default: n5086 = scan_bad;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5087 = srst_pass;
      16'b0100000000000000: n5087 = srst_pass;
      16'b0010000000000000: n5087 = srst_pass;
      16'b0001000000000000: n5087 = srst_pass;
      16'b0000100000000000: n5087 = srst_pass;
      16'b0000010000000000: n5087 = srst_pass;
      16'b0000001000000000: n5087 = srst_pass;
      16'b0000000100000000: n5087 = n4689;
      16'b0000000010000000: n5087 = srst_pass;
      16'b0000000001000000: n5087 = srst_pass;
      16'b0000000000100000: n5087 = srst_pass;
      16'b0000000000010000: n5087 = srst_pass;
      16'b0000000000001000: n5087 = srst_pass;
      16'b0000000000000100: n5087 = srst_pass;
      16'b0000000000000010: n5087 = srst_pass;
      16'b0000000000000001: n5087 = srst_pass;
      default: n5087 = srst_pass;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5088 = settle_cnt;
      16'b0100000000000000: n5088 = settle_cnt;
      16'b0010000000000000: n5088 = settle_cnt;
      16'b0001000000000000: n5088 = settle_cnt;
      16'b0000100000000000: n5088 = settle_cnt;
      16'b0000010000000000: n5088 = settle_cnt;
      16'b0000001000000000: n5088 = settle_cnt;
      16'b0000000100000000: n5088 = n4690;
      16'b0000000010000000: n5088 = n4633;
      16'b0000000001000000: n5088 = settle_cnt;
      16'b0000000000100000: n5088 = settle_cnt;
      16'b0000000000010000: n5088 = settle_cnt;
      16'b0000000000001000: n5088 = settle_cnt;
      16'b0000000000000100: n5088 = settle_cnt;
      16'b0000000000000010: n5088 = settle_cnt;
      16'b0000000000000001: n5088 = settle_cnt;
      default: n5088 = settle_cnt;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5089 = pwup_pass;
      16'b0100000000000000: n5089 = pwup_pass;
      16'b0010000000000000: n5089 = pwup_pass;
      16'b0001000000000000: n5089 = pwup_pass;
      16'b0000100000000000: n5089 = pwup_pass;
      16'b0000010000000000: n5089 = pwup_pass;
      16'b0000001000000000: n5089 = pwup_pass;
      16'b0000000100000000: n5089 = n4691;
      16'b0000000010000000: n5089 = pwup_pass;
      16'b0000000001000000: n5089 = pwup_pass;
      16'b0000000000100000: n5089 = pwup_pass;
      16'b0000000000010000: n5089 = pwup_pass;
      16'b0000000000001000: n5089 = pwup_pass;
      16'b0000000000000100: n5089 = pwup_pass;
      16'b0000000000000010: n5089 = pwup_pass;
      16'b0000000000000001: n5089 = pwup_pass;
      default: n5089 = pwup_pass;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5090 = poll_cnt;
      16'b0100000000000000: n5090 = poll_cnt;
      16'b0010000000000000: n5090 = poll_cnt;
      16'b0001000000000000: n5090 = n4986;
      16'b0000100000000000: n5090 = poll_cnt;
      16'b0000010000000000: n5090 = poll_cnt;
      16'b0000001000000000: n5090 = poll_cnt;
      16'b0000000100000000: n5090 = poll_cnt;
      16'b0000000010000000: n5090 = poll_cnt;
      16'b0000000001000000: n5090 = poll_cnt;
      16'b0000000000100000: n5090 = poll_cnt;
      16'b0000000000010000: n5090 = poll_cnt;
      16'b0000000000001000: n5090 = poll_cnt;
      16'b0000000000000100: n5090 = poll_cnt;
      16'b0000000000000010: n5090 = poll_cnt;
      16'b0000000000000001: n5090 = poll_cnt;
      default: n5090 = poll_cnt;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5091 = poll_idx;
      16'b0100000000000000: n5091 = poll_idx;
      16'b0010000000000000: n5091 = poll_idx;
      16'b0001000000000000: n5091 = poll_idx;
      16'b0000100000000000: n5091 = n4932;
      16'b0000010000000000: n5091 = poll_idx;
      16'b0000001000000000: n5091 = poll_idx;
      16'b0000000100000000: n5091 = poll_idx;
      16'b0000000010000000: n5091 = poll_idx;
      16'b0000000001000000: n5091 = poll_idx;
      16'b0000000000100000: n5091 = poll_idx;
      16'b0000000000010000: n5091 = poll_idx;
      16'b0000000000001000: n5091 = poll_idx;
      16'b0000000000000100: n5091 = poll_idx;
      16'b0000000000000010: n5091 = poll_idx;
      16'b0000000000000001: n5091 = poll_idx;
      default: n5091 = poll_idx;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5092 = polling;
      16'b0100000000000000: n5092 = polling;
      16'b0010000000000000: n5092 = polling;
      16'b0001000000000000: n5092 = n4987;
      16'b0000100000000000: n5092 = n4934;
      16'b0000010000000000: n5092 = polling;
      16'b0000001000000000: n5092 = polling;
      16'b0000000100000000: n5092 = polling;
      16'b0000000010000000: n5092 = polling;
      16'b0000000001000000: n5092 = polling;
      16'b0000000000100000: n5092 = polling;
      16'b0000000000010000: n5092 = polling;
      16'b0000000000001000: n5092 = polling;
      16'b0000000000000100: n5092 = polling;
      16'b0000000000000010: n5092 = polling;
      16'b0000000000000001: n5092 = polling;
      default: n5092 = polling;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5093 = pll_mask;
      16'b0100000000000000: n5093 = pll_mask;
      16'b0010000000000000: n5093 = pll_mask;
      16'b0001000000000000: n5093 = pll_mask;
      16'b0000100000000000: n5093 = n4935;
      16'b0000010000000000: n5093 = pll_mask;
      16'b0000001000000000: n5093 = pll_mask;
      16'b0000000100000000: n5093 = pll_mask;
      16'b0000000010000000: n5093 = pll_mask;
      16'b0000000001000000: n5093 = pll_mask;
      16'b0000000000100000: n5093 = pll_mask;
      16'b0000000000010000: n5093 = pll_mask;
      16'b0000000000001000: n5093 = pll_mask;
      16'b0000000000000100: n5093 = pll_mask;
      16'b0000000000000010: n5093 = pll_mask;
      16'b0000000000000001: n5093 = pll_mask;
      default: n5093 = pll_mask;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5094 = poll_reg;
      16'b0100000000000000: n5094 = poll_reg;
      16'b0010000000000000: n5094 = poll_reg;
      16'b0001000000000000: n5094 = poll_reg;
      16'b0000100000000000: n5094 = n4822;
      16'b0000010000000000: n5094 = poll_reg;
      16'b0000001000000000: n5094 = poll_reg;
      16'b0000000100000000: n5094 = poll_reg;
      16'b0000000010000000: n5094 = poll_reg;
      16'b0000000001000000: n5094 = poll_reg;
      16'b0000000000100000: n5094 = poll_reg;
      16'b0000000000010000: n5094 = poll_reg;
      16'b0000000000001000: n5094 = poll_reg;
      16'b0000000000000100: n5094 = poll_reg;
      16'b0000000000000010: n5094 = poll_reg;
      16'b0000000000000001: n5094 = poll_reg;
      default: n5094 = poll_reg;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5095 = clip_ever;
      16'b0100000000000000: n5095 = clip_ever;
      16'b0010000000000000: n5095 = clip_ever;
      16'b0001000000000000: n5095 = clip_ever;
      16'b0000100000000000: n5095 = n4809;
      16'b0000010000000000: n5095 = clip_ever;
      16'b0000001000000000: n5095 = clip_ever;
      16'b0000000100000000: n5095 = clip_ever;
      16'b0000000010000000: n5095 = clip_ever;
      16'b0000000001000000: n5095 = clip_ever;
      16'b0000000000100000: n5095 = clip_ever;
      16'b0000000000010000: n5095 = clip_ever;
      16'b0000000000001000: n5095 = clip_ever;
      16'b0000000000000100: n5095 = clip_ever;
      16'b0000000000000010: n5095 = clip_ever;
      16'b0000000000000001: n5095 = clip_ever;
      default: n5095 = clip_ever;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5096 = cfg_bad;
      16'b0100000000000000: n5096 = cfg_bad;
      16'b0010000000000000: n5096 = cfg_bad;
      16'b0001000000000000: n5096 = cfg_bad;
      16'b0000100000000000: n5096 = n4810;
      16'b0000010000000000: n5096 = cfg_bad;
      16'b0000001000000000: n5096 = cfg_bad;
      16'b0000000100000000: n5096 = cfg_bad;
      16'b0000000010000000: n5096 = cfg_bad;
      16'b0000000001000000: n5096 = cfg_bad;
      16'b0000000000100000: n5096 = cfg_bad;
      16'b0000000000010000: n5096 = cfg_bad;
      16'b0000000000001000: n5096 = cfg_bad;
      16'b0000000000000100: n5096 = cfg_bad;
      16'b0000000000000010: n5096 = cfg_bad;
      16'b0000000000000001: n5096 = cfg_bad;
      default: n5096 = cfg_bad;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5097 = pll_lost;
      16'b0100000000000000: n5097 = pll_lost;
      16'b0010000000000000: n5097 = pll_lost;
      16'b0001000000000000: n5097 = pll_lost;
      16'b0000100000000000: n5097 = n4811;
      16'b0000010000000000: n5097 = pll_lost;
      16'b0000001000000000: n5097 = pll_lost;
      16'b0000000100000000: n5097 = pll_lost;
      16'b0000000010000000: n5097 = pll_lost;
      16'b0000000001000000: n5097 = pll_lost;
      16'b0000000000100000: n5097 = pll_lost;
      16'b0000000000010000: n5097 = pll_lost;
      16'b0000000000001000: n5097 = pll_lost;
      16'b0000000000000100: n5097 = pll_lost;
      16'b0000000000000010: n5097 = pll_lost;
      16'b0000000000000001: n5097 = pll_lost;
      default: n5097 = pll_lost;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:533:13 */
  always @*
    case (n5039)
      16'b1000000000000000: n5099 = ot_ever;
      16'b0100000000000000: n5099 = ot_ever;
      16'b0010000000000000: n5099 = ot_ever;
      16'b0001000000000000: n5099 = ot_ever;
      16'b0000100000000000: n5099 = n4813;
      16'b0000010000000000: n5099 = ot_ever;
      16'b0000001000000000: n5099 = ot_ever;
      16'b0000000100000000: n5099 = ot_ever;
      16'b0000000010000000: n5099 = ot_ever;
      16'b0000000001000000: n5099 = ot_ever;
      16'b0000000000100000: n5099 = ot_ever;
      16'b0000000000010000: n5099 = ot_ever;
      16'b0000000000001000: n5099 = ot_ever;
      16'b0000000000000100: n5099 = ot_ever;
      16'b0000000000000010: n5099 = ot_ever;
      16'b0000000000000001: n5099 = ot_ever;
      default: n5099 = ot_ever;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5225 <= 1'b0;
    else
      n5225 <= n5041;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5226 <= 1'b0;
    else
      n5226 <= n5048;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5227 <= 7'b0000000;
    else
      n5227 <= n5050;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5228 <= 8'b00000000;
    else
      n5228 <= n5051;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5229 <= 8'b00000000;
    else
      n5229 <= n5052;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5230 <= 1'b0;
    else
      n5230 <= n5055;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5231 <= 1'b0;
    else
      n5231 <= n5057;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5232 <= 1'b0;
    else
      n5232 <= n5058;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5233 <= 1'b0;
    else
      n5233 <= n5059;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5234 <= 8'b00000000;
    else
      n5234 <= n5060;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5235 <= 8'b00000000;
    else
      n5235 <= n5061;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5236 <= 4'b0000;
    else
      n5236 <= n5068;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5237 <= 23'b00000000000000000000000;
    else
      n5237 <= n5070;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5238 <= 2'b00;
    else
      n5238 <= n5072;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5239 <= 4'b0000;
    else
      n5239 <= n5074;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5240 <= 3'b000;
    else
      n5240 <= n5075;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:104:12 */
  assign n5241 = ~n4469;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  assign n5242 = n5241 ? n5076 : vfy_mask;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk)
    n5243 <= n5242;
  initial
    n5243 = 6'b000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5244 <= 1'b0;
    else
      n5244 <= n5077;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5245 <= 1'b0;
    else
      n5245 <= n5079;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5246 <= 7'b0000000;
    else
      n5246 <= n5080;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5247 <= 8'b00000000;
    else
      n5247 <= n5081;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5248 <= 1'b0;
    else
      n5248 <= n5083;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5249 <= 4'b0000;
    else
      n5249 <= n5084;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5250 <= 4'b0000;
    else
      n5250 <= n5085;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5251 <= 1'b0;
    else
      n5251 <= n5086;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5252 <= 1'b1;
    else
      n5252 <= n5087;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5253 <= 21'b000000000000000000000;
    else
      n5253 <= n5088;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5254 <= 1'b0;
    else
      n5254 <= n5089;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5255 <= 25'b0000000000000000000000000;
    else
      n5255 <= n5090;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5256 <= 2'b00;
    else
      n5256 <= n5091;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5257 <= 1'b0;
    else
      n5257 <= n5092;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5258 <= 4'b0000;
    else
      n5258 <= n5093;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5259 <= 3'b000;
    else
      n5259 <= n5094;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5260 <= 4'b0000;
    else
      n5260 <= n5095;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5261 <= 4'b0000;
    else
      n5261 <= n5096;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5262 <= 4'b0000;
    else
      n5262 <= n5097;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:527:9 */
  always @(posedge clk or posedge n4469)
    if (n4469)
      n5263 <= 4'b0000;
    else
      n5263 <= n5099;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:611:51 */
  reg [15:0] n5264[11:0] ; // memory
  initial begin
    n5264[11] = 16'b0000000000000001;
    n5264[10] = 16'b0000110110100000;
    n5264[9] = 16'b0000110010100000;
    n5264[8] = 16'b0000101110100000;
    n5264[7] = 16'b0000101010100000;
    n5264[6] = 16'b0000010000111111;
    n5264[5] = 16'b0000100111111000;
    n5264[4] = 16'b0000100000110010;
    n5264[3] = 16'b0000011100010000;
    n5264[2] = 16'b0000011000001000;
    n5264[1] = 16'b0000010101011011;
    n5264[0] = 16'b0000000100000011;
    end
  assign n5266 = n5264[reg_idx];
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:611:51 */
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:671:68 */
  reg [7:0] n5267[3:0] ; // memory
  initial begin
    n5267[3] = 8'b01010100;
    n5267[2] = 8'b00010000;
    n5267[1] = 8'b01010100;
    n5267[0] = 8'b00010000;
    end
  assign n5269 = n5267[adc_idx];
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:671:68 */
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:673:68 */
  reg [7:0] n5270[3:0] ; // memory
  initial begin
    n5270[3] = 8'b01110110;
    n5270[2] = 8'b00110010;
    n5270[1] = 8'b01110110;
    n5270[0] = 8'b00110010;
    end
  assign n5272 = n5270[adc_idx];
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:673:68 */
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:771:72 */
  assign n5273 = n4721[95:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:771:51 */
  assign n5275 = {40'bX, n5273};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:771:51 */
  assign n5276 = n5275[n4719 * 16 +: 16]; //(Bmux)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:771:72 */
  assign n5277 = n5276[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:773:70 */
  assign n5278 = n4727[95:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:773:50 */
  assign n5280 = {40'bX, n5278};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:773:50 */
  assign n5281 = n5280[n4725 * 16 +: 16]; //(Bmux)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:773:70 */
  assign n5282 = n5281[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n5283 = poll_idx[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n5284 = ~n5283;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n5285 = poll_idx[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n5286 = ~n5285;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n5287 = n5284 & n5286;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n5288 = n5284 & n5285;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n5289 = n5283 & n5286;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n5290 = n5283 & n5285;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n5291 = pll_mask[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n5292 = n5287 ? n4749 : n5291;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n5293 = pll_mask[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n5294 = n5288 ? n4749 : n5293;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n5295 = pll_mask[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n5296 = n5289 ? n4749 : n5295;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n5297 = pll_mask[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n5298 = n5290 ? n4749 : n5297;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:803:41 */
  assign n5299 = {n5298, n5296, n5294, n5292};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n5300 = poll_idx[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n5301 = ~n5300;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n5302 = poll_idx[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n5303 = ~n5302;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n5304 = n5301 & n5303;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n5305 = n5301 & n5302;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n5306 = n5300 & n5303;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n5307 = n5300 & n5302;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n5308 = pll_lost[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n5309 = n5304 ? 1'b1 : n5308;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n5310 = pll_lost[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n5311 = n5305 ? 1'b1 : n5310;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n5312 = pll_lost[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n5313 = n5306 ? 1'b1 : n5312;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n5314 = pll_lost[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n5315 = n5307 ? 1'b1 : n5314;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:805:45 */
  assign n5316 = {n5315, n5313, n5311, n5309};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n5317 = poll_idx[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n5318 = ~n5317;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n5319 = poll_idx[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n5320 = ~n5319;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n5321 = n5318 & n5320;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n5322 = n5318 & n5319;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n5323 = n5317 & n5320;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n5324 = n5317 & n5319;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n5325 = ot_ever[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n5326 = n5321 ? 1'b1 : n5325;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n5327 = ot_ever[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n5328 = n5322 ? 1'b1 : n5327;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n5329 = ot_ever[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n5330 = n5323 ? 1'b1 : n5329;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n5331 = ot_ever[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n5332 = n5324 ? 1'b1 : n5331;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:810:45 */
  assign n5333 = {n5332, n5330, n5328, n5326};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n5334 = poll_idx[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n5335 = ~n5334;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n5336 = poll_idx[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n5337 = ~n5336;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n5338 = n5335 & n5337;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n5339 = n5335 & n5336;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n5340 = n5334 & n5337;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n5341 = n5334 & n5336;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n5342 = clip_ever[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n5343 = n5338 ? 1'b1 : n5342;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n5344 = clip_ever[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n5345 = n5339 ? 1'b1 : n5344;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n5346 = clip_ever[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n5347 = n5340 ? 1'b1 : n5346;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n5348 = clip_ever[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n5349 = n5341 ? 1'b1 : n5348;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:814:45 */
  assign n5350 = {n5349, n5347, n5345, n5343};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:818:57 */
  assign n5352 = {32'bX, 96'b000000010000000000001001000000000001100100000000000000000000000100000101010110110000011000001000};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:818:57 */
  assign n5353 = n5352[n4785 * 16 +: 16]; //(Bmux)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:818:78 */
  assign n5354 = n5353[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n5355 = poll_idx[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n5356 = ~n5355;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n5357 = poll_idx[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n5358 = ~n5357;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n5359 = n5356 & n5358;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n5360 = n5356 & n5357;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n5361 = n5355 & n5358;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n5362 = n5355 & n5357;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n5363 = cfg_bad[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n5364 = n5359 ? 1'b1 : n5363;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n5365 = cfg_bad[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n5366 = n5360 ? 1'b1 : n5365;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n5367 = cfg_bad[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n5368 = n5361 ? 1'b1 : n5367;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n5369 = cfg_bad[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n5370 = n5362 ? 1'b1 : n5369;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:819:45 */
  assign n5371 = {n5370, n5368, n5366, n5364};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n5372 = poll_idx[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n5373 = ~n5372;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n5374 = poll_idx[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n5375 = ~n5374;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n5376 = n5373 & n5375;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n5377 = n5373 & n5374;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n5378 = n5372 & n5375;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n5379 = n5372 & n5374;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n5380 = pll_mask[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n5381 = n5376 ? 1'b0 : n5380;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n5382 = pll_mask[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n5383 = n5377 ? 1'b0 : n5382;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n5384 = pll_mask[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n5385 = n5378 ? 1'b0 : n5384;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n5386 = pll_mask[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n5387 = n5379 ? 1'b0 : n5386;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:823:33 */
  assign n5388 = {n5387, n5385, n5383, n5381};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:851:62 */
  assign n5390 = {32'bX, 96'b000000000000000100000001000000110000010000111111000001010101101100000110000010000000100111111000};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:851:62 */
  assign n5391 = n5390[n4846 * 16 +: 16]; //(Bmux)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:851:82 */
  assign n5392 = n5391[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n5393 = vfy_idx[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n5394 = ~n5393;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n5395 = vfy_idx[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n5396 = ~n5395;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n5397 = n5394 & n5396;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n5398 = n5394 & n5395;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n5399 = n5393 & n5396;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n5400 = vfy_idx[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n5401 = ~n5400;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n5402 = n5397 & n5401;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n5403 = n5397 & n5400;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n5404 = n5398 & n5401;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n5405 = n5398 & n5400;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n5406 = n5399 & n5401;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n5407 = n5399 & n5400;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n5408 = vfy_mask[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n5409 = n5402 ? 1'b1 : n5408;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n5410 = vfy_mask[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n5411 = n5403 ? 1'b1 : n5410;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n5412 = vfy_mask[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n5413 = n5404 ? 1'b1 : n5412;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n5414 = vfy_mask[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n5415 = n5405 ? 1'b1 : n5414;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n5416 = vfy_mask[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n5417 = n5406 ? 1'b1 : n5416;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n5418 = vfy_mask[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n5419 = n5407 ? 1'b1 : n5418;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/adau_sequencer.vhd:852:37 */
  assign n5420 = {n5419, n5417, n5415, n5413, n5411, n5409};
endmodule
