// DO NOT EDIT. Regenerate with synth/convert_vhdl.sh; see notes/conversion.md.
// Generated from legacy/rtl/crc32.vhd,
// by `ghdl --synth --std=08 --latches --out=verilog top_system`, which converts
// the whole hierarchy in one pass so the top's generic values are applied.
// Source: UATR_TDM commit c1fc108c68fad7cef11b884a3e889c5dd4281cc6, vendored in legacy/rtl.
// GHDL 6.0.0 (mcode). Module names are the VHDL entity names; GHDL's
// architecture/generic suffixes are stripped.

module crc32
  (input  clk,
   input  rst,
   input  en,
   input  [7:0] data_in,
   output [31:0] crc_out);
  reg [31:0] crc_reg;
  wire [31:0] n4802;
  wire n4808;
  wire n4809;
  wire [1:0] n4810;
  wire n4811;
  wire [2:0] n4812;
  wire n4813;
  wire [3:0] n4814;
  wire n4815;
  wire [4:0] n4816;
  wire n4817;
  wire [5:0] n4818;
  wire n4819;
  wire [6:0] n4820;
  wire n4821;
  wire [7:0] n4822;
  wire n4823;
  wire n4824;
  wire n4825;
  wire n4826;
  wire n4827;
  wire n4828;
  wire n4829;
  wire n4830;
  wire n4831;
  wire n4832;
  wire n4833;
  wire n4834;
  wire n4835;
  wire n4836;
  wire n4837;
  wire n4838;
  wire n4839;
  wire n4840;
  wire n4841;
  wire n4842;
  wire n4843;
  wire n4844;
  wire n4845;
  wire n4846;
  wire n4847;
  wire n4848;
  wire n4849;
  wire n4850;
  wire n4851;
  wire n4852;
  wire n4853;
  wire n4854;
  wire n4855;
  wire n4856;
  wire n4857;
  wire n4858;
  wire n4859;
  wire n4860;
  wire n4861;
  wire n4862;
  wire n4863;
  wire n4864;
  wire n4865;
  wire n4866;
  wire n4867;
  wire n4868;
  wire n4869;
  wire n4870;
  wire n4871;
  wire n4872;
  wire n4873;
  wire n4874;
  wire n4875;
  wire n4876;
  wire n4877;
  wire n4878;
  wire n4879;
  wire n4880;
  wire n4881;
  wire n4882;
  wire n4883;
  wire n4884;
  wire n4885;
  wire n4886;
  wire n4887;
  wire n4888;
  wire n4889;
  wire n4890;
  wire n4891;
  wire n4892;
  wire n4893;
  wire n4894;
  wire n4895;
  wire n4896;
  wire n4897;
  wire n4898;
  wire n4899;
  wire n4900;
  wire n4901;
  wire n4902;
  wire n4903;
  wire n4904;
  wire n4905;
  wire n4906;
  wire n4907;
  wire n4908;
  wire n4909;
  wire n4910;
  wire n4911;
  wire n4912;
  wire n4913;
  wire n4914;
  wire n4915;
  wire n4916;
  wire n4917;
  wire n4918;
  wire n4919;
  wire n4920;
  wire n4921;
  wire n4922;
  wire n4923;
  wire n4924;
  wire n4925;
  wire n4926;
  wire n4927;
  wire n4928;
  wire n4929;
  wire n4930;
  wire n4931;
  wire n4932;
  wire n4933;
  wire n4934;
  wire n4935;
  wire n4936;
  wire n4937;
  wire n4938;
  wire n4939;
  wire n4940;
  wire n4941;
  wire n4942;
  wire n4943;
  wire n4944;
  wire n4945;
  wire n4946;
  wire n4947;
  wire n4948;
  wire n4949;
  wire n4950;
  wire n4951;
  wire n4952;
  wire n4953;
  wire n4954;
  wire n4955;
  wire n4956;
  wire n4957;
  wire n4958;
  wire n4959;
  wire n4960;
  wire n4961;
  wire n4962;
  wire n4963;
  wire n4964;
  wire n4965;
  wire n4966;
  wire n4967;
  wire n4968;
  wire n4969;
  wire n4970;
  wire n4971;
  wire n4972;
  wire n4973;
  wire n4974;
  wire n4975;
  wire n4976;
  wire n4977;
  wire n4978;
  wire n4979;
  wire n4980;
  wire n4981;
  wire n4982;
  wire n4983;
  wire n4984;
  wire n4985;
  wire n4986;
  wire n4987;
  wire n4988;
  wire n4989;
  wire n4990;
  wire n4991;
  wire n4992;
  wire n4993;
  wire n4994;
  wire n4995;
  wire n4996;
  wire n4997;
  wire n4998;
  wire n4999;
  wire n5000;
  wire n5001;
  wire n5002;
  wire n5003;
  wire n5004;
  wire n5005;
  wire n5006;
  wire n5007;
  wire n5008;
  wire n5009;
  wire n5010;
  wire n5011;
  wire n5012;
  wire n5013;
  wire n5014;
  wire n5015;
  wire n5016;
  wire n5017;
  wire n5018;
  wire n5019;
  wire n5020;
  wire n5021;
  wire n5022;
  wire n5023;
  wire n5024;
  wire n5025;
  wire n5026;
  wire n5027;
  wire n5028;
  wire n5029;
  wire n5030;
  wire n5031;
  wire n5032;
  wire n5033;
  wire n5034;
  wire n5035;
  wire n5036;
  wire n5037;
  wire n5038;
  wire n5039;
  wire n5040;
  wire n5041;
  wire n5042;
  wire n5043;
  wire n5044;
  wire n5045;
  wire n5046;
  wire n5047;
  wire n5048;
  wire n5049;
  wire n5050;
  wire n5051;
  wire n5052;
  wire n5053;
  wire n5054;
  wire n5055;
  wire n5056;
  wire n5057;
  wire n5058;
  wire n5059;
  wire n5060;
  wire n5061;
  wire n5062;
  wire n5063;
  wire n5064;
  wire n5065;
  wire n5066;
  wire n5067;
  wire n5068;
  wire n5069;
  wire n5070;
  wire n5071;
  wire n5072;
  wire n5073;
  wire n5074;
  wire n5075;
  wire n5076;
  wire n5077;
  wire n5078;
  wire n5079;
  wire n5080;
  wire n5081;
  wire n5082;
  wire n5083;
  wire n5084;
  wire n5085;
  wire n5086;
  wire n5087;
  wire n5088;
  wire n5089;
  wire n5090;
  wire n5091;
  wire n5092;
  wire n5093;
  wire n5094;
  wire n5095;
  wire n5096;
  wire n5097;
  wire n5098;
  wire n5099;
  wire n5100;
  wire n5101;
  wire n5102;
  wire n5103;
  wire n5104;
  wire n5105;
  wire n5106;
  wire n5107;
  wire n5108;
  wire n5109;
  wire n5110;
  wire n5111;
  wire n5112;
  wire n5113;
  wire n5114;
  wire n5115;
  wire n5116;
  wire n5117;
  wire n5118;
  wire n5119;
  wire n5120;
  wire n5121;
  wire n5122;
  wire n5123;
  wire n5124;
  wire n5125;
  wire n5126;
  wire n5127;
  wire n5128;
  wire n5129;
  wire n5130;
  wire n5131;
  wire n5132;
  wire n5133;
  wire n5134;
  wire n5135;
  wire n5136;
  wire n5137;
  wire n5138;
  wire n5139;
  wire n5140;
  wire n5141;
  wire n5142;
  wire n5143;
  wire n5144;
  wire n5145;
  wire n5146;
  wire n5147;
  wire n5148;
  wire n5149;
  wire n5150;
  wire n5151;
  wire n5152;
  wire n5153;
  wire n5154;
  wire n5155;
  wire n5156;
  wire n5157;
  wire n5158;
  wire n5159;
  wire n5160;
  wire n5161;
  wire n5162;
  wire n5163;
  wire n5164;
  wire n5165;
  wire n5166;
  wire n5167;
  wire n5168;
  wire n5169;
  wire n5170;
  wire n5171;
  wire n5172;
  wire n5173;
  wire n5174;
  wire n5175;
  wire n5176;
  wire n5177;
  wire n5178;
  wire n5179;
  wire n5180;
  wire n5181;
  wire n5182;
  wire n5183;
  wire n5184;
  wire n5185;
  wire n5186;
  wire n5187;
  wire n5188;
  wire n5189;
  wire n5190;
  wire n5191;
  wire n5192;
  wire n5193;
  wire n5194;
  wire n5195;
  wire n5196;
  wire n5197;
  wire n5198;
  wire n5199;
  wire n5200;
  wire n5201;
  wire n5202;
  wire n5203;
  wire n5204;
  wire n5205;
  wire n5206;
  wire n5207;
  wire n5208;
  wire n5209;
  wire n5210;
  wire n5211;
  wire n5212;
  wire n5213;
  wire n5214;
  wire n5215;
  wire n5216;
  wire n5217;
  wire n5218;
  wire n5219;
  wire n5220;
  wire n5221;
  wire n5222;
  wire n5223;
  wire n5224;
  wire n5225;
  wire n5226;
  wire n5227;
  wire n5228;
  wire n5229;
  wire n5230;
  wire n5231;
  wire n5232;
  wire n5233;
  wire n5234;
  wire n5235;
  wire n5236;
  wire n5237;
  wire n5238;
  wire n5239;
  wire n5240;
  wire n5241;
  wire n5242;
  wire n5243;
  wire n5244;
  wire n5245;
  wire n5246;
  wire n5247;
  wire n5248;
  wire n5249;
  wire n5250;
  wire n5251;
  wire n5252;
  wire n5253;
  wire n5254;
  wire n5255;
  wire n5256;
  wire n5257;
  wire n5258;
  wire n5259;
  wire n5260;
  wire n5261;
  wire n5262;
  wire n5263;
  wire n5264;
  wire n5265;
  wire n5266;
  wire n5267;
  wire n5268;
  wire n5269;
  wire n5270;
  wire n5271;
  wire n5272;
  wire n5273;
  wire n5274;
  wire n5275;
  wire n5276;
  wire n5277;
  wire n5278;
  wire n5279;
  wire n5280;
  wire n5281;
  wire n5282;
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
  wire [31:0] n5295;
  wire [31:0] n5307;
  reg [31:0] n5308;
  assign crc_out = n4802; //(module output)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:15:12 */
  always @*
    crc_reg = n5308; // (isignal)
  initial
    crc_reg = 32'b11111111111111111111111111111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:18:16 */
  assign n4802 = ~crc_reg;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:30:29 */
  assign n4808 = data_in[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:30:42 */
  assign n4809 = data_in[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:30:33 */
  assign n4810 = {n4808, n4809};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:30:55 */
  assign n4811 = data_in[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:30:46 */
  assign n4812 = {n4810, n4811};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:30:68 */
  assign n4813 = data_in[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:30:59 */
  assign n4814 = {n4812, n4813};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:31:29 */
  assign n4815 = data_in[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:30:72 */
  assign n4816 = {n4814, n4815};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:31:42 */
  assign n4817 = data_in[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:31:33 */
  assign n4818 = {n4816, n4817};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:31:55 */
  assign n4819 = data_in[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:31:46 */
  assign n4820 = {n4818, n4819};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:31:68 */
  assign n4821 = data_in[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:31:59 */
  assign n4822 = {n4820, n4821};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:34:32 */
  assign n4823 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:34:42 */
  assign n4824 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:34:37 */
  assign n4825 = n4823 ^ n4824;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:34:52 */
  assign n4826 = n4822[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:34:47 */
  assign n4827 = n4825 ^ n4826;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:34:61 */
  assign n4828 = n4822[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:34:56 */
  assign n4829 = n4827 ^ n4828;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:32 */
  assign n4830 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:42 */
  assign n4831 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:37 */
  assign n4832 = n4830 ^ n4831;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:52 */
  assign n4833 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:47 */
  assign n4834 = n4832 ^ n4833;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:62 */
  assign n4835 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:57 */
  assign n4836 = n4834 ^ n4835;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:72 */
  assign n4837 = n4822[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:67 */
  assign n4838 = n4836 ^ n4837;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:81 */
  assign n4839 = n4822[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:76 */
  assign n4840 = n4838 ^ n4839;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:90 */
  assign n4841 = n4822[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:85 */
  assign n4842 = n4840 ^ n4841;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:99 */
  assign n4843 = n4822[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:94 */
  assign n4844 = n4842 ^ n4843;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:32 */
  assign n4845 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:42 */
  assign n4846 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:37 */
  assign n4847 = n4845 ^ n4846;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:52 */
  assign n4848 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:47 */
  assign n4849 = n4847 ^ n4848;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:62 */
  assign n4850 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:57 */
  assign n4851 = n4849 ^ n4850;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:72 */
  assign n4852 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:67 */
  assign n4853 = n4851 ^ n4852;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:82 */
  assign n4854 = n4822[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:77 */
  assign n4855 = n4853 ^ n4854;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:91 */
  assign n4856 = n4822[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:86 */
  assign n4857 = n4855 ^ n4856;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:100 */
  assign n4858 = n4822[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:95 */
  assign n4859 = n4857 ^ n4858;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:109 */
  assign n4860 = n4822[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:104 */
  assign n4861 = n4859 ^ n4860;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:118 */
  assign n4862 = n4822[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:113 */
  assign n4863 = n4861 ^ n4862;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:32 */
  assign n4864 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:42 */
  assign n4865 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:37 */
  assign n4866 = n4864 ^ n4865;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:52 */
  assign n4867 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:47 */
  assign n4868 = n4866 ^ n4867;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:62 */
  assign n4869 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:57 */
  assign n4870 = n4868 ^ n4869;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:72 */
  assign n4871 = n4822[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:67 */
  assign n4872 = n4870 ^ n4871;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:81 */
  assign n4873 = n4822[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:76 */
  assign n4874 = n4872 ^ n4873;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:90 */
  assign n4875 = n4822[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:85 */
  assign n4876 = n4874 ^ n4875;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:99 */
  assign n4877 = n4822[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:94 */
  assign n4878 = n4876 ^ n4877;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:32 */
  assign n4879 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:42 */
  assign n4880 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:37 */
  assign n4881 = n4879 ^ n4880;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:52 */
  assign n4882 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:47 */
  assign n4883 = n4881 ^ n4882;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:62 */
  assign n4884 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:57 */
  assign n4885 = n4883 ^ n4884;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:72 */
  assign n4886 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:67 */
  assign n4887 = n4885 ^ n4886;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:82 */
  assign n4888 = n4822[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:77 */
  assign n4889 = n4887 ^ n4888;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:91 */
  assign n4890 = n4822[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:86 */
  assign n4891 = n4889 ^ n4890;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:100 */
  assign n4892 = n4822[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:95 */
  assign n4893 = n4891 ^ n4892;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:109 */
  assign n4894 = n4822[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:104 */
  assign n4895 = n4893 ^ n4894;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:118 */
  assign n4896 = n4822[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:113 */
  assign n4897 = n4895 ^ n4896;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:32 */
  assign n4898 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:42 */
  assign n4899 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:37 */
  assign n4900 = n4898 ^ n4899;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:52 */
  assign n4901 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:47 */
  assign n4902 = n4900 ^ n4901;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:62 */
  assign n4903 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:57 */
  assign n4904 = n4902 ^ n4903;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:72 */
  assign n4905 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:67 */
  assign n4906 = n4904 ^ n4905;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:82 */
  assign n4907 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:77 */
  assign n4908 = n4906 ^ n4907;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:92 */
  assign n4909 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:87 */
  assign n4910 = n4908 ^ n4909;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:102 */
  assign n4911 = n4822[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:97 */
  assign n4912 = n4910 ^ n4911;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:111 */
  assign n4913 = n4822[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:106 */
  assign n4914 = n4912 ^ n4913;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:120 */
  assign n4915 = n4822[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:115 */
  assign n4916 = n4914 ^ n4915;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:129 */
  assign n4917 = n4822[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:124 */
  assign n4918 = n4916 ^ n4917;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:138 */
  assign n4919 = n4822[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:133 */
  assign n4920 = n4918 ^ n4919;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:147 */
  assign n4921 = n4822[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:142 */
  assign n4922 = n4920 ^ n4921;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:156 */
  assign n4923 = n4822[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:151 */
  assign n4924 = n4922 ^ n4923;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:32 */
  assign n4925 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:42 */
  assign n4926 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:37 */
  assign n4927 = n4925 ^ n4926;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:52 */
  assign n4928 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:47 */
  assign n4929 = n4927 ^ n4928;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:62 */
  assign n4930 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:57 */
  assign n4931 = n4929 ^ n4930;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:72 */
  assign n4932 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:67 */
  assign n4933 = n4931 ^ n4932;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:82 */
  assign n4934 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:77 */
  assign n4935 = n4933 ^ n4934;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:92 */
  assign n4936 = n4822[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:87 */
  assign n4937 = n4935 ^ n4936;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:101 */
  assign n4938 = n4822[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:96 */
  assign n4939 = n4937 ^ n4938;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:110 */
  assign n4940 = n4822[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:105 */
  assign n4941 = n4939 ^ n4940;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:119 */
  assign n4942 = n4822[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:114 */
  assign n4943 = n4941 ^ n4942;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:128 */
  assign n4944 = n4822[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:123 */
  assign n4945 = n4943 ^ n4944;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:137 */
  assign n4946 = n4822[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:132 */
  assign n4947 = n4945 ^ n4946;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:32 */
  assign n4948 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:42 */
  assign n4949 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:37 */
  assign n4950 = n4948 ^ n4949;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:52 */
  assign n4951 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:47 */
  assign n4952 = n4950 ^ n4951;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:62 */
  assign n4953 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:57 */
  assign n4954 = n4952 ^ n4953;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:72 */
  assign n4955 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:67 */
  assign n4956 = n4954 ^ n4955;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:82 */
  assign n4957 = n4822[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:77 */
  assign n4958 = n4956 ^ n4957;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:91 */
  assign n4959 = n4822[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:86 */
  assign n4960 = n4958 ^ n4959;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:100 */
  assign n4961 = n4822[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:95 */
  assign n4962 = n4960 ^ n4961;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:109 */
  assign n4963 = n4822[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:104 */
  assign n4964 = n4962 ^ n4963;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:118 */
  assign n4965 = n4822[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:113 */
  assign n4966 = n4964 ^ n4965;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:32 */
  assign n4967 = crc_reg[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:41 */
  assign n4968 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:36 */
  assign n4969 = n4967 ^ n4968;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:51 */
  assign n4970 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:46 */
  assign n4971 = n4969 ^ n4970;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:61 */
  assign n4972 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:56 */
  assign n4973 = n4971 ^ n4972;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:71 */
  assign n4974 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:66 */
  assign n4975 = n4973 ^ n4974;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:81 */
  assign n4976 = n4822[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:76 */
  assign n4977 = n4975 ^ n4976;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:90 */
  assign n4978 = n4822[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:85 */
  assign n4979 = n4977 ^ n4978;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:99 */
  assign n4980 = n4822[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:94 */
  assign n4981 = n4979 ^ n4980;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:108 */
  assign n4982 = n4822[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:103 */
  assign n4983 = n4981 ^ n4982;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:32 */
  assign n4984 = crc_reg[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:41 */
  assign n4985 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:36 */
  assign n4986 = n4984 ^ n4985;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:51 */
  assign n4987 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:46 */
  assign n4988 = n4986 ^ n4987;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:61 */
  assign n4989 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:56 */
  assign n4990 = n4988 ^ n4989;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:71 */
  assign n4991 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:66 */
  assign n4992 = n4990 ^ n4991;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:81 */
  assign n4993 = n4822[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:76 */
  assign n4994 = n4992 ^ n4993;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:90 */
  assign n4995 = n4822[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:85 */
  assign n4996 = n4994 ^ n4995;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:99 */
  assign n4997 = n4822[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:94 */
  assign n4998 = n4996 ^ n4997;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:108 */
  assign n4999 = n4822[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:103 */
  assign n5000 = n4998 ^ n4999;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:33 */
  assign n5001 = crc_reg[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:42 */
  assign n5002 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:37 */
  assign n5003 = n5001 ^ n5002;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:52 */
  assign n5004 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:47 */
  assign n5005 = n5003 ^ n5004;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:62 */
  assign n5006 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:57 */
  assign n5007 = n5005 ^ n5006;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:72 */
  assign n5008 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:67 */
  assign n5009 = n5007 ^ n5008;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:82 */
  assign n5010 = n4822[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:77 */
  assign n5011 = n5009 ^ n5010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:91 */
  assign n5012 = n4822[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:86 */
  assign n5013 = n5011 ^ n5012;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:100 */
  assign n5014 = n4822[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:95 */
  assign n5015 = n5013 ^ n5014;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:109 */
  assign n5016 = n4822[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:104 */
  assign n5017 = n5015 ^ n5016;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:33 */
  assign n5018 = crc_reg[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:42 */
  assign n5019 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:37 */
  assign n5020 = n5018 ^ n5019;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:52 */
  assign n5021 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:47 */
  assign n5022 = n5020 ^ n5021;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:62 */
  assign n5023 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:57 */
  assign n5024 = n5022 ^ n5023;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:72 */
  assign n5025 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:67 */
  assign n5026 = n5024 ^ n5025;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:82 */
  assign n5027 = n4822[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:77 */
  assign n5028 = n5026 ^ n5027;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:91 */
  assign n5029 = n4822[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:86 */
  assign n5030 = n5028 ^ n5029;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:100 */
  assign n5031 = n4822[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:95 */
  assign n5032 = n5030 ^ n5031;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:109 */
  assign n5033 = n4822[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:104 */
  assign n5034 = n5032 ^ n5033;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:33 */
  assign n5035 = crc_reg[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:42 */
  assign n5036 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:37 */
  assign n5037 = n5035 ^ n5036;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:52 */
  assign n5038 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:47 */
  assign n5039 = n5037 ^ n5038;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:62 */
  assign n5040 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:57 */
  assign n5041 = n5039 ^ n5040;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:72 */
  assign n5042 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:67 */
  assign n5043 = n5041 ^ n5042;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:82 */
  assign n5044 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:77 */
  assign n5045 = n5043 ^ n5044;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:92 */
  assign n5046 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:87 */
  assign n5047 = n5045 ^ n5046;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:102 */
  assign n5048 = n4822[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:97 */
  assign n5049 = n5047 ^ n5048;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:111 */
  assign n5050 = n4822[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:106 */
  assign n5051 = n5049 ^ n5050;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:120 */
  assign n5052 = n4822[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:115 */
  assign n5053 = n5051 ^ n5052;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:129 */
  assign n5054 = n4822[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:124 */
  assign n5055 = n5053 ^ n5054;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:138 */
  assign n5056 = n4822[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:133 */
  assign n5057 = n5055 ^ n5056;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:147 */
  assign n5058 = n4822[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:142 */
  assign n5059 = n5057 ^ n5058;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:33 */
  assign n5060 = crc_reg[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:42 */
  assign n5061 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:37 */
  assign n5062 = n5060 ^ n5061;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:52 */
  assign n5063 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:47 */
  assign n5064 = n5062 ^ n5063;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:62 */
  assign n5065 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:57 */
  assign n5066 = n5064 ^ n5065;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:72 */
  assign n5067 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:67 */
  assign n5068 = n5066 ^ n5067;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:82 */
  assign n5069 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:77 */
  assign n5070 = n5068 ^ n5069;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:92 */
  assign n5071 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:87 */
  assign n5072 = n5070 ^ n5071;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:102 */
  assign n5073 = n4822[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:97 */
  assign n5074 = n5072 ^ n5073;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:111 */
  assign n5075 = n4822[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:106 */
  assign n5076 = n5074 ^ n5075;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:120 */
  assign n5077 = n4822[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:115 */
  assign n5078 = n5076 ^ n5077;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:129 */
  assign n5079 = n4822[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:124 */
  assign n5080 = n5078 ^ n5079;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:138 */
  assign n5081 = n4822[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:133 */
  assign n5082 = n5080 ^ n5081;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:147 */
  assign n5083 = n4822[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:142 */
  assign n5084 = n5082 ^ n5083;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:33 */
  assign n5085 = crc_reg[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:42 */
  assign n5086 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:37 */
  assign n5087 = n5085 ^ n5086;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:52 */
  assign n5088 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:47 */
  assign n5089 = n5087 ^ n5088;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:62 */
  assign n5090 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:57 */
  assign n5091 = n5089 ^ n5090;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:72 */
  assign n5092 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:67 */
  assign n5093 = n5091 ^ n5092;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:82 */
  assign n5094 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:77 */
  assign n5095 = n5093 ^ n5094;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:92 */
  assign n5096 = n4822[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:87 */
  assign n5097 = n5095 ^ n5096;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:101 */
  assign n5098 = n4822[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:96 */
  assign n5099 = n5097 ^ n5098;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:110 */
  assign n5100 = n4822[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:105 */
  assign n5101 = n5099 ^ n5100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:119 */
  assign n5102 = n4822[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:114 */
  assign n5103 = n5101 ^ n5102;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:128 */
  assign n5104 = n4822[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:123 */
  assign n5105 = n5103 ^ n5104;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:33 */
  assign n5106 = crc_reg[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:42 */
  assign n5107 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:37 */
  assign n5108 = n5106 ^ n5107;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:52 */
  assign n5109 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:47 */
  assign n5110 = n5108 ^ n5109;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:62 */
  assign n5111 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:57 */
  assign n5112 = n5110 ^ n5111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:72 */
  assign n5113 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:67 */
  assign n5114 = n5112 ^ n5113;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:82 */
  assign n5115 = n4822[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:77 */
  assign n5116 = n5114 ^ n5115;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:91 */
  assign n5117 = n4822[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:86 */
  assign n5118 = n5116 ^ n5117;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:100 */
  assign n5119 = n4822[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:95 */
  assign n5120 = n5118 ^ n5119;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:109 */
  assign n5121 = n4822[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:104 */
  assign n5122 = n5120 ^ n5121;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:33 */
  assign n5123 = crc_reg[8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:42 */
  assign n5124 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:37 */
  assign n5125 = n5123 ^ n5124;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:52 */
  assign n5126 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:47 */
  assign n5127 = n5125 ^ n5126;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:62 */
  assign n5128 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:57 */
  assign n5129 = n5127 ^ n5128;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:72 */
  assign n5130 = n4822[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:67 */
  assign n5131 = n5129 ^ n5130;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:81 */
  assign n5132 = n4822[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:76 */
  assign n5133 = n5131 ^ n5132;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:90 */
  assign n5134 = n4822[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:85 */
  assign n5135 = n5133 ^ n5134;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:33 */
  assign n5136 = crc_reg[9]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:42 */
  assign n5137 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:37 */
  assign n5138 = n5136 ^ n5137;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:52 */
  assign n5139 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:47 */
  assign n5140 = n5138 ^ n5139;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:62 */
  assign n5141 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:57 */
  assign n5142 = n5140 ^ n5141;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:72 */
  assign n5143 = n4822[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:67 */
  assign n5144 = n5142 ^ n5143;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:81 */
  assign n5145 = n4822[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:76 */
  assign n5146 = n5144 ^ n5145;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:90 */
  assign n5147 = n4822[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:85 */
  assign n5148 = n5146 ^ n5147;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:33 */
  assign n5149 = crc_reg[10]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:43 */
  assign n5150 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:38 */
  assign n5151 = n5149 ^ n5150;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:53 */
  assign n5152 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:48 */
  assign n5153 = n5151 ^ n5152;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:63 */
  assign n5154 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:58 */
  assign n5155 = n5153 ^ n5154;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:73 */
  assign n5156 = n4822[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:68 */
  assign n5157 = n5155 ^ n5156;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:82 */
  assign n5158 = n4822[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:77 */
  assign n5159 = n5157 ^ n5158;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:91 */
  assign n5160 = n4822[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:86 */
  assign n5161 = n5159 ^ n5160;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:53:33 */
  assign n5162 = crc_reg[11]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:53:43 */
  assign n5163 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:53:38 */
  assign n5164 = n5162 ^ n5163;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:53:53 */
  assign n5165 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:53:48 */
  assign n5166 = n5164 ^ n5165;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:53:63 */
  assign n5167 = n4822[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:53:58 */
  assign n5168 = n5166 ^ n5167;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:53:72 */
  assign n5169 = n4822[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:53:67 */
  assign n5170 = n5168 ^ n5169;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:54:33 */
  assign n5171 = crc_reg[12]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:54:43 */
  assign n5172 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:54:38 */
  assign n5173 = n5171 ^ n5172;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:54:53 */
  assign n5174 = n4822[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:54:48 */
  assign n5175 = n5173 ^ n5174;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:55:33 */
  assign n5176 = crc_reg[13]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:55:43 */
  assign n5177 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:55:38 */
  assign n5178 = n5176 ^ n5177;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:55:53 */
  assign n5179 = n4822[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:55:48 */
  assign n5180 = n5178 ^ n5179;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:56:33 */
  assign n5181 = crc_reg[14]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:56:43 */
  assign n5182 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:56:38 */
  assign n5183 = n5181 ^ n5182;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:56:53 */
  assign n5184 = n4822[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:56:48 */
  assign n5185 = n5183 ^ n5184;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:33 */
  assign n5186 = crc_reg[15]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:43 */
  assign n5187 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:38 */
  assign n5188 = n5186 ^ n5187;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:53 */
  assign n5189 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:48 */
  assign n5190 = n5188 ^ n5189;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:63 */
  assign n5191 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:58 */
  assign n5192 = n5190 ^ n5191;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:73 */
  assign n5193 = n4822[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:68 */
  assign n5194 = n5192 ^ n5193;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:82 */
  assign n5195 = n4822[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:77 */
  assign n5196 = n5194 ^ n5195;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:91 */
  assign n5197 = n4822[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:86 */
  assign n5198 = n5196 ^ n5197;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:33 */
  assign n5199 = crc_reg[16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:43 */
  assign n5200 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:38 */
  assign n5201 = n5199 ^ n5200;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:53 */
  assign n5202 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:48 */
  assign n5203 = n5201 ^ n5202;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:63 */
  assign n5204 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:58 */
  assign n5205 = n5203 ^ n5204;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:73 */
  assign n5206 = n4822[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:68 */
  assign n5207 = n5205 ^ n5206;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:82 */
  assign n5208 = n4822[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:77 */
  assign n5209 = n5207 ^ n5208;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:91 */
  assign n5210 = n4822[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:86 */
  assign n5211 = n5209 ^ n5210;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:59:33 */
  assign n5212 = crc_reg[17]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:59:43 */
  assign n5213 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:59:38 */
  assign n5214 = n5212 ^ n5213;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:59:53 */
  assign n5215 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:59:48 */
  assign n5216 = n5214 ^ n5215;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:59:63 */
  assign n5217 = n4822[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:59:58 */
  assign n5218 = n5216 ^ n5217;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:59:72 */
  assign n5219 = n4822[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:59:67 */
  assign n5220 = n5218 ^ n5219;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:33 */
  assign n5221 = crc_reg[18]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:43 */
  assign n5222 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:38 */
  assign n5223 = n5221 ^ n5222;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:53 */
  assign n5224 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:48 */
  assign n5225 = n5223 ^ n5224;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:63 */
  assign n5226 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:58 */
  assign n5227 = n5225 ^ n5226;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:73 */
  assign n5228 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:68 */
  assign n5229 = n5227 ^ n5228;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:83 */
  assign n5230 = n4822[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:78 */
  assign n5231 = n5229 ^ n5230;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:92 */
  assign n5232 = n4822[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:87 */
  assign n5233 = n5231 ^ n5232;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:101 */
  assign n5234 = n4822[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:96 */
  assign n5235 = n5233 ^ n5234;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:110 */
  assign n5236 = n4822[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:105 */
  assign n5237 = n5235 ^ n5236;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:33 */
  assign n5238 = crc_reg[19]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:43 */
  assign n5239 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:38 */
  assign n5240 = n5238 ^ n5239;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:53 */
  assign n5241 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:48 */
  assign n5242 = n5240 ^ n5241;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:63 */
  assign n5243 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:58 */
  assign n5244 = n5242 ^ n5243;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:73 */
  assign n5245 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:68 */
  assign n5246 = n5244 ^ n5245;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:83 */
  assign n5247 = n4822[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:78 */
  assign n5248 = n5246 ^ n5247;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:92 */
  assign n5249 = n4822[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:87 */
  assign n5250 = n5248 ^ n5249;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:101 */
  assign n5251 = n4822[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:96 */
  assign n5252 = n5250 ^ n5251;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:110 */
  assign n5253 = n4822[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:105 */
  assign n5254 = n5252 ^ n5253;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:33 */
  assign n5255 = crc_reg[20]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:43 */
  assign n5256 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:38 */
  assign n5257 = n5255 ^ n5256;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:53 */
  assign n5258 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:48 */
  assign n5259 = n5257 ^ n5258;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:63 */
  assign n5260 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:58 */
  assign n5261 = n5259 ^ n5260;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:73 */
  assign n5262 = n4822[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:68 */
  assign n5263 = n5261 ^ n5262;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:82 */
  assign n5264 = n4822[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:77 */
  assign n5265 = n5263 ^ n5264;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:91 */
  assign n5266 = n4822[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:86 */
  assign n5267 = n5265 ^ n5266;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:33 */
  assign n5268 = crc_reg[21]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:43 */
  assign n5269 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:38 */
  assign n5270 = n5268 ^ n5269;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:53 */
  assign n5271 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:48 */
  assign n5272 = n5270 ^ n5271;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:63 */
  assign n5273 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:58 */
  assign n5274 = n5272 ^ n5273;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:73 */
  assign n5275 = n4822[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:68 */
  assign n5276 = n5274 ^ n5275;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:82 */
  assign n5277 = n4822[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:77 */
  assign n5278 = n5276 ^ n5277;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:91 */
  assign n5279 = n4822[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:86 */
  assign n5280 = n5278 ^ n5279;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:64:33 */
  assign n5281 = crc_reg[22]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:64:43 */
  assign n5282 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:64:38 */
  assign n5283 = n5281 ^ n5282;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:64:53 */
  assign n5284 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:64:48 */
  assign n5285 = n5283 ^ n5284;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:64:63 */
  assign n5286 = n4822[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:64:58 */
  assign n5287 = n5285 ^ n5286;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:64:72 */
  assign n5288 = n4822[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:64:67 */
  assign n5289 = n5287 ^ n5288;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:65:33 */
  assign n5290 = crc_reg[23]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:65:43 */
  assign n5291 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:65:38 */
  assign n5292 = n5290 ^ n5291;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:65:53 */
  assign n5293 = n4822[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:65:48 */
  assign n5294 = n5292 ^ n5293;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:27:13 */
  assign n5295 = {n5294, n5289, n5280, n5267, n5254, n5237, n5220, n5211, n5198, n5185, n5180, n5175, n5170, n5161, n5148, n5135, n5122, n5105, n5084, n5059, n5034, n5017, n5000, n4983, n4966, n4947, n4924, n4897, n4878, n4863, n4844, n4829};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:26:9 */
  assign n5307 = en ? n5295 : crc_reg;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:26:9 */
  always @(posedge clk or posedge rst)
    if (rst)
      n5308 <= 32'b11111111111111111111111111111111;
    else
      n5308 <= n5307;
endmodule
