// DO NOT EDIT. Regenerate with synth/convert_vhdl.sh; see notes/conversion.md.
// Generated from legacy/rtl/adau_sequencer.vhd with patches/0009 applied,
// by `ghdl --synth --std=08 --latches --out=verilog top_system`, which converts
// the whole hierarchy in one pass so the top's generic values are applied.
// Source: UATR_TDM commit c1fc108c68fad7cef11b884a3e889c5dd4281cc6, vendored in legacy/rtl.
// GHDL 6.0.0 (mcode). Module names are the VHDL entity names; GHDL's
// architecture/generic suffixes are stripped.

module adau1978_sequencer_bus2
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
  wire [7:0] n4601;
  wire [7:0] n4602;
  wire [7:0] n4603;
  wire [1:0] n4605;
  wire [7:0] n4606;
  localparam [7:0] n4608 = 8'b00010001;
  wire n4613;
  wire n4616;
  wire [31:0] n4617;
  wire n4619;
  wire [31:0] n4620;
  wire [31:0] n4622;
  wire [22:0] n4623;
  wire n4624;
  wire [3:0] n4627;
  wire [3:0] n4628;
  wire [22:0] n4629;
  wire n4631;
  wire n4633;
  wire [3:0] n4635;
  wire n4637;
  wire n4638;
  wire n4639;
  wire [7:0] n4641;
  wire n4644;
  wire n4647;
  wire n4650;
  wire n4653;
  wire [3:0] n4654;
  wire n4655;
  reg n4656;
  wire n4657;
  reg n4658;
  wire n4659;
  reg n4660;
  wire n4661;
  reg n4662;
  wire n4669;
  wire n4671;
  wire [7:0] n4672;
  wire [3:0] n4674;
  wire [3:0] n4675;
  wire n4676;
  wire n4678;
  wire [6:0] n4680;
  wire n4682;
  wire [3:0] n4685;
  wire [6:0] n4686;
  wire n4688;
  wire n4689;
  wire [3:0] n4690;
  wire [6:0] n4691;
  wire n4692;
  wire n4694;
  wire n4695;
  wire n4696;
  wire n4698;
  wire [15:0] n4706;
  wire [15:0] n4708;
  wire [7:0] n4710;
  wire n4712;
  wire [15:0] n4719;
  wire [7:0] n4720;
  wire n4722;
  wire [15:0] n4729;
  wire [15:0] n4730;
  wire [15:0] n4731;
  wire n4739;
  wire n4742;
  wire n4745;
  wire n4748;
  wire [3:0] n4750;
  reg [6:0] n4751;
  wire [7:0] n4752;
  wire [7:0] n4753;
  wire n4755;
  wire [3:0] n4757;
  wire n4759;
  wire n4760;
  wire n4762;
  wire n4763;
  wire n4765;
  wire n4766;
  wire n4768;
  wire [1:0] n4770;
  wire [3:0] n4773;
  wire [1:0] n4775;
  wire [20:0] n4777;
  wire [3:0] n4779;
  wire [3:0] n4781;
  wire [1:0] n4782;
  wire [3:0] n4784;
  wire n4785;
  wire n4786;
  wire [3:0] n4787;
  wire n4788;
  wire [3:0] n4789;
  wire n4790;
  wire n4792;
  wire [31:0] n4793;
  wire n4795;
  wire n4796;
  wire n4797;
  wire [31:0] n4798;
  wire n4800;
  wire n4801;
  wire n4802;
  wire [31:0] n4803;
  wire [31:0] n4805;
  wire [20:0] n4806;
  wire n4807;
  wire [3:0] n4810;
  wire [1:0] n4812;
  wire [3:0] n4814;
  wire [2:0] n4816;
  wire n4818;
  wire [3:0] n4820;
  wire [1:0] n4822;
  wire [3:0] n4824;
  wire [2:0] n4825;
  wire n4827;
  wire n4828;
  wire [3:0] n4829;
  wire [1:0] n4830;
  wire [3:0] n4831;
  wire [2:0] n4832;
  wire n4833;
  wire [20:0] n4834;
  wire n4835;
  wire n4837;
  wire n4845;
  wire n4848;
  wire n4851;
  wire n4854;
  wire [3:0] n4856;
  reg [6:0] n4857;
  wire [6:0] n4860;
  wire [2:0] n4863;
  localparam [95:0] n4865 = 96'b000000010000000000001001000000000001100100000000000000000000000100000101010110110000011000001000;
  wire [2:0] n4869;
  localparam [95:0] n4871 = 96'b000000000000000100000001000000110000010000111111000001010101101100000110000010000000100111111000;
  wire [7:0] n4873;
  wire n4875;
  wire [3:0] n4877;
  wire n4879;
  wire n4880;
  wire n4882;
  wire n4883;
  wire n4885;
  wire n4886;
  wire n4888;
  wire n4889;
  wire [30:0] n4890;
  wire n4893;
  wire n4895;
  wire n4896;
  wire n4897;
  wire [3:0] n4902;
  wire n4904;
  wire n4909;
  wire [3:0] n4914;
  wire n4916;
  wire [3:0] n4917;
  wire n4919;
  wire [3:0] n4924;
  wire n4926;
  wire [2:0] n4929;
  wire n4932;
  wire [3:0] n4937;
  wire [2:0] n4938;
  reg [3:0] n4939;
  reg [3:0] n4940;
  reg [3:0] n4941;
  reg [3:0] n4942;
  reg [3:0] n4944;
  wire n4946;
  wire [3:0] n4951;
  wire [3:0] n4952;
  wire [3:0] n4953;
  wire [3:0] n4954;
  wire [3:0] n4955;
  wire [3:0] n4957;
  wire n4959;
  wire n4961;
  wire [2:0] n4963;
  wire [2:0] n4965;
  wire [2:0] n4966;
  wire n4968;
  wire n4970;
  wire [1:0] n4972;
  wire [1:0] n4974;
  wire n4975;
  wire n4977;
  wire [7:0] n4979;
  wire n4981;
  wire n4983;
  wire n4984;
  wire n4986;
  wire [7:0] n4988;
  wire n4990;
  wire n4992;
  wire n4993;
  wire [2:0] n4996;
  wire n4999;
  wire [5:0] n5004;
  wire [4:0] n5005;
  wire [4:0] n5006;
  wire [4:0] n5007;
  wire n5008;
  wire n5009;
  wire [5:0] n5010;
  wire n5011;
  wire n5012;
  wire n5013;
  wire n5014;
  wire n5015;
  wire [3:0] n5016;
  wire [3:0] n5017;
  wire [3:0] n5018;
  wire [5:0] n5019;
  wire [5:0] n5020;
  wire n5022;
  wire [7:0] n5023;
  wire n5025;
  wire n5027;
  wire n5029;
  wire n5031;
  wire n5033;
  wire n5035;
  wire n5036;
  wire n5037;
  wire n5039;
  wire n5040;
  wire [7:0] n5041;
  wire n5042;
  wire [7:0] n5043;
  wire n5044;
  wire n5046;
  wire [31:0] n5047;
  wire n5049;
  wire n5050;
  wire [31:0] n5051;
  wire [31:0] n5053;
  wire [3:0] n5054;
  wire [3:0] n5057;
  wire n5059;
  wire [3:0] n5060;
  wire [2:0] n5062;
  wire n5064;
  wire [3:0] n5066;
  wire [2:0] n5067;
  wire n5068;
  wire [3:0] n5069;
  wire n5071;
  wire n5072;
  wire [7:0] n5073;
  wire [7:0] n5074;
  wire [3:0] n5076;
  wire [2:0] n5077;
  wire [5:0] n5078;
  wire n5079;
  wire n5080;
  wire [3:0] n5081;
  wire [1:0] n5082;
  wire n5084;
  wire [3:0] n5085;
  wire n5086;
  wire n5087;
  wire n5088;
  wire n5089;
  wire n5091;
  wire n5092;
  wire n5093;
  wire n5094;
  wire [7:0] n5095;
  wire [7:0] n5096;
  wire [3:0] n5097;
  wire [2:0] n5098;
  wire [5:0] n5099;
  wire n5100;
  wire n5101;
  wire [3:0] n5102;
  wire n5103;
  wire n5104;
  wire n5105;
  wire n5106;
  wire n5107;
  wire n5108;
  wire n5109;
  wire n5111;
  wire n5113;
  wire [31:0] n5114;
  wire n5116;
  wire [31:0] n5117;
  wire [31:0] n5119;
  wire [24:0] n5120;
  wire [3:0] n5122;
  wire [2:0] n5124;
  wire [24:0] n5126;
  wire n5128;
  wire n5129;
  wire n5130;
  wire [24:0] n5131;
  wire n5132;
  wire [3:0] n5134;
  wire [2:0] n5135;
  wire [24:0] n5136;
  wire n5137;
  wire n5139;
  wire n5147;
  wire n5150;
  wire n5153;
  wire n5156;
  wire [3:0] n5158;
  reg [6:0] n5159;
  wire n5161;
  wire n5163;
  wire n5165;
  wire n5167;
  wire [3:0] n5168;
  reg [7:0] n5174;
  wire n5176;
  wire [3:0] n5178;
  wire n5180;
  wire n5181;
  wire n5184;
  wire [3:0] n5186;
  wire n5188;
  wire [15:0] n5189;
  reg n5191;
  reg n5198;
  reg [6:0] n5200;
  reg [7:0] n5201;
  reg [7:0] n5202;
  reg n5205;
  reg n5207;
  reg n5208;
  reg n5209;
  reg [7:0] n5210;
  reg [7:0] n5211;
  reg [3:0] n5218;
  reg [22:0] n5220;
  reg [1:0] n5222;
  reg [3:0] n5224;
  reg [2:0] n5225;
  reg [5:0] n5226;
  reg n5227;
  reg n5229;
  reg [6:0] n5230;
  reg [7:0] n5231;
  reg n5233;
  reg [3:0] n5234;
  reg [3:0] n5235;
  reg n5236;
  reg n5237;
  reg [20:0] n5238;
  reg n5239;
  reg [24:0] n5240;
  reg [1:0] n5241;
  reg n5242;
  reg [3:0] n5243;
  reg [2:0] n5244;
  reg [3:0] n5245;
  reg [3:0] n5246;
  reg [3:0] n5247;
  reg [3:0] n5249;
  reg n5375;
  reg n5376;
  reg [6:0] n5377;
  reg [7:0] n5378;
  reg [7:0] n5379;
  reg n5380;
  reg n5381;
  reg n5382;
  reg n5383;
  reg [7:0] n5384;
  reg [7:0] n5385;
  reg [3:0] n5386;
  reg [22:0] n5387;
  reg [1:0] n5388;
  reg [3:0] n5389;
  reg [2:0] n5390;
  wire n5391;
  wire [5:0] n5392;
  reg [5:0] n5393;
  reg n5394;
  reg n5395;
  reg [6:0] n5396;
  reg [7:0] n5397;
  reg n5398;
  reg [3:0] n5399;
  reg [3:0] n5400;
  reg n5401;
  reg n5402;
  reg [20:0] n5403;
  reg n5404;
  reg [24:0] n5405;
  reg [1:0] n5406;
  reg n5407;
  reg [3:0] n5408;
  reg [2:0] n5409;
  reg [3:0] n5410;
  reg [3:0] n5411;
  reg [3:0] n5412;
  reg [3:0] n5413;
  wire [15:0] n5416; // mem_rd
  wire [7:0] n5419; // mem_rd
  wire [7:0] n5422; // mem_rd
  wire [87:0] n5423;
  wire [127:0] n5425;
  wire [15:0] n5426;
  wire [7:0] n5427;
  wire [87:0] n5428;
  wire [127:0] n5430;
  wire [15:0] n5431;
  wire [7:0] n5432;
  wire n5433;
  wire n5434;
  wire n5435;
  wire n5436;
  wire n5437;
  wire n5438;
  wire n5439;
  wire n5440;
  wire n5441;
  wire n5442;
  wire n5443;
  wire n5444;
  wire n5445;
  wire n5446;
  wire n5447;
  wire n5448;
  wire [3:0] n5449;
  wire n5450;
  wire n5451;
  wire n5452;
  wire n5453;
  wire n5454;
  wire n5455;
  wire n5456;
  wire n5457;
  wire n5458;
  wire n5459;
  wire n5460;
  wire n5461;
  wire n5462;
  wire n5463;
  wire n5464;
  wire n5465;
  wire [3:0] n5466;
  wire n5467;
  wire n5468;
  wire n5469;
  wire n5470;
  wire n5471;
  wire n5472;
  wire n5473;
  wire n5474;
  wire n5475;
  wire n5476;
  wire n5477;
  wire n5478;
  wire n5479;
  wire n5480;
  wire n5481;
  wire n5482;
  wire [3:0] n5483;
  wire n5484;
  wire n5485;
  wire n5486;
  wire n5487;
  wire n5488;
  wire n5489;
  wire n5490;
  wire n5491;
  wire n5492;
  wire n5493;
  wire n5494;
  wire n5495;
  wire n5496;
  wire n5497;
  wire n5498;
  wire n5499;
  wire [3:0] n5500;
  wire [127:0] n5502;
  wire [15:0] n5503;
  wire [7:0] n5504;
  wire n5505;
  wire n5506;
  wire n5507;
  wire n5508;
  wire n5509;
  wire n5510;
  wire n5511;
  wire n5512;
  wire n5513;
  wire n5514;
  wire n5515;
  wire n5516;
  wire n5517;
  wire n5518;
  wire n5519;
  wire n5520;
  wire [3:0] n5521;
  wire n5522;
  wire n5523;
  wire n5524;
  wire n5525;
  wire n5526;
  wire n5527;
  wire n5528;
  wire n5529;
  wire n5530;
  wire n5531;
  wire n5532;
  wire n5533;
  wire n5534;
  wire n5535;
  wire n5536;
  wire n5537;
  wire [3:0] n5538;
  wire [127:0] n5540;
  wire [15:0] n5541;
  wire [7:0] n5542;
  wire n5543;
  wire n5544;
  wire n5545;
  wire n5546;
  wire n5547;
  wire n5548;
  wire n5549;
  wire n5550;
  wire n5551;
  wire n5552;
  wire n5553;
  wire n5554;
  wire n5555;
  wire n5556;
  wire n5557;
  wire n5558;
  wire n5559;
  wire n5560;
  wire n5561;
  wire n5562;
  wire n5563;
  wire n5564;
  wire n5565;
  wire n5566;
  wire n5567;
  wire n5568;
  wire n5569;
  wire [5:0] n5570;
  assign boot_done = boot_done_i; //(module output)
  assign udp_ack = n5375; //(module output)
  assign i2c_ena = n5376; //(module output)
  assign i2c_addr = n5377; //(module output)
  assign i2c_reg_addr = n5378; //(module output)
  assign i2c_data_wr = n5379; //(module output)
  assign i2c_rd_mode = n5380; //(module output)
  assign i2c_probe = n5381; //(module output)
  assign i2c_fault = n5382; //(module output)
  assign adc_pll_lock = n5383; //(module output)
  assign adc_cfg_ok = cfg_ok_i; //(module output)
  assign dbg_rd_pll = n5384; //(module output)
  assign dbg_rd_sai = n5385; //(module output)
  assign dbg_scan_cnt = found_cnt; //(module output)
  assign dbg_scan_addr = n4608; //(module output)
  assign dbg_scan_mask = n4601; //(module output)
  assign dbg_ot = n4602; //(module output)
  assign dbg_health = n4603; //(module output)
  assign dbg_vfy_mask = n4606; //(module output)
  /*# adau_sequencer.vhd:90:12 */
  assign state = n5386; // (signal)
  /*# adau_sequencer.vhd:93:12 */
  assign delay_cnt = n5387; // (signal)
  /*# adau_sequencer.vhd:94:12 */
  assign adc_idx = n5388; // (signal)
  /*# adau_sequencer.vhd:95:12 */
  assign reg_idx = n5389; // (signal)
  /*# adau_sequencer.vhd:96:12 */
  assign vfy_idx = n5390; // (signal)
  /*# adau_sequencer.vhd:109:12 */
  always @*
    vfy_mask = n5393; // (isignal)
  initial
    vfy_mask = 6'b000000;
  /*# adau_sequencer.vhd:110:12 */
  assign cfg_ok_i = n5394; // (signal)
  /*# adau_sequencer.vhd:111:12 */
  assign boot_done_i = n5395; // (signal)
  /*# adau_sequencer.vhd:112:12 */
  assign scan_addr = n5396; // (signal)
  /*# adau_sequencer.vhd:113:12 */
  assign found_cnt = n5397; // (signal)
  /*# adau_sequencer.vhd:115:12 */
  assign scanned = n5398; // (signal)
  /*# adau_sequencer.vhd:120:12 */
  always @*
    try_cnt = n5399; // (isignal)
  initial
    try_cnt = 4'b0000;
  /*# adau_sequencer.vhd:121:12 */
  always @*
    adr_mask = n5400; // (isignal)
  initial
    adr_mask = 4'b0000;
  /*# adau_sequencer.vhd:125:12 */
  always @*
    scan_bad = n5401; // (isignal)
  initial
    scan_bad = 1'b0;
  /*# adau_sequencer.vhd:187:12 */
  always @*
    srst_pass = n5402; // (isignal)
  initial
    srst_pass = 1'b1;
  /*# adau_sequencer.vhd:204:12 */
  always @*
    settle_cnt = n5403; // (isignal)
  initial
    settle_cnt = 21'b000000000000000000000;
  /*# adau_sequencer.vhd:205:12 */
  always @*
    pwup_pass = n5404; // (isignal)
  initial
    pwup_pass = 1'b0;
  /*# adau_sequencer.vhd:208:12 */
  always @*
    poll_cnt = n5405; // (isignal)
  initial
    poll_cnt = 25'b0000000000000000000000000;
  /*# adau_sequencer.vhd:209:12 */
  always @*
    poll_idx = n5406; // (isignal)
  initial
    poll_idx = 2'b00;
  /*# adau_sequencer.vhd:210:12 */
  always @*
    polling = n5407; // (isignal)
  initial
    polling = 1'b0;
  /*# adau_sequencer.vhd:212:12 */
  always @*
    pll_mask = n5408; // (isignal)
  initial
    pll_mask = 4'b0000;
  /*# adau_sequencer.vhd:245:12 */
  always @*
    poll_reg = n5409; // (isignal)
  initial
    poll_reg = 3'b000;
  /*# adau_sequencer.vhd:246:12 */
  always @*
    clip_ever = n5410; // (isignal)
  initial
    clip_ever = 4'b0000;
  /*# adau_sequencer.vhd:247:12 */
  always @*
    cfg_bad = n5411; // (isignal)
  initial
    cfg_bad = 4'b0000;
  /*# adau_sequencer.vhd:253:12 */
  always @*
    pll_lost = n5412; // (isignal)
  initial
    pll_lost = 4'b0000;
  /*# adau_sequencer.vhd:256:12 */
  always @*
    ot_ever = n5413; // (isignal)
  initial
    ot_ever = 4'b0000;
  /*# adau_sequencer.vhd:471:31 */
  assign n4601 = {pll_mask, adr_mask};
  /*# adau_sequencer.vhd:474:30 */
  assign n4602 = {ot_ever, pll_lost};
  /*# adau_sequencer.vhd:475:30 */
  assign n4603 = {cfg_bad, clip_ever};
  /*# adau_sequencer.vhd:476:31 */
  assign n4605 = {scan_bad, 1'b0};
  /*# adau_sequencer.vhd:476:37 */
  assign n4606 = {n4605, vfy_mask};
  /*# adau_sequencer.vhd:487:18 */
  assign n4613 = ~rst_n;
  /*# adau_sequencer.vhd:543:17 */
  assign n4616 = state == 4'b0000;
  /*# adau_sequencer.vhd:552:34 */
  assign n4617 = {9'b0, delay_cnt};  // uext
  /*# adau_sequencer.vhd:552:34 */
  assign n4619 = $signed(n4617) < $signed(32'b00000000011100100111000011100000);
  /*# adau_sequencer.vhd:553:48 */
  assign n4620 = {9'b0, delay_cnt};  // uext
  /*# adau_sequencer.vhd:553:48 */
  assign n4622 = n4620 + 32'b00000000000000000000000000000001;
  /*# adau_sequencer.vhd:553:38 */
  assign n4623 = n4622[22:0];  // trunc
  /*# adau_sequencer.vhd:554:35 */
  assign n4624 = ~scanned;
  /*# adau_sequencer.vhd:554:21 */
  assign n4627 = n4624 ? 4'b0010 : 4'b0101;
  /*# adau_sequencer.vhd:552:21 */
  assign n4628 = n4619 ? state : n4627;
  /*# adau_sequencer.vhd:552:21 */
  assign n4629 = n4619 ? n4623 : delay_cnt;
  /*# adau_sequencer.vhd:550:17 */
  assign n4631 = state == 4'b0001;
  /*# adau_sequencer.vhd:566:17 */
  assign n4633 = state == 4'b0010;
  /*# adau_sequencer.vhd:574:21 */
  assign n4635 = i2c_busy ? 4'b0100 : state;
  /*# adau_sequencer.vhd:573:17 */
  assign n4637 = state == 4'b0011;
  /*# adau_sequencer.vhd:579:33 */
  assign n4638 = ~i2c_busy;
  /*# adau_sequencer.vhd:580:42 */
  assign n4639 = ~i2c_addr_nack;
  /*# adau_sequencer.vhd:581:52 */
  assign n4641 = found_cnt + 8'b00000001;
  /*# adau_sequencer.vhd:583:33 */
  assign n4644 = scan_addr == 7'b0010001;
  /*# adau_sequencer.vhd:584:33 */
  assign n4647 = scan_addr == 7'b0110001;
  /*# adau_sequencer.vhd:585:33 */
  assign n4650 = scan_addr == 7'b1010001;
  /*# adau_sequencer.vhd:586:33 */
  assign n4653 = scan_addr == 7'b1110001;
  /*# adau_sequencer.vhd:582:29 */
  assign n4654 = {n4653, n4650, n4647, n4644};
  /*# adau_sequencer.vhd:121:12 */
  assign n4655 = adr_mask[0]; // extract
  /*# adau_sequencer.vhd:582:29 */
  always @*
    case (n4654)
      4'b1000: n4656 = n4655;
      4'b0100: n4656 = n4655;
      4'b0010: n4656 = n4655;
      4'b0001: n4656 = 1'b1;
      default: n4656 = n4655;
    endcase
  /*# adau_sequencer.vhd:121:12 */
  assign n4657 = adr_mask[1]; // extract
  /*# adau_sequencer.vhd:582:29 */
  always @*
    case (n4654)
      4'b1000: n4658 = n4657;
      4'b0100: n4658 = n4657;
      4'b0010: n4658 = 1'b1;
      4'b0001: n4658 = n4657;
      default: n4658 = n4657;
    endcase
  /*# adau_sequencer.vhd:121:12 */
  assign n4659 = adr_mask[2]; // extract
  /*# adau_sequencer.vhd:582:29 */
  always @*
    case (n4654)
      4'b1000: n4660 = n4659;
      4'b0100: n4660 = 1'b1;
      4'b0010: n4660 = n4659;
      4'b0001: n4660 = n4659;
      default: n4660 = n4659;
    endcase
  /*# adau_sequencer.vhd:121:12 */
  assign n4661 = adr_mask[3]; // extract
  /*# adau_sequencer.vhd:582:29 */
  always @*
    case (n4654)
      4'b1000: n4662 = 1'b1;
      4'b0100: n4662 = n4661;
      4'b0010: n4662 = n4661;
      4'b0001: n4662 = n4661;
      default: n4662 = n4661;
    endcase
  /*# adau_sequencer.vhd:596:42 */
  assign n4669 = $unsigned(found_cnt) >= $unsigned(8'b00000100);
  /*# adau_sequencer.vhd:579:21 */
  assign n4671 = n4696 ? 1'b1 : scan_bad;
  /*# adau_sequencer.vhd:579:21 */
  assign n4672 = n4692 ? n4641 : found_cnt;
  /*# adau_sequencer.vhd:580:25 */
  assign n4674 = {n4662, n4660, n4658, n4656};
  /*# adau_sequencer.vhd:579:21 */
  assign n4675 = n4695 ? n4674 : adr_mask;
  /*# adau_sequencer.vhd:580:25 */
  assign n4676 = n4669 & n4639;
  /*# adau_sequencer.vhd:604:38 */
  assign n4678 = scan_addr == 7'b1111111;
  /*# adau_sequencer.vhd:609:52 */
  assign n4680 = scan_addr + 7'b0000001;
  /*# adau_sequencer.vhd:579:21 */
  assign n4682 = n4689 ? 1'b0 : n5381;
  /*# adau_sequencer.vhd:604:25 */
  assign n4685 = n4678 ? 4'b0101 : 4'b0010;
  /*# adau_sequencer.vhd:604:25 */
  assign n4686 = n4678 ? scan_addr : n4680;
  /*# adau_sequencer.vhd:579:21 */
  assign n4688 = n4694 ? 1'b1 : scanned;
  /*# adau_sequencer.vhd:579:21 */
  assign n4689 = n4678 & n4638;
  /*# adau_sequencer.vhd:579:21 */
  assign n4690 = n4638 ? n4685 : state;
  /*# adau_sequencer.vhd:579:21 */
  assign n4691 = n4638 ? n4686 : scan_addr;
  /*# adau_sequencer.vhd:579:21 */
  assign n4692 = n4639 & n4638;
  /*# adau_sequencer.vhd:579:21 */
  assign n4694 = n4678 & n4638;
  /*# adau_sequencer.vhd:579:21 */
  assign n4695 = n4639 & n4638;
  /*# adau_sequencer.vhd:579:21 */
  assign n4696 = n4676 & n4638;
  /*# adau_sequencer.vhd:578:17 */
  assign n4698 = state == 4'b0100;
  /*# adau_sequencer.vhd:619:21 */
  assign n4706 = pwup_pass ? 16'b0000000000000001 : n5416;
  /*# adau_sequencer.vhd:617:21 */
  assign n4708 = srst_pass ? 16'b0000000010000000 : n4706;
  /*# adau_sequencer.vhd:675:41 */
  assign n4710 = n4708[15:8]; // extract
  /*# adau_sequencer.vhd:675:55 */
  assign n4712 = n4710 == 8'b00000111;
  /*# adau_sequencer.vhd:676:52 */
  assign n4719 = {8'b00000111, n5419};
  /*# adau_sequencer.vhd:677:44 */
  assign n4720 = n4708[15:8]; // extract
  /*# adau_sequencer.vhd:677:58 */
  assign n4722 = n4720 == 8'b00001000;
  /*# adau_sequencer.vhd:678:52 */
  assign n4729 = {8'b00001000, n5422};
  /*# adau_sequencer.vhd:677:21 */
  assign n4730 = n4722 ? n4729 : n4708;
  /*# adau_sequencer.vhd:675:21 */
  assign n4731 = n4712 ? n4719 : n4730;
  /*# adau_sequencer.vhd:458:13 */
  assign n4739 = adc_idx == 2'b00;
  /*# adau_sequencer.vhd:459:13 */
  assign n4742 = adc_idx == 2'b01;
  /*# adau_sequencer.vhd:460:13 */
  assign n4745 = adc_idx == 2'b10;
  /*# adau_sequencer.vhd:461:13 */
  assign n4748 = adc_idx == 2'b11;
  /*# adau_sequencer.vhd:457:9 */
  assign n4750 = {n4748, n4745, n4742, n4739};
  /*# adau_sequencer.vhd:457:9 */
  always @*
    case (n4750)
      4'b1000: n4751 = 7'b1110001;
      4'b0100: n4751 = 7'b1010001;
      4'b0010: n4751 = 7'b0110001;
      4'b0001: n4751 = 7'b0010001;
      default: n4751 = 7'b0000000;
    endcase
  /*# adau_sequencer.vhd:682:54 */
  assign n4752 = n4731[15:8]; // extract
  /*# adau_sequencer.vhd:683:54 */
  assign n4753 = n4731[7:0]; // extract
  /*# adau_sequencer.vhd:614:17 */
  assign n4755 = state == 4'b0101;
  /*# adau_sequencer.vhd:690:21 */
  assign n4757 = i2c_busy ? 4'b0111 : state;
  /*# adau_sequencer.vhd:688:17 */
  assign n4759 = state == 4'b0110;
  /*# adau_sequencer.vhd:696:33 */
  assign n4760 = ~i2c_busy;
  /*# adau_sequencer.vhd:696:21 */
  assign n4762 = n4786 ? 1'b1 : n5382;
  /*# adau_sequencer.vhd:705:44 */
  assign n4763 = srst_pass | pwup_pass;
  /*# adau_sequencer.vhd:706:39 */
  assign n4765 = reg_idx == 4'b1010;
  /*# adau_sequencer.vhd:706:28 */
  assign n4766 = n4763 | n4765;
  /*# adau_sequencer.vhd:708:40 */
  assign n4768 = adc_idx == 2'b01;
  /*# adau_sequencer.vhd:716:52 */
  assign n4770 = adc_idx + 2'b01;
  /*# adau_sequencer.vhd:708:29 */
  assign n4773 = n4768 ? 4'b1000 : 4'b0101;
  /*# adau_sequencer.vhd:708:29 */
  assign n4775 = n4768 ? 2'b00 : n4770;
  /*# adau_sequencer.vhd:696:21 */
  assign n4777 = n4790 ? 21'b000000000000000000000 : settle_cnt;
  /*# adau_sequencer.vhd:720:48 */
  assign n4779 = reg_idx + 4'b0001;
  /*# adau_sequencer.vhd:705:25 */
  assign n4781 = n4766 ? n4773 : 4'b0101;
  /*# adau_sequencer.vhd:696:21 */
  assign n4782 = n4788 ? n4775 : adc_idx;
  /*# adau_sequencer.vhd:705:25 */
  assign n4784 = n4766 ? 4'b0000 : n4779;
  /*# adau_sequencer.vhd:705:25 */
  assign n4785 = n4768 & n4766;
  /*# adau_sequencer.vhd:696:21 */
  assign n4786 = i2c_ack_error & n4760;
  /*# adau_sequencer.vhd:696:21 */
  assign n4787 = n4760 ? n4781 : state;
  /*# adau_sequencer.vhd:696:21 */
  assign n4788 = n4766 & n4760;
  /*# adau_sequencer.vhd:696:21 */
  assign n4789 = n4760 ? n4784 : reg_idx;
  /*# adau_sequencer.vhd:696:21 */
  assign n4790 = n4785 & n4760;
  /*# adau_sequencer.vhd:694:17 */
  assign n4792 = state == 4'b0111;
  /*# adau_sequencer.vhd:733:56 */
  assign n4793 = {11'b0, settle_cnt};  // uext
  /*# adau_sequencer.vhd:733:56 */
  assign n4795 = $signed(n4793) < $signed(32'b00000000000000001100001101010000);
  /*# adau_sequencer.vhd:733:41 */
  assign n4796 = n4795 & srst_pass;
  /*# adau_sequencer.vhd:734:38 */
  assign n4797 = ~srst_pass;
  /*# adau_sequencer.vhd:734:59 */
  assign n4798 = {11'b0, settle_cnt};  // uext
  /*# adau_sequencer.vhd:734:59 */
  assign n4800 = $signed(n4798) < $signed(32'b00000000000101101110001101100000);
  /*# adau_sequencer.vhd:734:44 */
  assign n4801 = n4800 & n4797;
  /*# adau_sequencer.vhd:734:24 */
  assign n4802 = n4796 | n4801;
  /*# adau_sequencer.vhd:735:50 */
  assign n4803 = {11'b0, settle_cnt};  // uext
  /*# adau_sequencer.vhd:735:50 */
  assign n4805 = n4803 + 32'b00000000000000000000000000000001;
  /*# adau_sequencer.vhd:735:39 */
  assign n4806 = n4805[20:0];  // trunc
  /*# adau_sequencer.vhd:742:37 */
  assign n4807 = ~pwup_pass;
  /*# adau_sequencer.vhd:742:21 */
  assign n4810 = n4807 ? 4'b0101 : 4'b1001;
  /*# adau_sequencer.vhd:742:21 */
  assign n4812 = n4807 ? 2'b00 : adc_idx;
  /*# adau_sequencer.vhd:742:21 */
  assign n4814 = n4807 ? 4'b1011 : reg_idx;
  /*# adau_sequencer.vhd:742:21 */
  assign n4816 = n4807 ? vfy_idx : 3'b000;
  /*# adau_sequencer.vhd:742:21 */
  assign n4818 = n4807 ? 1'b1 : pwup_pass;
  /*# adau_sequencer.vhd:736:21 */
  assign n4820 = srst_pass ? 4'b0101 : n4810;
  /*# adau_sequencer.vhd:736:21 */
  assign n4822 = srst_pass ? 2'b00 : n4812;
  /*# adau_sequencer.vhd:736:21 */
  assign n4824 = srst_pass ? 4'b0000 : n4814;
  /*# adau_sequencer.vhd:736:21 */
  assign n4825 = srst_pass ? vfy_idx : n4816;
  /*# adau_sequencer.vhd:736:21 */
  assign n4827 = srst_pass ? 1'b0 : srst_pass;
  /*# adau_sequencer.vhd:736:21 */
  assign n4828 = srst_pass ? pwup_pass : n4818;
  /*# adau_sequencer.vhd:733:21 */
  assign n4829 = n4802 ? state : n4820;
  /*# adau_sequencer.vhd:733:21 */
  assign n4830 = n4802 ? adc_idx : n4822;
  /*# adau_sequencer.vhd:733:21 */
  assign n4831 = n4802 ? reg_idx : n4824;
  /*# adau_sequencer.vhd:733:21 */
  assign n4832 = n4802 ? vfy_idx : n4825;
  /*# adau_sequencer.vhd:733:21 */
  assign n4833 = n4802 ? srst_pass : n4827;
  /*# adau_sequencer.vhd:733:21 */
  assign n4834 = n4802 ? n4806 : settle_cnt;
  /*# adau_sequencer.vhd:733:21 */
  assign n4835 = n4802 ? pwup_pass : n4828;
  /*# adau_sequencer.vhd:725:17 */
  assign n4837 = state == 4'b1000;
  /*# adau_sequencer.vhd:458:13 */
  assign n4845 = poll_idx == 2'b00;
  /*# adau_sequencer.vhd:459:13 */
  assign n4848 = poll_idx == 2'b01;
  /*# adau_sequencer.vhd:460:13 */
  assign n4851 = poll_idx == 2'b10;
  /*# adau_sequencer.vhd:461:13 */
  assign n4854 = poll_idx == 2'b11;
  /*# adau_sequencer.vhd:457:9 */
  assign n4856 = {n4854, n4851, n4848, n4845};
  /*# adau_sequencer.vhd:457:9 */
  always @*
    case (n4856)
      4'b1000: n4857 = 7'b1110001;
      4'b0100: n4857 = 7'b1010001;
      4'b0010: n4857 = 7'b0110001;
      4'b0001: n4857 = 7'b0010001;
      default: n4857 = 7'b0000000;
    endcase
  /*# adau_sequencer.vhd:762:21 */
  assign n4860 = polling ? n4857 : 7'b0010001;
  /*# adau_sequencer.vhd:776:51 */
  assign n4863 = 3'b101 - poll_reg;
  /*# adau_sequencer.vhd:778:50 */
  assign n4869 = 3'b101 - vfy_idx;
  /*# adau_sequencer.vhd:775:21 */
  assign n4873 = polling ? n5427 : n5432;
  /*# adau_sequencer.vhd:758:17 */
  assign n4875 = state == 4'b1001;
  /*# adau_sequencer.vhd:784:21 */
  assign n4877 = i2c_busy ? 4'b1011 : state;
  /*# adau_sequencer.vhd:783:17 */
  assign n4879 = state == 4'b1010;
  /*# adau_sequencer.vhd:789:33 */
  assign n4880 = ~i2c_busy;
  /*# adau_sequencer.vhd:789:21 */
  assign n4882 = n5093 ? 1'b1 : n5382;
  /*# adau_sequencer.vhd:803:46 */
  assign n4883 = ~i2c_addr_nack;
  /*# adau_sequencer.vhd:804:48 */
  assign n4885 = i2c_data_rd != 8'b11111111;
  /*# adau_sequencer.vhd:804:32 */
  assign n4886 = n4885 & n4883;
  /*# adau_sequencer.vhd:805:48 */
  assign n4888 = i2c_data_rd != 8'b00000000;
  /*# adau_sequencer.vhd:805:32 */
  assign n4889 = n4888 & n4886;
  /*# adau_sequencer.vhd:806:38 */
  assign n4890 = {28'b0, poll_reg};  // uext
  /*# adau_sequencer.vhd:808:86 */
  assign n4893 = i2c_data_rd[7]; // extract
  /*# adau_sequencer.vhd:809:55 */
  assign n4895 = i2c_data_rd[7]; // extract
  /*# adau_sequencer.vhd:809:59 */
  assign n4896 = ~n4895;
  /*# adau_sequencer.vhd:809:65 */
  assign n4897 = boot_done_i & n4896;
  /*# adau_sequencer.vhd:809:41 */
  assign n4902 = n4897 ? n5466 : pll_lost;
  /*# adau_sequencer.vhd:807:37 */
  assign n4904 = n4890 == 31'b0000000000000000000000000000000;
  /*# adau_sequencer.vhd:814:55 */
  assign n4909 = i2c_data_rd[0]; // extract
  /*# adau_sequencer.vhd:814:41 */
  assign n4914 = n4909 ? n5483 : ot_ever;
  /*# adau_sequencer.vhd:812:37 */
  assign n4916 = n4890 == 31'b0000000000000000000000000000001;
  /*# adau_sequencer.vhd:818:55 */
  assign n4917 = i2c_data_rd[3:0]; // extract
  /*# adau_sequencer.vhd:818:68 */
  assign n4919 = n4917 != 4'b0000;
  /*# adau_sequencer.vhd:818:41 */
  assign n4924 = n4919 ? n5500 : clip_ever;
  /*# adau_sequencer.vhd:817:37 */
  assign n4926 = n4890 == 31'b0000000000000000000000000000010;
  /*# adau_sequencer.vhd:823:57 */
  assign n4929 = 3'b101 - poll_reg;
  /*# adau_sequencer.vhd:823:44 */
  assign n4932 = i2c_data_rd != n5504;
  /*# adau_sequencer.vhd:822:41 */
  assign n4937 = n4932 ? n5521 : cfg_bad;
  /*# adau_sequencer.vhd:806:33 */
  assign n4938 = {n4926, n4916, n4904};
  /*# adau_sequencer.vhd:806:33 */
  always @*
    case (n4938)
      3'b100: n4939 = pll_mask;
      3'b010: n4939 = pll_mask;
      3'b001: n4939 = n5449;
      default: n4939 = pll_mask;
    endcase
  /*# adau_sequencer.vhd:806:33 */
  always @*
    case (n4938)
      3'b100: n4940 = n4924;
      3'b010: n4940 = clip_ever;
      3'b001: n4940 = clip_ever;
      default: n4940 = clip_ever;
    endcase
  /*# adau_sequencer.vhd:806:33 */
  always @*
    case (n4938)
      3'b100: n4941 = cfg_bad;
      3'b010: n4941 = cfg_bad;
      3'b001: n4941 = cfg_bad;
      default: n4941 = n4937;
    endcase
  /*# adau_sequencer.vhd:806:33 */
  always @*
    case (n4938)
      3'b100: n4942 = pll_lost;
      3'b010: n4942 = pll_lost;
      3'b001: n4942 = n4902;
      default: n4942 = pll_lost;
    endcase
  /*# adau_sequencer.vhd:806:33 */
  always @*
    case (n4938)
      3'b100: n4944 = ot_ever;
      3'b010: n4944 = n4914;
      3'b001: n4944 = ot_ever;
      default: n4944 = ot_ever;
    endcase
  /*# adau_sequencer.vhd:827:44 */
  assign n4946 = poll_reg == 3'b000;
  /*# adau_sequencer.vhd:827:29 */
  assign n4951 = n4946 ? n5538 : pll_mask;
  /*# adau_sequencer.vhd:803:29 */
  assign n4952 = n4889 ? n4939 : n4951;
  /*# adau_sequencer.vhd:789:21 */
  assign n4953 = n5107 ? n4940 : clip_ever;
  /*# adau_sequencer.vhd:789:21 */
  assign n4954 = n5108 ? n4941 : cfg_bad;
  /*# adau_sequencer.vhd:789:21 */
  assign n4955 = n5109 ? n4942 : pll_lost;
  /*# adau_sequencer.vhd:789:21 */
  assign n4957 = n5111 ? n4944 : ot_ever;
  /*# adau_sequencer.vhd:831:41 */
  assign n4959 = poll_idx == 2'b01;
  /*# adau_sequencer.vhd:832:45 */
  assign n4961 = poll_reg == 3'b101;
  /*# adau_sequencer.vhd:835:58 */
  assign n4963 = poll_reg + 3'b001;
  /*# adau_sequencer.vhd:832:33 */
  assign n4965 = n4961 ? 3'b000 : n4963;
  /*# adau_sequencer.vhd:789:21 */
  assign n4966 = n5106 ? n4965 : poll_reg;
  /*# adau_sequencer.vhd:838:61 */
  assign n4968 = poll_idx == 2'b01;
  /*# adau_sequencer.vhd:838:48 */
  assign n4970 = n4968 & 1'b1;
  /*# adau_sequencer.vhd:841:54 */
  assign n4972 = poll_idx + 2'b01;
  /*# adau_sequencer.vhd:838:29 */
  assign n4974 = n4970 ? 2'b00 : n4972;
  /*# adau_sequencer.vhd:849:46 */
  assign n4975 = ~i2c_addr_nack;
  /*# adau_sequencer.vhd:850:44 */
  assign n4977 = vfy_idx == 3'b001;
  /*# adau_sequencer.vhd:851:53 */
  assign n4979 = i2c_data_rd & 8'b01111111;
  /*# adau_sequencer.vhd:852:40 */
  assign n4981 = n4979 == 8'b00000011;
  /*# adau_sequencer.vhd:109:12 */
  assign n4983 = vfy_mask[1]; // extract
  /*# adau_sequencer.vhd:851:37 */
  assign n4984 = n4981 ? 1'b1 : n4983;
  /*# adau_sequencer.vhd:855:47 */
  assign n4986 = vfy_idx == 3'b101;
  /*# adau_sequencer.vhd:856:53 */
  assign n4988 = i2c_data_rd & 8'b11111110;
  /*# adau_sequencer.vhd:857:40 */
  assign n4990 = n4988 == 8'b11111000;
  /*# adau_sequencer.vhd:109:12 */
  assign n4992 = vfy_mask[5]; // extract
  /*# adau_sequencer.vhd:856:37 */
  assign n4993 = n4990 ? 1'b1 : n4992;
  /*# adau_sequencer.vhd:860:62 */
  assign n4996 = 3'b101 - vfy_idx;
  /*# adau_sequencer.vhd:860:51 */
  assign n4999 = i2c_data_rd == n5542;
  /*# adau_sequencer.vhd:860:33 */
  assign n5004 = n4999 ? n5570 : vfy_mask;
  /*# adau_sequencer.vhd:860:33 */
  assign n5005 = n5004[4:0]; // extract
  /*# adau_sequencer.vhd:109:12 */
  assign n5006 = vfy_mask[4:0]; // extract
  /*# adau_sequencer.vhd:855:33 */
  assign n5007 = n4986 ? n5006 : n5005;
  /*# adau_sequencer.vhd:860:33 */
  assign n5008 = n5004[5]; // extract
  /*# adau_sequencer.vhd:855:33 */
  assign n5009 = n4986 ? n4993 : n5008;
  /*# adau_sequencer.vhd:850:33 */
  assign n5010 = {n5009, n5007};
  /*# adau_sequencer.vhd:850:33 */
  assign n5011 = n5010[0]; // extract
  /*# adau_sequencer.vhd:109:12 */
  assign n5012 = vfy_mask[0]; // extract
  /*# adau_sequencer.vhd:850:33 */
  assign n5013 = n4977 ? n5012 : n5011;
  /*# adau_sequencer.vhd:850:33 */
  assign n5014 = n5010[1]; // extract
  /*# adau_sequencer.vhd:850:33 */
  assign n5015 = n4977 ? n4984 : n5014;
  /*# adau_sequencer.vhd:850:33 */
  assign n5016 = n5010[5:2]; // extract
  /*# adau_sequencer.vhd:109:12 */
  assign n5017 = vfy_mask[5:2]; // extract
  /*# adau_sequencer.vhd:850:33 */
  assign n5018 = n4977 ? n5017 : n5016;
  /*# adau_sequencer.vhd:849:29 */
  assign n5019 = {n5018, n5015, n5013};
  /*# adau_sequencer.vhd:849:29 */
  assign n5020 = n4975 ? n5019 : vfy_mask;
  /*# adau_sequencer.vhd:865:40 */
  assign n5022 = vfy_idx == 3'b101;
  /*# adau_sequencer.vhd:865:29 */
  assign n5023 = n5022 ? i2c_data_rd : n5385;
  /*# adau_sequencer.vhd:871:40 */
  assign n5025 = vfy_idx == 3'b011;
  /*# adau_sequencer.vhd:884:48 */
  assign n5027 = i2c_data_rd == 8'b01011011;
  /*# adau_sequencer.vhd:871:29 */
  assign n5029 = n5044 ? 1'b1 : cfg_ok_i;
  /*# adau_sequencer.vhd:887:43 */
  assign n5031 = vfy_idx == 3'b001;
  /*# adau_sequencer.vhd:889:48 */
  assign n5033 = i2c_data_rd != 8'b00000000;
  /*# adau_sequencer.vhd:889:73 */
  assign n5035 = i2c_data_rd != 8'b11111111;
  /*# adau_sequencer.vhd:889:57 */
  assign n5036 = n5035 & n5033;
  /*# adau_sequencer.vhd:890:64 */
  assign n5037 = i2c_data_rd[7]; // extract
  /*# adau_sequencer.vhd:889:33 */
  assign n5039 = n5036 ? n5037 : 1'b0;
  /*# adau_sequencer.vhd:887:29 */
  assign n5040 = n5031 ? n5039 : n5383;
  /*# adau_sequencer.vhd:887:29 */
  assign n5041 = n5031 ? i2c_data_rd : n5384;
  /*# adau_sequencer.vhd:871:29 */
  assign n5042 = n5025 ? n5383 : n5040;
  /*# adau_sequencer.vhd:871:29 */
  assign n5043 = n5025 ? n5384 : n5041;
  /*# adau_sequencer.vhd:871:29 */
  assign n5044 = n5027 & n5025;
  /*# adau_sequencer.vhd:896:40 */
  assign n5046 = vfy_idx == 3'b101;
  /*# adau_sequencer.vhd:898:62 */
  assign n5047 = {28'b0, try_cnt};  // uext
  /*# adau_sequencer.vhd:898:62 */
  assign n5049 = n5047 == 32'b00000000000000000000000000001000;
  /*# adau_sequencer.vhd:898:51 */
  assign n5050 = cfg_ok_i | n5049;
  /*# adau_sequencer.vhd:902:56 */
  assign n5051 = {28'b0, try_cnt};  // uext
  /*# adau_sequencer.vhd:902:56 */
  assign n5053 = n5051 + 32'b00000000000000000000000000000001;
  /*# adau_sequencer.vhd:902:48 */
  assign n5054 = n5053[3:0];  // trunc
  /*# adau_sequencer.vhd:898:33 */
  assign n5057 = n5050 ? 4'b1100 : 4'b0000;
  /*# adau_sequencer.vhd:896:29 */
  assign n5059 = n5068 ? 1'b1 : boot_done_i;
  /*# adau_sequencer.vhd:898:33 */
  assign n5060 = n5050 ? try_cnt : n5054;
  /*# adau_sequencer.vhd:906:52 */
  assign n5062 = vfy_idx + 3'b001;
  /*# adau_sequencer.vhd:896:29 */
  assign n5064 = n5046 ? 1'b0 : n5380;
  /*# adau_sequencer.vhd:896:29 */
  assign n5066 = n5046 ? n5057 : 4'b1001;
  /*# adau_sequencer.vhd:896:29 */
  assign n5067 = n5046 ? vfy_idx : n5062;
  /*# adau_sequencer.vhd:896:29 */
  assign n5068 = n5050 & n5046;
  /*# adau_sequencer.vhd:896:29 */
  assign n5069 = n5046 ? n5060 : try_cnt;
  /*# adau_sequencer.vhd:793:25 */
  assign n5071 = polling ? 1'b0 : n5064;
  /*# adau_sequencer.vhd:793:25 */
  assign n5072 = polling ? n5383 : n5042;
  /*# adau_sequencer.vhd:793:25 */
  assign n5073 = polling ? n5384 : n5043;
  /*# adau_sequencer.vhd:793:25 */
  assign n5074 = polling ? n5385 : n5023;
  /*# adau_sequencer.vhd:793:25 */
  assign n5076 = polling ? 4'b1100 : n5066;
  /*# adau_sequencer.vhd:793:25 */
  assign n5077 = polling ? vfy_idx : n5067;
  /*# adau_sequencer.vhd:793:25 */
  assign n5078 = polling ? vfy_mask : n5020;
  /*# adau_sequencer.vhd:793:25 */
  assign n5079 = polling ? cfg_ok_i : n5029;
  /*# adau_sequencer.vhd:793:25 */
  assign n5080 = polling ? boot_done_i : n5059;
  /*# adau_sequencer.vhd:793:25 */
  assign n5081 = polling ? try_cnt : n5069;
  /*# adau_sequencer.vhd:789:21 */
  assign n5082 = n5103 ? n4974 : poll_idx;
  /*# adau_sequencer.vhd:789:21 */
  assign n5084 = n5104 ? 1'b0 : polling;
  /*# adau_sequencer.vhd:789:21 */
  assign n5085 = n5105 ? n4952 : pll_mask;
  /*# adau_sequencer.vhd:793:25 */
  assign n5086 = n4959 & polling;
  /*# adau_sequencer.vhd:793:25 */
  assign n5087 = n4889 & polling;
  /*# adau_sequencer.vhd:793:25 */
  assign n5088 = n4889 & polling;
  /*# adau_sequencer.vhd:793:25 */
  assign n5089 = n4889 & polling;
  /*# adau_sequencer.vhd:793:25 */
  assign n5091 = n4889 & polling;
  /*# adau_sequencer.vhd:789:21 */
  assign n5092 = n4880 ? n5071 : n5380;
  /*# adau_sequencer.vhd:789:21 */
  assign n5093 = i2c_ack_error & n4880;
  /*# adau_sequencer.vhd:789:21 */
  assign n5094 = n4880 ? n5072 : n5383;
  /*# adau_sequencer.vhd:789:21 */
  assign n5095 = n4880 ? n5073 : n5384;
  /*# adau_sequencer.vhd:789:21 */
  assign n5096 = n4880 ? n5074 : n5385;
  /*# adau_sequencer.vhd:789:21 */
  assign n5097 = n4880 ? n5076 : state;
  /*# adau_sequencer.vhd:789:21 */
  assign n5098 = n4880 ? n5077 : vfy_idx;
  /*# adau_sequencer.vhd:789:21 */
  assign n5099 = n4880 ? n5078 : vfy_mask;
  /*# adau_sequencer.vhd:789:21 */
  assign n5100 = n4880 ? n5079 : cfg_ok_i;
  /*# adau_sequencer.vhd:789:21 */
  assign n5101 = n4880 ? n5080 : boot_done_i;
  /*# adau_sequencer.vhd:789:21 */
  assign n5102 = n4880 ? n5081 : try_cnt;
  /*# adau_sequencer.vhd:789:21 */
  assign n5103 = polling & n4880;
  /*# adau_sequencer.vhd:789:21 */
  assign n5104 = polling & n4880;
  /*# adau_sequencer.vhd:789:21 */
  assign n5105 = polling & n4880;
  /*# adau_sequencer.vhd:789:21 */
  assign n5106 = n5086 & n4880;
  /*# adau_sequencer.vhd:789:21 */
  assign n5107 = n5087 & n4880;
  /*# adau_sequencer.vhd:789:21 */
  assign n5108 = n5088 & n4880;
  /*# adau_sequencer.vhd:789:21 */
  assign n5109 = n5089 & n4880;
  /*# adau_sequencer.vhd:789:21 */
  assign n5111 = n5091 & n4880;
  /*# adau_sequencer.vhd:788:17 */
  assign n5113 = state == 4'b1011;
  /*# adau_sequencer.vhd:925:37 */
  assign n5114 = {7'b0, poll_cnt};  // uext
  /*# adau_sequencer.vhd:925:37 */
  assign n5116 = n5114 == 32'b00000001011111010111100001000000;
  /*# adau_sequencer.vhd:931:50 */
  assign n5117 = {7'b0, poll_cnt};  // uext
  /*# adau_sequencer.vhd:931:50 */
  assign n5119 = n5117 + 32'b00000000000000000000000000000001;
  /*# adau_sequencer.vhd:931:41 */
  assign n5120 = n5119[24:0];  // trunc
  /*# adau_sequencer.vhd:923:21 */
  assign n5122 = n5129 ? 4'b1001 : state;
  /*# adau_sequencer.vhd:923:21 */
  assign n5124 = n5130 ? 3'b001 : vfy_idx;
  /*# adau_sequencer.vhd:925:25 */
  assign n5126 = n5116 ? 25'b0000000000000000000000000 : n5120;
  /*# adau_sequencer.vhd:923:21 */
  assign n5128 = n5132 ? 1'b1 : polling;
  /*# adau_sequencer.vhd:923:21 */
  assign n5129 = n5116 & boot_done_i;
  /*# adau_sequencer.vhd:923:21 */
  assign n5130 = n5116 & boot_done_i;
  /*# adau_sequencer.vhd:923:21 */
  assign n5131 = boot_done_i ? n5126 : poll_cnt;
  /*# adau_sequencer.vhd:923:21 */
  assign n5132 = n5116 & boot_done_i;
  /*# adau_sequencer.vhd:917:21 */
  assign n5134 = udp_req ? 4'b1101 : n5122;
  /*# adau_sequencer.vhd:917:21 */
  assign n5135 = udp_req ? vfy_idx : n5124;
  /*# adau_sequencer.vhd:917:21 */
  assign n5136 = udp_req ? poll_cnt : n5131;
  /*# adau_sequencer.vhd:917:21 */
  assign n5137 = udp_req ? polling : n5128;
  /*# adau_sequencer.vhd:915:17 */
  assign n5139 = state == 4'b1100;
  /*# adau_sequencer.vhd:458:13 */
  assign n5147 = udp_adc_sel == 2'b00;
  /*# adau_sequencer.vhd:459:13 */
  assign n5150 = udp_adc_sel == 2'b01;
  /*# adau_sequencer.vhd:460:13 */
  assign n5153 = udp_adc_sel == 2'b10;
  /*# adau_sequencer.vhd:461:13 */
  assign n5156 = udp_adc_sel == 2'b11;
  /*# adau_sequencer.vhd:457:9 */
  assign n5158 = {n5156, n5153, n5150, n5147};
  /*# adau_sequencer.vhd:457:9 */
  always @*
    case (n5158)
      4'b1000: n5159 = 7'b1110001;
      4'b0100: n5159 = 7'b1010001;
      4'b0010: n5159 = 7'b0110001;
      4'b0001: n5159 = 7'b0010001;
      default: n5159 = 7'b0000000;
    endcase
  /*# adau_sequencer.vhd:942:25 */
  assign n5161 = udp_ch_sel == 2'b00;
  /*# adau_sequencer.vhd:943:25 */
  assign n5163 = udp_ch_sel == 2'b01;
  /*# adau_sequencer.vhd:944:25 */
  assign n5165 = udp_ch_sel == 2'b10;
  /*# adau_sequencer.vhd:945:25 */
  assign n5167 = udp_ch_sel == 2'b11;
  /*# adau_sequencer.vhd:941:21 */
  assign n5168 = {n5167, n5165, n5163, n5161};
  /*# adau_sequencer.vhd:941:21 */
  always @*
    case (n5168)
      4'b1000: n5174 = 8'b00001101;
      4'b0100: n5174 = 8'b00001100;
      4'b0010: n5174 = 8'b00001011;
      4'b0001: n5174 = 8'b00001010;
      default: n5174 = 8'b00001010;
    endcase
  /*# adau_sequencer.vhd:935:17 */
  assign n5176 = state == 4'b1101;
  /*# adau_sequencer.vhd:953:21 */
  assign n5178 = i2c_busy ? 4'b1111 : state;
  /*# adau_sequencer.vhd:952:17 */
  assign n5180 = state == 4'b1110;
  /*# adau_sequencer.vhd:958:33 */
  assign n5181 = ~i2c_busy;
  /*# adau_sequencer.vhd:958:21 */
  assign n5184 = n5181 ? 1'b1 : 1'b0;
  /*# adau_sequencer.vhd:958:21 */
  assign n5186 = n5181 ? 4'b1100 : state;
  /*# adau_sequencer.vhd:957:17 */
  assign n5188 = state == 4'b1111;
  /*# adau_sequencer.vhd:538:13 */
  assign n5189 = {n5188, n5180, n5176, n5139, n5113, n4879, n4875, n4837, n4792, n4759, n4755, n4698, n4637, n4633, n4631, n4616};
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5191 = n5184;
      16'b0100000000000000: n5191 = 1'b0;
      16'b0010000000000000: n5191 = 1'b0;
      16'b0001000000000000: n5191 = 1'b0;
      16'b0000100000000000: n5191 = 1'b0;
      16'b0000010000000000: n5191 = 1'b0;
      16'b0000001000000000: n5191 = 1'b0;
      16'b0000000100000000: n5191 = 1'b0;
      16'b0000000010000000: n5191 = 1'b0;
      16'b0000000001000000: n5191 = 1'b0;
      16'b0000000000100000: n5191 = 1'b0;
      16'b0000000000010000: n5191 = 1'b0;
      16'b0000000000001000: n5191 = 1'b0;
      16'b0000000000000100: n5191 = 1'b0;
      16'b0000000000000010: n5191 = 1'b0;
      16'b0000000000000001: n5191 = 1'b0;
      default: n5191 = 1'b0;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5198 = 1'b0;
      16'b0100000000000000: n5198 = 1'b0;
      16'b0010000000000000: n5198 = 1'b1;
      16'b0001000000000000: n5198 = 1'b0;
      16'b0000100000000000: n5198 = 1'b0;
      16'b0000010000000000: n5198 = 1'b0;
      16'b0000001000000000: n5198 = 1'b1;
      16'b0000000100000000: n5198 = 1'b0;
      16'b0000000010000000: n5198 = 1'b0;
      16'b0000000001000000: n5198 = 1'b0;
      16'b0000000000100000: n5198 = 1'b1;
      16'b0000000000010000: n5198 = 1'b0;
      16'b0000000000001000: n5198 = 1'b0;
      16'b0000000000000100: n5198 = 1'b1;
      16'b0000000000000010: n5198 = 1'b0;
      16'b0000000000000001: n5198 = 1'b0;
      default: n5198 = 1'b0;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5200 = n5377;
      16'b0100000000000000: n5200 = n5377;
      16'b0010000000000000: n5200 = n5159;
      16'b0001000000000000: n5200 = n5377;
      16'b0000100000000000: n5200 = n5377;
      16'b0000010000000000: n5200 = n5377;
      16'b0000001000000000: n5200 = n4860;
      16'b0000000100000000: n5200 = n5377;
      16'b0000000010000000: n5200 = n5377;
      16'b0000000001000000: n5200 = n5377;
      16'b0000000000100000: n5200 = n4751;
      16'b0000000000010000: n5200 = n5377;
      16'b0000000000001000: n5200 = n5377;
      16'b0000000000000100: n5200 = scan_addr;
      16'b0000000000000010: n5200 = n5377;
      16'b0000000000000001: n5200 = n5377;
      default: n5200 = n5377;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5201 = n5378;
      16'b0100000000000000: n5201 = n5378;
      16'b0010000000000000: n5201 = n5174;
      16'b0001000000000000: n5201 = n5378;
      16'b0000100000000000: n5201 = n5378;
      16'b0000010000000000: n5201 = n5378;
      16'b0000001000000000: n5201 = n4873;
      16'b0000000100000000: n5201 = n5378;
      16'b0000000010000000: n5201 = n5378;
      16'b0000000001000000: n5201 = n5378;
      16'b0000000000100000: n5201 = n4752;
      16'b0000000000010000: n5201 = n5378;
      16'b0000000000001000: n5201 = n5378;
      16'b0000000000000100: n5201 = n5378;
      16'b0000000000000010: n5201 = n5378;
      16'b0000000000000001: n5201 = n5378;
      default: n5201 = n5378;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5202 = n5379;
      16'b0100000000000000: n5202 = n5379;
      16'b0010000000000000: n5202 = udp_gain;
      16'b0001000000000000: n5202 = n5379;
      16'b0000100000000000: n5202 = n5379;
      16'b0000010000000000: n5202 = n5379;
      16'b0000001000000000: n5202 = n5379;
      16'b0000000100000000: n5202 = n5379;
      16'b0000000010000000: n5202 = n5379;
      16'b0000000001000000: n5202 = n5379;
      16'b0000000000100000: n5202 = n4753;
      16'b0000000000010000: n5202 = n5379;
      16'b0000000000001000: n5202 = n5379;
      16'b0000000000000100: n5202 = n5379;
      16'b0000000000000010: n5202 = n5379;
      16'b0000000000000001: n5202 = n5379;
      default: n5202 = n5379;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5205 = n5380;
      16'b0100000000000000: n5205 = n5380;
      16'b0010000000000000: n5205 = n5380;
      16'b0001000000000000: n5205 = n5380;
      16'b0000100000000000: n5205 = n5092;
      16'b0000010000000000: n5205 = n5380;
      16'b0000001000000000: n5205 = 1'b1;
      16'b0000000100000000: n5205 = n5380;
      16'b0000000010000000: n5205 = n5380;
      16'b0000000001000000: n5205 = n5380;
      16'b0000000000100000: n5205 = n5380;
      16'b0000000000010000: n5205 = n5380;
      16'b0000000000001000: n5205 = n5380;
      16'b0000000000000100: n5205 = 1'b0;
      16'b0000000000000010: n5205 = n5380;
      16'b0000000000000001: n5205 = n5380;
      default: n5205 = n5380;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5207 = n5381;
      16'b0100000000000000: n5207 = n5381;
      16'b0010000000000000: n5207 = n5381;
      16'b0001000000000000: n5207 = n5381;
      16'b0000100000000000: n5207 = n5381;
      16'b0000010000000000: n5207 = n5381;
      16'b0000001000000000: n5207 = n5381;
      16'b0000000100000000: n5207 = n5381;
      16'b0000000010000000: n5207 = n5381;
      16'b0000000001000000: n5207 = n5381;
      16'b0000000000100000: n5207 = n5381;
      16'b0000000000010000: n5207 = n4682;
      16'b0000000000001000: n5207 = n5381;
      16'b0000000000000100: n5207 = 1'b1;
      16'b0000000000000010: n5207 = n5381;
      16'b0000000000000001: n5207 = n5381;
      default: n5207 = n5381;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5208 = n5382;
      16'b0100000000000000: n5208 = n5382;
      16'b0010000000000000: n5208 = n5382;
      16'b0001000000000000: n5208 = n5382;
      16'b0000100000000000: n5208 = n4882;
      16'b0000010000000000: n5208 = n5382;
      16'b0000001000000000: n5208 = n5382;
      16'b0000000100000000: n5208 = n5382;
      16'b0000000010000000: n5208 = n4762;
      16'b0000000001000000: n5208 = n5382;
      16'b0000000000100000: n5208 = n5382;
      16'b0000000000010000: n5208 = n5382;
      16'b0000000000001000: n5208 = n5382;
      16'b0000000000000100: n5208 = n5382;
      16'b0000000000000010: n5208 = n5382;
      16'b0000000000000001: n5208 = n5382;
      default: n5208 = n5382;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5209 = n5383;
      16'b0100000000000000: n5209 = n5383;
      16'b0010000000000000: n5209 = n5383;
      16'b0001000000000000: n5209 = n5383;
      16'b0000100000000000: n5209 = n5094;
      16'b0000010000000000: n5209 = n5383;
      16'b0000001000000000: n5209 = n5383;
      16'b0000000100000000: n5209 = n5383;
      16'b0000000010000000: n5209 = n5383;
      16'b0000000001000000: n5209 = n5383;
      16'b0000000000100000: n5209 = n5383;
      16'b0000000000010000: n5209 = n5383;
      16'b0000000000001000: n5209 = n5383;
      16'b0000000000000100: n5209 = n5383;
      16'b0000000000000010: n5209 = n5383;
      16'b0000000000000001: n5209 = n5383;
      default: n5209 = n5383;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5210 = n5384;
      16'b0100000000000000: n5210 = n5384;
      16'b0010000000000000: n5210 = n5384;
      16'b0001000000000000: n5210 = n5384;
      16'b0000100000000000: n5210 = n5095;
      16'b0000010000000000: n5210 = n5384;
      16'b0000001000000000: n5210 = n5384;
      16'b0000000100000000: n5210 = n5384;
      16'b0000000010000000: n5210 = n5384;
      16'b0000000001000000: n5210 = n5384;
      16'b0000000000100000: n5210 = n5384;
      16'b0000000000010000: n5210 = n5384;
      16'b0000000000001000: n5210 = n5384;
      16'b0000000000000100: n5210 = n5384;
      16'b0000000000000010: n5210 = n5384;
      16'b0000000000000001: n5210 = n5384;
      default: n5210 = n5384;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5211 = n5385;
      16'b0100000000000000: n5211 = n5385;
      16'b0010000000000000: n5211 = n5385;
      16'b0001000000000000: n5211 = n5385;
      16'b0000100000000000: n5211 = n5096;
      16'b0000010000000000: n5211 = n5385;
      16'b0000001000000000: n5211 = n5385;
      16'b0000000100000000: n5211 = n5385;
      16'b0000000010000000: n5211 = n5385;
      16'b0000000001000000: n5211 = n5385;
      16'b0000000000100000: n5211 = n5385;
      16'b0000000000010000: n5211 = n5385;
      16'b0000000000001000: n5211 = n5385;
      16'b0000000000000100: n5211 = n5385;
      16'b0000000000000010: n5211 = n5385;
      16'b0000000000000001: n5211 = n5385;
      default: n5211 = n5385;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5218 = n5186;
      16'b0100000000000000: n5218 = n5178;
      16'b0010000000000000: n5218 = 4'b1110;
      16'b0001000000000000: n5218 = n5134;
      16'b0000100000000000: n5218 = n5097;
      16'b0000010000000000: n5218 = n4877;
      16'b0000001000000000: n5218 = 4'b1010;
      16'b0000000100000000: n5218 = n4829;
      16'b0000000010000000: n5218 = n4787;
      16'b0000000001000000: n5218 = n4757;
      16'b0000000000100000: n5218 = 4'b0110;
      16'b0000000000010000: n5218 = n4690;
      16'b0000000000001000: n5218 = n4635;
      16'b0000000000000100: n5218 = 4'b0011;
      16'b0000000000000010: n5218 = n4628;
      16'b0000000000000001: n5218 = 4'b0001;
      default: n5218 = 4'b0000;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5220 = delay_cnt;
      16'b0100000000000000: n5220 = delay_cnt;
      16'b0010000000000000: n5220 = delay_cnt;
      16'b0001000000000000: n5220 = delay_cnt;
      16'b0000100000000000: n5220 = delay_cnt;
      16'b0000010000000000: n5220 = delay_cnt;
      16'b0000001000000000: n5220 = delay_cnt;
      16'b0000000100000000: n5220 = delay_cnt;
      16'b0000000010000000: n5220 = delay_cnt;
      16'b0000000001000000: n5220 = delay_cnt;
      16'b0000000000100000: n5220 = delay_cnt;
      16'b0000000000010000: n5220 = delay_cnt;
      16'b0000000000001000: n5220 = delay_cnt;
      16'b0000000000000100: n5220 = delay_cnt;
      16'b0000000000000010: n5220 = n4629;
      16'b0000000000000001: n5220 = 23'b00000000000000000000000;
      default: n5220 = delay_cnt;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5222 = adc_idx;
      16'b0100000000000000: n5222 = adc_idx;
      16'b0010000000000000: n5222 = adc_idx;
      16'b0001000000000000: n5222 = adc_idx;
      16'b0000100000000000: n5222 = adc_idx;
      16'b0000010000000000: n5222 = adc_idx;
      16'b0000001000000000: n5222 = adc_idx;
      16'b0000000100000000: n5222 = n4830;
      16'b0000000010000000: n5222 = n4782;
      16'b0000000001000000: n5222 = adc_idx;
      16'b0000000000100000: n5222 = adc_idx;
      16'b0000000000010000: n5222 = adc_idx;
      16'b0000000000001000: n5222 = adc_idx;
      16'b0000000000000100: n5222 = adc_idx;
      16'b0000000000000010: n5222 = adc_idx;
      16'b0000000000000001: n5222 = 2'b00;
      default: n5222 = adc_idx;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5224 = reg_idx;
      16'b0100000000000000: n5224 = reg_idx;
      16'b0010000000000000: n5224 = reg_idx;
      16'b0001000000000000: n5224 = reg_idx;
      16'b0000100000000000: n5224 = reg_idx;
      16'b0000010000000000: n5224 = reg_idx;
      16'b0000001000000000: n5224 = reg_idx;
      16'b0000000100000000: n5224 = n4831;
      16'b0000000010000000: n5224 = n4789;
      16'b0000000001000000: n5224 = reg_idx;
      16'b0000000000100000: n5224 = reg_idx;
      16'b0000000000010000: n5224 = reg_idx;
      16'b0000000000001000: n5224 = reg_idx;
      16'b0000000000000100: n5224 = reg_idx;
      16'b0000000000000010: n5224 = reg_idx;
      16'b0000000000000001: n5224 = 4'b0000;
      default: n5224 = reg_idx;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5225 = vfy_idx;
      16'b0100000000000000: n5225 = vfy_idx;
      16'b0010000000000000: n5225 = vfy_idx;
      16'b0001000000000000: n5225 = n5135;
      16'b0000100000000000: n5225 = n5098;
      16'b0000010000000000: n5225 = vfy_idx;
      16'b0000001000000000: n5225 = vfy_idx;
      16'b0000000100000000: n5225 = n4832;
      16'b0000000010000000: n5225 = vfy_idx;
      16'b0000000001000000: n5225 = vfy_idx;
      16'b0000000000100000: n5225 = vfy_idx;
      16'b0000000000010000: n5225 = vfy_idx;
      16'b0000000000001000: n5225 = vfy_idx;
      16'b0000000000000100: n5225 = vfy_idx;
      16'b0000000000000010: n5225 = vfy_idx;
      16'b0000000000000001: n5225 = vfy_idx;
      default: n5225 = vfy_idx;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5226 = vfy_mask;
      16'b0100000000000000: n5226 = vfy_mask;
      16'b0010000000000000: n5226 = vfy_mask;
      16'b0001000000000000: n5226 = vfy_mask;
      16'b0000100000000000: n5226 = n5099;
      16'b0000010000000000: n5226 = vfy_mask;
      16'b0000001000000000: n5226 = vfy_mask;
      16'b0000000100000000: n5226 = vfy_mask;
      16'b0000000010000000: n5226 = vfy_mask;
      16'b0000000001000000: n5226 = vfy_mask;
      16'b0000000000100000: n5226 = vfy_mask;
      16'b0000000000010000: n5226 = vfy_mask;
      16'b0000000000001000: n5226 = vfy_mask;
      16'b0000000000000100: n5226 = vfy_mask;
      16'b0000000000000010: n5226 = vfy_mask;
      16'b0000000000000001: n5226 = vfy_mask;
      default: n5226 = vfy_mask;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5227 = cfg_ok_i;
      16'b0100000000000000: n5227 = cfg_ok_i;
      16'b0010000000000000: n5227 = cfg_ok_i;
      16'b0001000000000000: n5227 = cfg_ok_i;
      16'b0000100000000000: n5227 = n5100;
      16'b0000010000000000: n5227 = cfg_ok_i;
      16'b0000001000000000: n5227 = cfg_ok_i;
      16'b0000000100000000: n5227 = cfg_ok_i;
      16'b0000000010000000: n5227 = cfg_ok_i;
      16'b0000000001000000: n5227 = cfg_ok_i;
      16'b0000000000100000: n5227 = cfg_ok_i;
      16'b0000000000010000: n5227 = cfg_ok_i;
      16'b0000000000001000: n5227 = cfg_ok_i;
      16'b0000000000000100: n5227 = cfg_ok_i;
      16'b0000000000000010: n5227 = cfg_ok_i;
      16'b0000000000000001: n5227 = cfg_ok_i;
      default: n5227 = cfg_ok_i;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5229 = boot_done_i;
      16'b0100000000000000: n5229 = boot_done_i;
      16'b0010000000000000: n5229 = boot_done_i;
      16'b0001000000000000: n5229 = boot_done_i;
      16'b0000100000000000: n5229 = n5101;
      16'b0000010000000000: n5229 = boot_done_i;
      16'b0000001000000000: n5229 = boot_done_i;
      16'b0000000100000000: n5229 = boot_done_i;
      16'b0000000010000000: n5229 = boot_done_i;
      16'b0000000001000000: n5229 = boot_done_i;
      16'b0000000000100000: n5229 = boot_done_i;
      16'b0000000000010000: n5229 = boot_done_i;
      16'b0000000000001000: n5229 = boot_done_i;
      16'b0000000000000100: n5229 = boot_done_i;
      16'b0000000000000010: n5229 = boot_done_i;
      16'b0000000000000001: n5229 = 1'b0;
      default: n5229 = boot_done_i;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5230 = scan_addr;
      16'b0100000000000000: n5230 = scan_addr;
      16'b0010000000000000: n5230 = scan_addr;
      16'b0001000000000000: n5230 = scan_addr;
      16'b0000100000000000: n5230 = scan_addr;
      16'b0000010000000000: n5230 = scan_addr;
      16'b0000001000000000: n5230 = scan_addr;
      16'b0000000100000000: n5230 = scan_addr;
      16'b0000000010000000: n5230 = scan_addr;
      16'b0000000001000000: n5230 = scan_addr;
      16'b0000000000100000: n5230 = scan_addr;
      16'b0000000000010000: n5230 = n4691;
      16'b0000000000001000: n5230 = scan_addr;
      16'b0000000000000100: n5230 = scan_addr;
      16'b0000000000000010: n5230 = scan_addr;
      16'b0000000000000001: n5230 = scan_addr;
      default: n5230 = scan_addr;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5231 = found_cnt;
      16'b0100000000000000: n5231 = found_cnt;
      16'b0010000000000000: n5231 = found_cnt;
      16'b0001000000000000: n5231 = found_cnt;
      16'b0000100000000000: n5231 = found_cnt;
      16'b0000010000000000: n5231 = found_cnt;
      16'b0000001000000000: n5231 = found_cnt;
      16'b0000000100000000: n5231 = found_cnt;
      16'b0000000010000000: n5231 = found_cnt;
      16'b0000000001000000: n5231 = found_cnt;
      16'b0000000000100000: n5231 = found_cnt;
      16'b0000000000010000: n5231 = n4672;
      16'b0000000000001000: n5231 = found_cnt;
      16'b0000000000000100: n5231 = found_cnt;
      16'b0000000000000010: n5231 = found_cnt;
      16'b0000000000000001: n5231 = found_cnt;
      default: n5231 = found_cnt;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5233 = scanned;
      16'b0100000000000000: n5233 = scanned;
      16'b0010000000000000: n5233 = scanned;
      16'b0001000000000000: n5233 = scanned;
      16'b0000100000000000: n5233 = scanned;
      16'b0000010000000000: n5233 = scanned;
      16'b0000001000000000: n5233 = scanned;
      16'b0000000100000000: n5233 = scanned;
      16'b0000000010000000: n5233 = scanned;
      16'b0000000001000000: n5233 = scanned;
      16'b0000000000100000: n5233 = scanned;
      16'b0000000000010000: n5233 = n4688;
      16'b0000000000001000: n5233 = scanned;
      16'b0000000000000100: n5233 = scanned;
      16'b0000000000000010: n5233 = scanned;
      16'b0000000000000001: n5233 = scanned;
      default: n5233 = scanned;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5234 = try_cnt;
      16'b0100000000000000: n5234 = try_cnt;
      16'b0010000000000000: n5234 = try_cnt;
      16'b0001000000000000: n5234 = try_cnt;
      16'b0000100000000000: n5234 = n5102;
      16'b0000010000000000: n5234 = try_cnt;
      16'b0000001000000000: n5234 = try_cnt;
      16'b0000000100000000: n5234 = try_cnt;
      16'b0000000010000000: n5234 = try_cnt;
      16'b0000000001000000: n5234 = try_cnt;
      16'b0000000000100000: n5234 = try_cnt;
      16'b0000000000010000: n5234 = try_cnt;
      16'b0000000000001000: n5234 = try_cnt;
      16'b0000000000000100: n5234 = try_cnt;
      16'b0000000000000010: n5234 = try_cnt;
      16'b0000000000000001: n5234 = try_cnt;
      default: n5234 = try_cnt;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5235 = adr_mask;
      16'b0100000000000000: n5235 = adr_mask;
      16'b0010000000000000: n5235 = adr_mask;
      16'b0001000000000000: n5235 = adr_mask;
      16'b0000100000000000: n5235 = adr_mask;
      16'b0000010000000000: n5235 = adr_mask;
      16'b0000001000000000: n5235 = adr_mask;
      16'b0000000100000000: n5235 = adr_mask;
      16'b0000000010000000: n5235 = adr_mask;
      16'b0000000001000000: n5235 = adr_mask;
      16'b0000000000100000: n5235 = adr_mask;
      16'b0000000000010000: n5235 = n4675;
      16'b0000000000001000: n5235 = adr_mask;
      16'b0000000000000100: n5235 = adr_mask;
      16'b0000000000000010: n5235 = adr_mask;
      16'b0000000000000001: n5235 = adr_mask;
      default: n5235 = adr_mask;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5236 = scan_bad;
      16'b0100000000000000: n5236 = scan_bad;
      16'b0010000000000000: n5236 = scan_bad;
      16'b0001000000000000: n5236 = scan_bad;
      16'b0000100000000000: n5236 = scan_bad;
      16'b0000010000000000: n5236 = scan_bad;
      16'b0000001000000000: n5236 = scan_bad;
      16'b0000000100000000: n5236 = scan_bad;
      16'b0000000010000000: n5236 = scan_bad;
      16'b0000000001000000: n5236 = scan_bad;
      16'b0000000000100000: n5236 = scan_bad;
      16'b0000000000010000: n5236 = n4671;
      16'b0000000000001000: n5236 = scan_bad;
      16'b0000000000000100: n5236 = scan_bad;
      16'b0000000000000010: n5236 = scan_bad;
      16'b0000000000000001: n5236 = scan_bad;
      default: n5236 = scan_bad;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5237 = srst_pass;
      16'b0100000000000000: n5237 = srst_pass;
      16'b0010000000000000: n5237 = srst_pass;
      16'b0001000000000000: n5237 = srst_pass;
      16'b0000100000000000: n5237 = srst_pass;
      16'b0000010000000000: n5237 = srst_pass;
      16'b0000001000000000: n5237 = srst_pass;
      16'b0000000100000000: n5237 = n4833;
      16'b0000000010000000: n5237 = srst_pass;
      16'b0000000001000000: n5237 = srst_pass;
      16'b0000000000100000: n5237 = srst_pass;
      16'b0000000000010000: n5237 = srst_pass;
      16'b0000000000001000: n5237 = srst_pass;
      16'b0000000000000100: n5237 = srst_pass;
      16'b0000000000000010: n5237 = srst_pass;
      16'b0000000000000001: n5237 = srst_pass;
      default: n5237 = srst_pass;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5238 = settle_cnt;
      16'b0100000000000000: n5238 = settle_cnt;
      16'b0010000000000000: n5238 = settle_cnt;
      16'b0001000000000000: n5238 = settle_cnt;
      16'b0000100000000000: n5238 = settle_cnt;
      16'b0000010000000000: n5238 = settle_cnt;
      16'b0000001000000000: n5238 = settle_cnt;
      16'b0000000100000000: n5238 = n4834;
      16'b0000000010000000: n5238 = n4777;
      16'b0000000001000000: n5238 = settle_cnt;
      16'b0000000000100000: n5238 = settle_cnt;
      16'b0000000000010000: n5238 = settle_cnt;
      16'b0000000000001000: n5238 = settle_cnt;
      16'b0000000000000100: n5238 = settle_cnt;
      16'b0000000000000010: n5238 = settle_cnt;
      16'b0000000000000001: n5238 = settle_cnt;
      default: n5238 = settle_cnt;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5239 = pwup_pass;
      16'b0100000000000000: n5239 = pwup_pass;
      16'b0010000000000000: n5239 = pwup_pass;
      16'b0001000000000000: n5239 = pwup_pass;
      16'b0000100000000000: n5239 = pwup_pass;
      16'b0000010000000000: n5239 = pwup_pass;
      16'b0000001000000000: n5239 = pwup_pass;
      16'b0000000100000000: n5239 = n4835;
      16'b0000000010000000: n5239 = pwup_pass;
      16'b0000000001000000: n5239 = pwup_pass;
      16'b0000000000100000: n5239 = pwup_pass;
      16'b0000000000010000: n5239 = pwup_pass;
      16'b0000000000001000: n5239 = pwup_pass;
      16'b0000000000000100: n5239 = pwup_pass;
      16'b0000000000000010: n5239 = pwup_pass;
      16'b0000000000000001: n5239 = pwup_pass;
      default: n5239 = pwup_pass;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5240 = poll_cnt;
      16'b0100000000000000: n5240 = poll_cnt;
      16'b0010000000000000: n5240 = poll_cnt;
      16'b0001000000000000: n5240 = n5136;
      16'b0000100000000000: n5240 = poll_cnt;
      16'b0000010000000000: n5240 = poll_cnt;
      16'b0000001000000000: n5240 = poll_cnt;
      16'b0000000100000000: n5240 = poll_cnt;
      16'b0000000010000000: n5240 = poll_cnt;
      16'b0000000001000000: n5240 = poll_cnt;
      16'b0000000000100000: n5240 = poll_cnt;
      16'b0000000000010000: n5240 = poll_cnt;
      16'b0000000000001000: n5240 = poll_cnt;
      16'b0000000000000100: n5240 = poll_cnt;
      16'b0000000000000010: n5240 = poll_cnt;
      16'b0000000000000001: n5240 = poll_cnt;
      default: n5240 = poll_cnt;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5241 = poll_idx;
      16'b0100000000000000: n5241 = poll_idx;
      16'b0010000000000000: n5241 = poll_idx;
      16'b0001000000000000: n5241 = poll_idx;
      16'b0000100000000000: n5241 = n5082;
      16'b0000010000000000: n5241 = poll_idx;
      16'b0000001000000000: n5241 = poll_idx;
      16'b0000000100000000: n5241 = poll_idx;
      16'b0000000010000000: n5241 = poll_idx;
      16'b0000000001000000: n5241 = poll_idx;
      16'b0000000000100000: n5241 = poll_idx;
      16'b0000000000010000: n5241 = poll_idx;
      16'b0000000000001000: n5241 = poll_idx;
      16'b0000000000000100: n5241 = poll_idx;
      16'b0000000000000010: n5241 = poll_idx;
      16'b0000000000000001: n5241 = poll_idx;
      default: n5241 = poll_idx;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5242 = polling;
      16'b0100000000000000: n5242 = polling;
      16'b0010000000000000: n5242 = polling;
      16'b0001000000000000: n5242 = n5137;
      16'b0000100000000000: n5242 = n5084;
      16'b0000010000000000: n5242 = polling;
      16'b0000001000000000: n5242 = polling;
      16'b0000000100000000: n5242 = polling;
      16'b0000000010000000: n5242 = polling;
      16'b0000000001000000: n5242 = polling;
      16'b0000000000100000: n5242 = polling;
      16'b0000000000010000: n5242 = polling;
      16'b0000000000001000: n5242 = polling;
      16'b0000000000000100: n5242 = polling;
      16'b0000000000000010: n5242 = polling;
      16'b0000000000000001: n5242 = polling;
      default: n5242 = polling;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5243 = pll_mask;
      16'b0100000000000000: n5243 = pll_mask;
      16'b0010000000000000: n5243 = pll_mask;
      16'b0001000000000000: n5243 = pll_mask;
      16'b0000100000000000: n5243 = n5085;
      16'b0000010000000000: n5243 = pll_mask;
      16'b0000001000000000: n5243 = pll_mask;
      16'b0000000100000000: n5243 = pll_mask;
      16'b0000000010000000: n5243 = pll_mask;
      16'b0000000001000000: n5243 = pll_mask;
      16'b0000000000100000: n5243 = pll_mask;
      16'b0000000000010000: n5243 = pll_mask;
      16'b0000000000001000: n5243 = pll_mask;
      16'b0000000000000100: n5243 = pll_mask;
      16'b0000000000000010: n5243 = pll_mask;
      16'b0000000000000001: n5243 = pll_mask;
      default: n5243 = pll_mask;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5244 = poll_reg;
      16'b0100000000000000: n5244 = poll_reg;
      16'b0010000000000000: n5244 = poll_reg;
      16'b0001000000000000: n5244 = poll_reg;
      16'b0000100000000000: n5244 = n4966;
      16'b0000010000000000: n5244 = poll_reg;
      16'b0000001000000000: n5244 = poll_reg;
      16'b0000000100000000: n5244 = poll_reg;
      16'b0000000010000000: n5244 = poll_reg;
      16'b0000000001000000: n5244 = poll_reg;
      16'b0000000000100000: n5244 = poll_reg;
      16'b0000000000010000: n5244 = poll_reg;
      16'b0000000000001000: n5244 = poll_reg;
      16'b0000000000000100: n5244 = poll_reg;
      16'b0000000000000010: n5244 = poll_reg;
      16'b0000000000000001: n5244 = poll_reg;
      default: n5244 = poll_reg;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5245 = clip_ever;
      16'b0100000000000000: n5245 = clip_ever;
      16'b0010000000000000: n5245 = clip_ever;
      16'b0001000000000000: n5245 = clip_ever;
      16'b0000100000000000: n5245 = n4953;
      16'b0000010000000000: n5245 = clip_ever;
      16'b0000001000000000: n5245 = clip_ever;
      16'b0000000100000000: n5245 = clip_ever;
      16'b0000000010000000: n5245 = clip_ever;
      16'b0000000001000000: n5245 = clip_ever;
      16'b0000000000100000: n5245 = clip_ever;
      16'b0000000000010000: n5245 = clip_ever;
      16'b0000000000001000: n5245 = clip_ever;
      16'b0000000000000100: n5245 = clip_ever;
      16'b0000000000000010: n5245 = clip_ever;
      16'b0000000000000001: n5245 = clip_ever;
      default: n5245 = clip_ever;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5246 = cfg_bad;
      16'b0100000000000000: n5246 = cfg_bad;
      16'b0010000000000000: n5246 = cfg_bad;
      16'b0001000000000000: n5246 = cfg_bad;
      16'b0000100000000000: n5246 = n4954;
      16'b0000010000000000: n5246 = cfg_bad;
      16'b0000001000000000: n5246 = cfg_bad;
      16'b0000000100000000: n5246 = cfg_bad;
      16'b0000000010000000: n5246 = cfg_bad;
      16'b0000000001000000: n5246 = cfg_bad;
      16'b0000000000100000: n5246 = cfg_bad;
      16'b0000000000010000: n5246 = cfg_bad;
      16'b0000000000001000: n5246 = cfg_bad;
      16'b0000000000000100: n5246 = cfg_bad;
      16'b0000000000000010: n5246 = cfg_bad;
      16'b0000000000000001: n5246 = cfg_bad;
      default: n5246 = cfg_bad;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5247 = pll_lost;
      16'b0100000000000000: n5247 = pll_lost;
      16'b0010000000000000: n5247 = pll_lost;
      16'b0001000000000000: n5247 = pll_lost;
      16'b0000100000000000: n5247 = n4955;
      16'b0000010000000000: n5247 = pll_lost;
      16'b0000001000000000: n5247 = pll_lost;
      16'b0000000100000000: n5247 = pll_lost;
      16'b0000000010000000: n5247 = pll_lost;
      16'b0000000001000000: n5247 = pll_lost;
      16'b0000000000100000: n5247 = pll_lost;
      16'b0000000000010000: n5247 = pll_lost;
      16'b0000000000001000: n5247 = pll_lost;
      16'b0000000000000100: n5247 = pll_lost;
      16'b0000000000000010: n5247 = pll_lost;
      16'b0000000000000001: n5247 = pll_lost;
      default: n5247 = pll_lost;
    endcase
  /*# adau_sequencer.vhd:538:13 */
  always @*
    case (n5189)
      16'b1000000000000000: n5249 = ot_ever;
      16'b0100000000000000: n5249 = ot_ever;
      16'b0010000000000000: n5249 = ot_ever;
      16'b0001000000000000: n5249 = ot_ever;
      16'b0000100000000000: n5249 = n4957;
      16'b0000010000000000: n5249 = ot_ever;
      16'b0000001000000000: n5249 = ot_ever;
      16'b0000000100000000: n5249 = ot_ever;
      16'b0000000010000000: n5249 = ot_ever;
      16'b0000000001000000: n5249 = ot_ever;
      16'b0000000000100000: n5249 = ot_ever;
      16'b0000000000010000: n5249 = ot_ever;
      16'b0000000000001000: n5249 = ot_ever;
      16'b0000000000000100: n5249 = ot_ever;
      16'b0000000000000010: n5249 = ot_ever;
      16'b0000000000000001: n5249 = ot_ever;
      default: n5249 = ot_ever;
    endcase
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5375 <= 1'b0;
    else
      n5375 <= n5191;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5376 <= 1'b0;
    else
      n5376 <= n5198;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5377 <= 7'b0000000;
    else
      n5377 <= n5200;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5378 <= 8'b00000000;
    else
      n5378 <= n5201;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5379 <= 8'b00000000;
    else
      n5379 <= n5202;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5380 <= 1'b0;
    else
      n5380 <= n5205;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5381 <= 1'b0;
    else
      n5381 <= n5207;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5382 <= 1'b0;
    else
      n5382 <= n5208;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5383 <= 1'b0;
    else
      n5383 <= n5209;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5384 <= 8'b00000000;
    else
      n5384 <= n5210;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5385 <= 8'b00000000;
    else
      n5385 <= n5211;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5386 <= 4'b0000;
    else
      n5386 <= n5218;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5387 <= 23'b00000000000000000000000;
    else
      n5387 <= n5220;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5388 <= 2'b00;
    else
      n5388 <= n5222;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5389 <= 4'b0000;
    else
      n5389 <= n5224;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5390 <= 3'b000;
    else
      n5390 <= n5225;
  /*# adau_sequencer.vhd:109:12 */
  assign n5391 = ~n4613;
  /*# adau_sequencer.vhd:532:9 */
  assign n5392 = n5391 ? n5226 : vfy_mask;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk)
    n5393 <= n5392;
  initial
    n5393 = 6'b000000;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5394 <= 1'b0;
    else
      n5394 <= n5227;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5395 <= 1'b0;
    else
      n5395 <= n5229;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5396 <= 7'b0000000;
    else
      n5396 <= n5230;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5397 <= 8'b00000000;
    else
      n5397 <= n5231;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5398 <= 1'b0;
    else
      n5398 <= n5233;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5399 <= 4'b0000;
    else
      n5399 <= n5234;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5400 <= 4'b0000;
    else
      n5400 <= n5235;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5401 <= 1'b0;
    else
      n5401 <= n5236;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5402 <= 1'b1;
    else
      n5402 <= n5237;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5403 <= 21'b000000000000000000000;
    else
      n5403 <= n5238;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5404 <= 1'b0;
    else
      n5404 <= n5239;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5405 <= 25'b0000000000000000000000000;
    else
      n5405 <= n5240;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5406 <= 2'b00;
    else
      n5406 <= n5241;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5407 <= 1'b0;
    else
      n5407 <= n5242;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5408 <= 4'b0000;
    else
      n5408 <= n5243;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5409 <= 3'b000;
    else
      n5409 <= n5244;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5410 <= 4'b0000;
    else
      n5410 <= n5245;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5411 <= 4'b0000;
    else
      n5411 <= n5246;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5412 <= 4'b0000;
    else
      n5412 <= n5247;
  /*# adau_sequencer.vhd:532:9 */
  always @(posedge clk or posedge n4613)
    if (n4613)
      n5413 <= 4'b0000;
    else
      n5413 <= n5249;
  /*# adau_sequencer.vhd:616:51 */
  reg [15:0] n5414[11:0] ; // memory
  initial begin
    n5414[11] = 16'b0000000000000001;
    n5414[10] = 16'b0000110110100000;
    n5414[9] = 16'b0000110010100000;
    n5414[8] = 16'b0000101110100000;
    n5414[7] = 16'b0000101010100000;
    n5414[6] = 16'b0000010000111111;
    n5414[5] = 16'b0000100111111000;
    n5414[4] = 16'b0000100000110010;
    n5414[3] = 16'b0000011100010000;
    n5414[2] = 16'b0000011000001000;
    n5414[1] = 16'b0000010101011011;
    n5414[0] = 16'b0000000100000011;
    end
  assign n5416 = n5414[reg_idx];
  /*# adau_sequencer.vhd:616:51 */
  /*# adau_sequencer.vhd:676:68 */
  reg [7:0] n5417[3:0] ; // memory
  initial begin
    n5417[3] = 8'b01010100;
    n5417[2] = 8'b00010000;
    n5417[1] = 8'b01010100;
    n5417[0] = 8'b00010000;
    end
  assign n5419 = n5417[adc_idx];
  /*# adau_sequencer.vhd:676:68 */
  /*# adau_sequencer.vhd:678:68 */
  reg [7:0] n5420[3:0] ; // memory
  initial begin
    n5420[3] = 8'b01110110;
    n5420[2] = 8'b00110010;
    n5420[1] = 8'b01110110;
    n5420[0] = 8'b00110010;
    end
  assign n5422 = n5420[adc_idx];
  /*# adau_sequencer.vhd:678:68 */
  /*# adau_sequencer.vhd:776:72 */
  assign n5423 = n4865[95:8]; // extract
  /*# adau_sequencer.vhd:776:51 */
  assign n5425 = {40'bX, n5423};
  /*# adau_sequencer.vhd:776:51 */
  assign n5426 = n5425[n4863 * 16 +: 16]; //(Bmux)
  /*# adau_sequencer.vhd:776:72 */
  assign n5427 = n5426[7:0]; // extract
  /*# adau_sequencer.vhd:778:70 */
  assign n5428 = n4871[95:8]; // extract
  /*# adau_sequencer.vhd:778:50 */
  assign n5430 = {40'bX, n5428};
  /*# adau_sequencer.vhd:778:50 */
  assign n5431 = n5430[n4869 * 16 +: 16]; //(Bmux)
  /*# adau_sequencer.vhd:778:70 */
  assign n5432 = n5431[7:0]; // extract
  /*# adau_sequencer.vhd:808:41 */
  assign n5433 = poll_idx[1]; // extract
  /*# adau_sequencer.vhd:808:41 */
  assign n5434 = ~n5433;
  /*# adau_sequencer.vhd:808:41 */
  assign n5435 = poll_idx[0]; // extract
  /*# adau_sequencer.vhd:808:41 */
  assign n5436 = ~n5435;
  /*# adau_sequencer.vhd:808:41 */
  assign n5437 = n5434 & n5436;
  /*# adau_sequencer.vhd:808:41 */
  assign n5438 = n5434 & n5435;
  /*# adau_sequencer.vhd:808:41 */
  assign n5439 = n5433 & n5436;
  /*# adau_sequencer.vhd:808:41 */
  assign n5440 = n5433 & n5435;
  /*# adau_sequencer.vhd:808:41 */
  assign n5441 = pll_mask[0]; // extract
  /*# adau_sequencer.vhd:808:41 */
  assign n5442 = n5437 ? n4893 : n5441;
  /*# adau_sequencer.vhd:808:41 */
  assign n5443 = pll_mask[1]; // extract
  /*# adau_sequencer.vhd:808:41 */
  assign n5444 = n5438 ? n4893 : n5443;
  /*# adau_sequencer.vhd:808:41 */
  assign n5445 = pll_mask[2]; // extract
  /*# adau_sequencer.vhd:808:41 */
  assign n5446 = n5439 ? n4893 : n5445;
  /*# adau_sequencer.vhd:808:41 */
  assign n5447 = pll_mask[3]; // extract
  /*# adau_sequencer.vhd:808:41 */
  assign n5448 = n5440 ? n4893 : n5447;
  /*# adau_sequencer.vhd:808:41 */
  assign n5449 = {n5448, n5446, n5444, n5442};
  /*# adau_sequencer.vhd:810:45 */
  assign n5450 = poll_idx[1]; // extract
  /*# adau_sequencer.vhd:810:45 */
  assign n5451 = ~n5450;
  /*# adau_sequencer.vhd:810:45 */
  assign n5452 = poll_idx[0]; // extract
  /*# adau_sequencer.vhd:810:45 */
  assign n5453 = ~n5452;
  /*# adau_sequencer.vhd:810:45 */
  assign n5454 = n5451 & n5453;
  /*# adau_sequencer.vhd:810:45 */
  assign n5455 = n5451 & n5452;
  /*# adau_sequencer.vhd:810:45 */
  assign n5456 = n5450 & n5453;
  /*# adau_sequencer.vhd:810:45 */
  assign n5457 = n5450 & n5452;
  /*# adau_sequencer.vhd:810:45 */
  assign n5458 = pll_lost[0]; // extract
  /*# adau_sequencer.vhd:810:45 */
  assign n5459 = n5454 ? 1'b1 : n5458;
  /*# adau_sequencer.vhd:810:45 */
  assign n5460 = pll_lost[1]; // extract
  /*# adau_sequencer.vhd:810:45 */
  assign n5461 = n5455 ? 1'b1 : n5460;
  /*# adau_sequencer.vhd:810:45 */
  assign n5462 = pll_lost[2]; // extract
  /*# adau_sequencer.vhd:810:45 */
  assign n5463 = n5456 ? 1'b1 : n5462;
  /*# adau_sequencer.vhd:810:45 */
  assign n5464 = pll_lost[3]; // extract
  /*# adau_sequencer.vhd:810:45 */
  assign n5465 = n5457 ? 1'b1 : n5464;
  /*# adau_sequencer.vhd:810:45 */
  assign n5466 = {n5465, n5463, n5461, n5459};
  /*# adau_sequencer.vhd:815:45 */
  assign n5467 = poll_idx[1]; // extract
  /*# adau_sequencer.vhd:815:45 */
  assign n5468 = ~n5467;
  /*# adau_sequencer.vhd:815:45 */
  assign n5469 = poll_idx[0]; // extract
  /*# adau_sequencer.vhd:815:45 */
  assign n5470 = ~n5469;
  /*# adau_sequencer.vhd:815:45 */
  assign n5471 = n5468 & n5470;
  /*# adau_sequencer.vhd:815:45 */
  assign n5472 = n5468 & n5469;
  /*# adau_sequencer.vhd:815:45 */
  assign n5473 = n5467 & n5470;
  /*# adau_sequencer.vhd:815:45 */
  assign n5474 = n5467 & n5469;
  /*# adau_sequencer.vhd:815:45 */
  assign n5475 = ot_ever[0]; // extract
  /*# adau_sequencer.vhd:815:45 */
  assign n5476 = n5471 ? 1'b1 : n5475;
  /*# adau_sequencer.vhd:815:45 */
  assign n5477 = ot_ever[1]; // extract
  /*# adau_sequencer.vhd:815:45 */
  assign n5478 = n5472 ? 1'b1 : n5477;
  /*# adau_sequencer.vhd:815:45 */
  assign n5479 = ot_ever[2]; // extract
  /*# adau_sequencer.vhd:815:45 */
  assign n5480 = n5473 ? 1'b1 : n5479;
  /*# adau_sequencer.vhd:815:45 */
  assign n5481 = ot_ever[3]; // extract
  /*# adau_sequencer.vhd:815:45 */
  assign n5482 = n5474 ? 1'b1 : n5481;
  /*# adau_sequencer.vhd:815:45 */
  assign n5483 = {n5482, n5480, n5478, n5476};
  /*# adau_sequencer.vhd:819:45 */
  assign n5484 = poll_idx[1]; // extract
  /*# adau_sequencer.vhd:819:45 */
  assign n5485 = ~n5484;
  /*# adau_sequencer.vhd:819:45 */
  assign n5486 = poll_idx[0]; // extract
  /*# adau_sequencer.vhd:819:45 */
  assign n5487 = ~n5486;
  /*# adau_sequencer.vhd:819:45 */
  assign n5488 = n5485 & n5487;
  /*# adau_sequencer.vhd:819:45 */
  assign n5489 = n5485 & n5486;
  /*# adau_sequencer.vhd:819:45 */
  assign n5490 = n5484 & n5487;
  /*# adau_sequencer.vhd:819:45 */
  assign n5491 = n5484 & n5486;
  /*# adau_sequencer.vhd:819:45 */
  assign n5492 = clip_ever[0]; // extract
  /*# adau_sequencer.vhd:819:45 */
  assign n5493 = n5488 ? 1'b1 : n5492;
  /*# adau_sequencer.vhd:819:45 */
  assign n5494 = clip_ever[1]; // extract
  /*# adau_sequencer.vhd:819:45 */
  assign n5495 = n5489 ? 1'b1 : n5494;
  /*# adau_sequencer.vhd:819:45 */
  assign n5496 = clip_ever[2]; // extract
  /*# adau_sequencer.vhd:819:45 */
  assign n5497 = n5490 ? 1'b1 : n5496;
  /*# adau_sequencer.vhd:819:45 */
  assign n5498 = clip_ever[3]; // extract
  /*# adau_sequencer.vhd:819:45 */
  assign n5499 = n5491 ? 1'b1 : n5498;
  /*# adau_sequencer.vhd:819:45 */
  assign n5500 = {n5499, n5497, n5495, n5493};
  /*# adau_sequencer.vhd:823:57 */
  assign n5502 = {32'bX, 96'b000000010000000000001001000000000001100100000000000000000000000100000101010110110000011000001000};
  /*# adau_sequencer.vhd:823:57 */
  assign n5503 = n5502[n4929 * 16 +: 16]; //(Bmux)
  /*# adau_sequencer.vhd:823:78 */
  assign n5504 = n5503[7:0]; // extract
  /*# adau_sequencer.vhd:824:45 */
  assign n5505 = poll_idx[1]; // extract
  /*# adau_sequencer.vhd:824:45 */
  assign n5506 = ~n5505;
  /*# adau_sequencer.vhd:824:45 */
  assign n5507 = poll_idx[0]; // extract
  /*# adau_sequencer.vhd:824:45 */
  assign n5508 = ~n5507;
  /*# adau_sequencer.vhd:824:45 */
  assign n5509 = n5506 & n5508;
  /*# adau_sequencer.vhd:824:45 */
  assign n5510 = n5506 & n5507;
  /*# adau_sequencer.vhd:824:45 */
  assign n5511 = n5505 & n5508;
  /*# adau_sequencer.vhd:824:45 */
  assign n5512 = n5505 & n5507;
  /*# adau_sequencer.vhd:824:45 */
  assign n5513 = cfg_bad[0]; // extract
  /*# adau_sequencer.vhd:824:45 */
  assign n5514 = n5509 ? 1'b1 : n5513;
  /*# adau_sequencer.vhd:824:45 */
  assign n5515 = cfg_bad[1]; // extract
  /*# adau_sequencer.vhd:824:45 */
  assign n5516 = n5510 ? 1'b1 : n5515;
  /*# adau_sequencer.vhd:824:45 */
  assign n5517 = cfg_bad[2]; // extract
  /*# adau_sequencer.vhd:824:45 */
  assign n5518 = n5511 ? 1'b1 : n5517;
  /*# adau_sequencer.vhd:824:45 */
  assign n5519 = cfg_bad[3]; // extract
  /*# adau_sequencer.vhd:824:45 */
  assign n5520 = n5512 ? 1'b1 : n5519;
  /*# adau_sequencer.vhd:824:45 */
  assign n5521 = {n5520, n5518, n5516, n5514};
  /*# adau_sequencer.vhd:828:33 */
  assign n5522 = poll_idx[1]; // extract
  /*# adau_sequencer.vhd:828:33 */
  assign n5523 = ~n5522;
  /*# adau_sequencer.vhd:828:33 */
  assign n5524 = poll_idx[0]; // extract
  /*# adau_sequencer.vhd:828:33 */
  assign n5525 = ~n5524;
  /*# adau_sequencer.vhd:828:33 */
  assign n5526 = n5523 & n5525;
  /*# adau_sequencer.vhd:828:33 */
  assign n5527 = n5523 & n5524;
  /*# adau_sequencer.vhd:828:33 */
  assign n5528 = n5522 & n5525;
  /*# adau_sequencer.vhd:828:33 */
  assign n5529 = n5522 & n5524;
  /*# adau_sequencer.vhd:828:33 */
  assign n5530 = pll_mask[0]; // extract
  /*# adau_sequencer.vhd:828:33 */
  assign n5531 = n5526 ? 1'b0 : n5530;
  /*# adau_sequencer.vhd:828:33 */
  assign n5532 = pll_mask[1]; // extract
  /*# adau_sequencer.vhd:828:33 */
  assign n5533 = n5527 ? 1'b0 : n5532;
  /*# adau_sequencer.vhd:828:33 */
  assign n5534 = pll_mask[2]; // extract
  /*# adau_sequencer.vhd:828:33 */
  assign n5535 = n5528 ? 1'b0 : n5534;
  /*# adau_sequencer.vhd:828:33 */
  assign n5536 = pll_mask[3]; // extract
  /*# adau_sequencer.vhd:828:33 */
  assign n5537 = n5529 ? 1'b0 : n5536;
  /*# adau_sequencer.vhd:828:33 */
  assign n5538 = {n5537, n5535, n5533, n5531};
  /*# adau_sequencer.vhd:860:62 */
  assign n5540 = {32'bX, 96'b000000000000000100000001000000110000010000111111000001010101101100000110000010000000100111111000};
  /*# adau_sequencer.vhd:860:62 */
  assign n5541 = n5540[n4996 * 16 +: 16]; //(Bmux)
  /*# adau_sequencer.vhd:860:82 */
  assign n5542 = n5541[7:0]; // extract
  /*# adau_sequencer.vhd:861:37 */
  assign n5543 = vfy_idx[2]; // extract
  /*# adau_sequencer.vhd:861:37 */
  assign n5544 = ~n5543;
  /*# adau_sequencer.vhd:861:37 */
  assign n5545 = vfy_idx[1]; // extract
  /*# adau_sequencer.vhd:861:37 */
  assign n5546 = ~n5545;
  /*# adau_sequencer.vhd:861:37 */
  assign n5547 = n5544 & n5546;
  /*# adau_sequencer.vhd:861:37 */
  assign n5548 = n5544 & n5545;
  /*# adau_sequencer.vhd:861:37 */
  assign n5549 = n5543 & n5546;
  /*# adau_sequencer.vhd:861:37 */
  assign n5550 = vfy_idx[0]; // extract
  /*# adau_sequencer.vhd:861:37 */
  assign n5551 = ~n5550;
  /*# adau_sequencer.vhd:861:37 */
  assign n5552 = n5547 & n5551;
  /*# adau_sequencer.vhd:861:37 */
  assign n5553 = n5547 & n5550;
  /*# adau_sequencer.vhd:861:37 */
  assign n5554 = n5548 & n5551;
  /*# adau_sequencer.vhd:861:37 */
  assign n5555 = n5548 & n5550;
  /*# adau_sequencer.vhd:861:37 */
  assign n5556 = n5549 & n5551;
  /*# adau_sequencer.vhd:861:37 */
  assign n5557 = n5549 & n5550;
  /*# adau_sequencer.vhd:861:37 */
  assign n5558 = vfy_mask[0]; // extract
  /*# adau_sequencer.vhd:861:37 */
  assign n5559 = n5552 ? 1'b1 : n5558;
  /*# adau_sequencer.vhd:861:37 */
  assign n5560 = vfy_mask[1]; // extract
  /*# adau_sequencer.vhd:861:37 */
  assign n5561 = n5553 ? 1'b1 : n5560;
  /*# adau_sequencer.vhd:861:37 */
  assign n5562 = vfy_mask[2]; // extract
  /*# adau_sequencer.vhd:861:37 */
  assign n5563 = n5554 ? 1'b1 : n5562;
  /*# adau_sequencer.vhd:861:37 */
  assign n5564 = vfy_mask[3]; // extract
  /*# adau_sequencer.vhd:861:37 */
  assign n5565 = n5555 ? 1'b1 : n5564;
  /*# adau_sequencer.vhd:861:37 */
  assign n5566 = vfy_mask[4]; // extract
  /*# adau_sequencer.vhd:861:37 */
  assign n5567 = n5556 ? 1'b1 : n5566;
  /*# adau_sequencer.vhd:861:37 */
  assign n5568 = vfy_mask[5]; // extract
  /*# adau_sequencer.vhd:861:37 */
  assign n5569 = n5557 ? 1'b1 : n5568;
  /*# adau_sequencer.vhd:861:37 */
  assign n5570 = {n5569, n5567, n5565, n5563, n5561, n5559};
endmodule
