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
  wire [31:0] n5784;
  wire n5790;
  wire n5791;
  wire [1:0] n5792;
  wire n5793;
  wire [2:0] n5794;
  wire n5795;
  wire [3:0] n5796;
  wire n5797;
  wire [4:0] n5798;
  wire n5799;
  wire [5:0] n5800;
  wire n5801;
  wire [6:0] n5802;
  wire n5803;
  wire [7:0] n5804;
  wire n5805;
  wire n5806;
  wire n5807;
  wire n5808;
  wire n5809;
  wire n5810;
  wire n5811;
  wire n5812;
  wire n5813;
  wire n5814;
  wire n5815;
  wire n5816;
  wire n5817;
  wire n5818;
  wire n5819;
  wire n5820;
  wire n5821;
  wire n5822;
  wire n5823;
  wire n5824;
  wire n5825;
  wire n5826;
  wire n5827;
  wire n5828;
  wire n5829;
  wire n5830;
  wire n5831;
  wire n5832;
  wire n5833;
  wire n5834;
  wire n5835;
  wire n5836;
  wire n5837;
  wire n5838;
  wire n5839;
  wire n5840;
  wire n5841;
  wire n5842;
  wire n5843;
  wire n5844;
  wire n5845;
  wire n5846;
  wire n5847;
  wire n5848;
  wire n5849;
  wire n5850;
  wire n5851;
  wire n5852;
  wire n5853;
  wire n5854;
  wire n5855;
  wire n5856;
  wire n5857;
  wire n5858;
  wire n5859;
  wire n5860;
  wire n5861;
  wire n5862;
  wire n5863;
  wire n5864;
  wire n5865;
  wire n5866;
  wire n5867;
  wire n5868;
  wire n5869;
  wire n5870;
  wire n5871;
  wire n5872;
  wire n5873;
  wire n5874;
  wire n5875;
  wire n5876;
  wire n5877;
  wire n5878;
  wire n5879;
  wire n5880;
  wire n5881;
  wire n5882;
  wire n5883;
  wire n5884;
  wire n5885;
  wire n5886;
  wire n5887;
  wire n5888;
  wire n5889;
  wire n5890;
  wire n5891;
  wire n5892;
  wire n5893;
  wire n5894;
  wire n5895;
  wire n5896;
  wire n5897;
  wire n5898;
  wire n5899;
  wire n5900;
  wire n5901;
  wire n5902;
  wire n5903;
  wire n5904;
  wire n5905;
  wire n5906;
  wire n5907;
  wire n5908;
  wire n5909;
  wire n5910;
  wire n5911;
  wire n5912;
  wire n5913;
  wire n5914;
  wire n5915;
  wire n5916;
  wire n5917;
  wire n5918;
  wire n5919;
  wire n5920;
  wire n5921;
  wire n5922;
  wire n5923;
  wire n5924;
  wire n5925;
  wire n5926;
  wire n5927;
  wire n5928;
  wire n5929;
  wire n5930;
  wire n5931;
  wire n5932;
  wire n5933;
  wire n5934;
  wire n5935;
  wire n5936;
  wire n5937;
  wire n5938;
  wire n5939;
  wire n5940;
  wire n5941;
  wire n5942;
  wire n5943;
  wire n5944;
  wire n5945;
  wire n5946;
  wire n5947;
  wire n5948;
  wire n5949;
  wire n5950;
  wire n5951;
  wire n5952;
  wire n5953;
  wire n5954;
  wire n5955;
  wire n5956;
  wire n5957;
  wire n5958;
  wire n5959;
  wire n5960;
  wire n5961;
  wire n5962;
  wire n5963;
  wire n5964;
  wire n5965;
  wire n5966;
  wire n5967;
  wire n5968;
  wire n5969;
  wire n5970;
  wire n5971;
  wire n5972;
  wire n5973;
  wire n5974;
  wire n5975;
  wire n5976;
  wire n5977;
  wire n5978;
  wire n5979;
  wire n5980;
  wire n5981;
  wire n5982;
  wire n5983;
  wire n5984;
  wire n5985;
  wire n5986;
  wire n5987;
  wire n5988;
  wire n5989;
  wire n5990;
  wire n5991;
  wire n5992;
  wire n5993;
  wire n5994;
  wire n5995;
  wire n5996;
  wire n5997;
  wire n5998;
  wire n5999;
  wire n6000;
  wire n6001;
  wire n6002;
  wire n6003;
  wire n6004;
  wire n6005;
  wire n6006;
  wire n6007;
  wire n6008;
  wire n6009;
  wire n6010;
  wire n6011;
  wire n6012;
  wire n6013;
  wire n6014;
  wire n6015;
  wire n6016;
  wire n6017;
  wire n6018;
  wire n6019;
  wire n6020;
  wire n6021;
  wire n6022;
  wire n6023;
  wire n6024;
  wire n6025;
  wire n6026;
  wire n6027;
  wire n6028;
  wire n6029;
  wire n6030;
  wire n6031;
  wire n6032;
  wire n6033;
  wire n6034;
  wire n6035;
  wire n6036;
  wire n6037;
  wire n6038;
  wire n6039;
  wire n6040;
  wire n6041;
  wire n6042;
  wire n6043;
  wire n6044;
  wire n6045;
  wire n6046;
  wire n6047;
  wire n6048;
  wire n6049;
  wire n6050;
  wire n6051;
  wire n6052;
  wire n6053;
  wire n6054;
  wire n6055;
  wire n6056;
  wire n6057;
  wire n6058;
  wire n6059;
  wire n6060;
  wire n6061;
  wire n6062;
  wire n6063;
  wire n6064;
  wire n6065;
  wire n6066;
  wire n6067;
  wire n6068;
  wire n6069;
  wire n6070;
  wire n6071;
  wire n6072;
  wire n6073;
  wire n6074;
  wire n6075;
  wire n6076;
  wire n6077;
  wire n6078;
  wire n6079;
  wire n6080;
  wire n6081;
  wire n6082;
  wire n6083;
  wire n6084;
  wire n6085;
  wire n6086;
  wire n6087;
  wire n6088;
  wire n6089;
  wire n6090;
  wire n6091;
  wire n6092;
  wire n6093;
  wire n6094;
  wire n6095;
  wire n6096;
  wire n6097;
  wire n6098;
  wire n6099;
  wire n6100;
  wire n6101;
  wire n6102;
  wire n6103;
  wire n6104;
  wire n6105;
  wire n6106;
  wire n6107;
  wire n6108;
  wire n6109;
  wire n6110;
  wire n6111;
  wire n6112;
  wire n6113;
  wire n6114;
  wire n6115;
  wire n6116;
  wire n6117;
  wire n6118;
  wire n6119;
  wire n6120;
  wire n6121;
  wire n6122;
  wire n6123;
  wire n6124;
  wire n6125;
  wire n6126;
  wire n6127;
  wire n6128;
  wire n6129;
  wire n6130;
  wire n6131;
  wire n6132;
  wire n6133;
  wire n6134;
  wire n6135;
  wire n6136;
  wire n6137;
  wire n6138;
  wire n6139;
  wire n6140;
  wire n6141;
  wire n6142;
  wire n6143;
  wire n6144;
  wire n6145;
  wire n6146;
  wire n6147;
  wire n6148;
  wire n6149;
  wire n6150;
  wire n6151;
  wire n6152;
  wire n6153;
  wire n6154;
  wire n6155;
  wire n6156;
  wire n6157;
  wire n6158;
  wire n6159;
  wire n6160;
  wire n6161;
  wire n6162;
  wire n6163;
  wire n6164;
  wire n6165;
  wire n6166;
  wire n6167;
  wire n6168;
  wire n6169;
  wire n6170;
  wire n6171;
  wire n6172;
  wire n6173;
  wire n6174;
  wire n6175;
  wire n6176;
  wire n6177;
  wire n6178;
  wire n6179;
  wire n6180;
  wire n6181;
  wire n6182;
  wire n6183;
  wire n6184;
  wire n6185;
  wire n6186;
  wire n6187;
  wire n6188;
  wire n6189;
  wire n6190;
  wire n6191;
  wire n6192;
  wire n6193;
  wire n6194;
  wire n6195;
  wire n6196;
  wire n6197;
  wire n6198;
  wire n6199;
  wire n6200;
  wire n6201;
  wire n6202;
  wire n6203;
  wire n6204;
  wire n6205;
  wire n6206;
  wire n6207;
  wire n6208;
  wire n6209;
  wire n6210;
  wire n6211;
  wire n6212;
  wire n6213;
  wire n6214;
  wire n6215;
  wire n6216;
  wire n6217;
  wire n6218;
  wire n6219;
  wire n6220;
  wire n6221;
  wire n6222;
  wire n6223;
  wire n6224;
  wire n6225;
  wire n6226;
  wire n6227;
  wire n6228;
  wire n6229;
  wire n6230;
  wire n6231;
  wire n6232;
  wire n6233;
  wire n6234;
  wire n6235;
  wire n6236;
  wire n6237;
  wire n6238;
  wire n6239;
  wire n6240;
  wire n6241;
  wire n6242;
  wire n6243;
  wire n6244;
  wire n6245;
  wire n6246;
  wire n6247;
  wire n6248;
  wire n6249;
  wire n6250;
  wire n6251;
  wire n6252;
  wire n6253;
  wire n6254;
  wire n6255;
  wire n6256;
  wire n6257;
  wire n6258;
  wire n6259;
  wire n6260;
  wire n6261;
  wire n6262;
  wire n6263;
  wire n6264;
  wire n6265;
  wire n6266;
  wire n6267;
  wire n6268;
  wire n6269;
  wire n6270;
  wire n6271;
  wire n6272;
  wire n6273;
  wire n6274;
  wire n6275;
  wire n6276;
  wire [31:0] n6277;
  wire [31:0] n6289;
  reg [31:0] n6290;
  assign crc_out = n5784; //(module output)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:15:12 */
  always @*
    crc_reg = n6290; // (isignal)
  initial
    crc_reg = 32'b11111111111111111111111111111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:18:16 */
  assign n5784 = ~crc_reg;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:30:29 */
  assign n5790 = data_in[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:30:42 */
  assign n5791 = data_in[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:30:33 */
  assign n5792 = {n5790, n5791};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:30:55 */
  assign n5793 = data_in[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:30:46 */
  assign n5794 = {n5792, n5793};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:30:68 */
  assign n5795 = data_in[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:30:59 */
  assign n5796 = {n5794, n5795};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:31:29 */
  assign n5797 = data_in[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:30:72 */
  assign n5798 = {n5796, n5797};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:31:42 */
  assign n5799 = data_in[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:31:33 */
  assign n5800 = {n5798, n5799};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:31:55 */
  assign n5801 = data_in[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:31:46 */
  assign n5802 = {n5800, n5801};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:31:68 */
  assign n5803 = data_in[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:31:59 */
  assign n5804 = {n5802, n5803};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:34:32 */
  assign n5805 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:34:42 */
  assign n5806 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:34:37 */
  assign n5807 = n5805 ^ n5806;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:34:52 */
  assign n5808 = n5804[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:34:47 */
  assign n5809 = n5807 ^ n5808;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:34:61 */
  assign n5810 = n5804[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:34:56 */
  assign n5811 = n5809 ^ n5810;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:32 */
  assign n5812 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:42 */
  assign n5813 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:37 */
  assign n5814 = n5812 ^ n5813;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:52 */
  assign n5815 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:47 */
  assign n5816 = n5814 ^ n5815;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:62 */
  assign n5817 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:57 */
  assign n5818 = n5816 ^ n5817;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:72 */
  assign n5819 = n5804[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:67 */
  assign n5820 = n5818 ^ n5819;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:81 */
  assign n5821 = n5804[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:76 */
  assign n5822 = n5820 ^ n5821;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:90 */
  assign n5823 = n5804[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:85 */
  assign n5824 = n5822 ^ n5823;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:99 */
  assign n5825 = n5804[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:94 */
  assign n5826 = n5824 ^ n5825;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:32 */
  assign n5827 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:42 */
  assign n5828 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:37 */
  assign n5829 = n5827 ^ n5828;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:52 */
  assign n5830 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:47 */
  assign n5831 = n5829 ^ n5830;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:62 */
  assign n5832 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:57 */
  assign n5833 = n5831 ^ n5832;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:72 */
  assign n5834 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:67 */
  assign n5835 = n5833 ^ n5834;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:82 */
  assign n5836 = n5804[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:77 */
  assign n5837 = n5835 ^ n5836;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:91 */
  assign n5838 = n5804[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:86 */
  assign n5839 = n5837 ^ n5838;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:100 */
  assign n5840 = n5804[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:95 */
  assign n5841 = n5839 ^ n5840;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:109 */
  assign n5842 = n5804[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:104 */
  assign n5843 = n5841 ^ n5842;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:118 */
  assign n5844 = n5804[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:113 */
  assign n5845 = n5843 ^ n5844;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:32 */
  assign n5846 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:42 */
  assign n5847 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:37 */
  assign n5848 = n5846 ^ n5847;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:52 */
  assign n5849 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:47 */
  assign n5850 = n5848 ^ n5849;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:62 */
  assign n5851 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:57 */
  assign n5852 = n5850 ^ n5851;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:72 */
  assign n5853 = n5804[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:67 */
  assign n5854 = n5852 ^ n5853;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:81 */
  assign n5855 = n5804[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:76 */
  assign n5856 = n5854 ^ n5855;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:90 */
  assign n5857 = n5804[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:85 */
  assign n5858 = n5856 ^ n5857;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:99 */
  assign n5859 = n5804[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:94 */
  assign n5860 = n5858 ^ n5859;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:32 */
  assign n5861 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:42 */
  assign n5862 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:37 */
  assign n5863 = n5861 ^ n5862;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:52 */
  assign n5864 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:47 */
  assign n5865 = n5863 ^ n5864;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:62 */
  assign n5866 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:57 */
  assign n5867 = n5865 ^ n5866;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:72 */
  assign n5868 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:67 */
  assign n5869 = n5867 ^ n5868;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:82 */
  assign n5870 = n5804[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:77 */
  assign n5871 = n5869 ^ n5870;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:91 */
  assign n5872 = n5804[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:86 */
  assign n5873 = n5871 ^ n5872;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:100 */
  assign n5874 = n5804[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:95 */
  assign n5875 = n5873 ^ n5874;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:109 */
  assign n5876 = n5804[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:104 */
  assign n5877 = n5875 ^ n5876;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:118 */
  assign n5878 = n5804[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:113 */
  assign n5879 = n5877 ^ n5878;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:32 */
  assign n5880 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:42 */
  assign n5881 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:37 */
  assign n5882 = n5880 ^ n5881;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:52 */
  assign n5883 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:47 */
  assign n5884 = n5882 ^ n5883;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:62 */
  assign n5885 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:57 */
  assign n5886 = n5884 ^ n5885;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:72 */
  assign n5887 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:67 */
  assign n5888 = n5886 ^ n5887;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:82 */
  assign n5889 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:77 */
  assign n5890 = n5888 ^ n5889;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:92 */
  assign n5891 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:87 */
  assign n5892 = n5890 ^ n5891;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:102 */
  assign n5893 = n5804[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:97 */
  assign n5894 = n5892 ^ n5893;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:111 */
  assign n5895 = n5804[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:106 */
  assign n5896 = n5894 ^ n5895;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:120 */
  assign n5897 = n5804[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:115 */
  assign n5898 = n5896 ^ n5897;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:129 */
  assign n5899 = n5804[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:124 */
  assign n5900 = n5898 ^ n5899;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:138 */
  assign n5901 = n5804[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:133 */
  assign n5902 = n5900 ^ n5901;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:147 */
  assign n5903 = n5804[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:142 */
  assign n5904 = n5902 ^ n5903;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:156 */
  assign n5905 = n5804[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:151 */
  assign n5906 = n5904 ^ n5905;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:32 */
  assign n5907 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:42 */
  assign n5908 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:37 */
  assign n5909 = n5907 ^ n5908;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:52 */
  assign n5910 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:47 */
  assign n5911 = n5909 ^ n5910;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:62 */
  assign n5912 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:57 */
  assign n5913 = n5911 ^ n5912;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:72 */
  assign n5914 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:67 */
  assign n5915 = n5913 ^ n5914;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:82 */
  assign n5916 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:77 */
  assign n5917 = n5915 ^ n5916;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:92 */
  assign n5918 = n5804[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:87 */
  assign n5919 = n5917 ^ n5918;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:101 */
  assign n5920 = n5804[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:96 */
  assign n5921 = n5919 ^ n5920;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:110 */
  assign n5922 = n5804[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:105 */
  assign n5923 = n5921 ^ n5922;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:119 */
  assign n5924 = n5804[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:114 */
  assign n5925 = n5923 ^ n5924;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:128 */
  assign n5926 = n5804[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:123 */
  assign n5927 = n5925 ^ n5926;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:137 */
  assign n5928 = n5804[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:132 */
  assign n5929 = n5927 ^ n5928;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:32 */
  assign n5930 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:42 */
  assign n5931 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:37 */
  assign n5932 = n5930 ^ n5931;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:52 */
  assign n5933 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:47 */
  assign n5934 = n5932 ^ n5933;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:62 */
  assign n5935 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:57 */
  assign n5936 = n5934 ^ n5935;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:72 */
  assign n5937 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:67 */
  assign n5938 = n5936 ^ n5937;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:82 */
  assign n5939 = n5804[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:77 */
  assign n5940 = n5938 ^ n5939;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:91 */
  assign n5941 = n5804[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:86 */
  assign n5942 = n5940 ^ n5941;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:100 */
  assign n5943 = n5804[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:95 */
  assign n5944 = n5942 ^ n5943;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:109 */
  assign n5945 = n5804[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:104 */
  assign n5946 = n5944 ^ n5945;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:118 */
  assign n5947 = n5804[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:113 */
  assign n5948 = n5946 ^ n5947;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:32 */
  assign n5949 = crc_reg[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:41 */
  assign n5950 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:36 */
  assign n5951 = n5949 ^ n5950;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:51 */
  assign n5952 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:46 */
  assign n5953 = n5951 ^ n5952;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:61 */
  assign n5954 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:56 */
  assign n5955 = n5953 ^ n5954;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:71 */
  assign n5956 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:66 */
  assign n5957 = n5955 ^ n5956;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:81 */
  assign n5958 = n5804[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:76 */
  assign n5959 = n5957 ^ n5958;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:90 */
  assign n5960 = n5804[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:85 */
  assign n5961 = n5959 ^ n5960;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:99 */
  assign n5962 = n5804[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:94 */
  assign n5963 = n5961 ^ n5962;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:108 */
  assign n5964 = n5804[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:103 */
  assign n5965 = n5963 ^ n5964;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:32 */
  assign n5966 = crc_reg[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:41 */
  assign n5967 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:36 */
  assign n5968 = n5966 ^ n5967;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:51 */
  assign n5969 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:46 */
  assign n5970 = n5968 ^ n5969;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:61 */
  assign n5971 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:56 */
  assign n5972 = n5970 ^ n5971;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:71 */
  assign n5973 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:66 */
  assign n5974 = n5972 ^ n5973;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:81 */
  assign n5975 = n5804[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:76 */
  assign n5976 = n5974 ^ n5975;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:90 */
  assign n5977 = n5804[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:85 */
  assign n5978 = n5976 ^ n5977;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:99 */
  assign n5979 = n5804[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:94 */
  assign n5980 = n5978 ^ n5979;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:108 */
  assign n5981 = n5804[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:103 */
  assign n5982 = n5980 ^ n5981;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:33 */
  assign n5983 = crc_reg[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:42 */
  assign n5984 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:37 */
  assign n5985 = n5983 ^ n5984;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:52 */
  assign n5986 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:47 */
  assign n5987 = n5985 ^ n5986;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:62 */
  assign n5988 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:57 */
  assign n5989 = n5987 ^ n5988;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:72 */
  assign n5990 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:67 */
  assign n5991 = n5989 ^ n5990;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:82 */
  assign n5992 = n5804[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:77 */
  assign n5993 = n5991 ^ n5992;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:91 */
  assign n5994 = n5804[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:86 */
  assign n5995 = n5993 ^ n5994;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:100 */
  assign n5996 = n5804[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:95 */
  assign n5997 = n5995 ^ n5996;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:109 */
  assign n5998 = n5804[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:104 */
  assign n5999 = n5997 ^ n5998;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:33 */
  assign n6000 = crc_reg[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:42 */
  assign n6001 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:37 */
  assign n6002 = n6000 ^ n6001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:52 */
  assign n6003 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:47 */
  assign n6004 = n6002 ^ n6003;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:62 */
  assign n6005 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:57 */
  assign n6006 = n6004 ^ n6005;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:72 */
  assign n6007 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:67 */
  assign n6008 = n6006 ^ n6007;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:82 */
  assign n6009 = n5804[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:77 */
  assign n6010 = n6008 ^ n6009;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:91 */
  assign n6011 = n5804[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:86 */
  assign n6012 = n6010 ^ n6011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:100 */
  assign n6013 = n5804[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:95 */
  assign n6014 = n6012 ^ n6013;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:109 */
  assign n6015 = n5804[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:104 */
  assign n6016 = n6014 ^ n6015;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:33 */
  assign n6017 = crc_reg[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:42 */
  assign n6018 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:37 */
  assign n6019 = n6017 ^ n6018;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:52 */
  assign n6020 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:47 */
  assign n6021 = n6019 ^ n6020;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:62 */
  assign n6022 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:57 */
  assign n6023 = n6021 ^ n6022;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:72 */
  assign n6024 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:67 */
  assign n6025 = n6023 ^ n6024;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:82 */
  assign n6026 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:77 */
  assign n6027 = n6025 ^ n6026;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:92 */
  assign n6028 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:87 */
  assign n6029 = n6027 ^ n6028;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:102 */
  assign n6030 = n5804[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:97 */
  assign n6031 = n6029 ^ n6030;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:111 */
  assign n6032 = n5804[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:106 */
  assign n6033 = n6031 ^ n6032;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:120 */
  assign n6034 = n5804[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:115 */
  assign n6035 = n6033 ^ n6034;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:129 */
  assign n6036 = n5804[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:124 */
  assign n6037 = n6035 ^ n6036;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:138 */
  assign n6038 = n5804[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:133 */
  assign n6039 = n6037 ^ n6038;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:147 */
  assign n6040 = n5804[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:142 */
  assign n6041 = n6039 ^ n6040;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:33 */
  assign n6042 = crc_reg[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:42 */
  assign n6043 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:37 */
  assign n6044 = n6042 ^ n6043;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:52 */
  assign n6045 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:47 */
  assign n6046 = n6044 ^ n6045;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:62 */
  assign n6047 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:57 */
  assign n6048 = n6046 ^ n6047;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:72 */
  assign n6049 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:67 */
  assign n6050 = n6048 ^ n6049;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:82 */
  assign n6051 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:77 */
  assign n6052 = n6050 ^ n6051;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:92 */
  assign n6053 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:87 */
  assign n6054 = n6052 ^ n6053;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:102 */
  assign n6055 = n5804[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:97 */
  assign n6056 = n6054 ^ n6055;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:111 */
  assign n6057 = n5804[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:106 */
  assign n6058 = n6056 ^ n6057;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:120 */
  assign n6059 = n5804[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:115 */
  assign n6060 = n6058 ^ n6059;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:129 */
  assign n6061 = n5804[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:124 */
  assign n6062 = n6060 ^ n6061;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:138 */
  assign n6063 = n5804[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:133 */
  assign n6064 = n6062 ^ n6063;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:147 */
  assign n6065 = n5804[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:142 */
  assign n6066 = n6064 ^ n6065;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:33 */
  assign n6067 = crc_reg[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:42 */
  assign n6068 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:37 */
  assign n6069 = n6067 ^ n6068;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:52 */
  assign n6070 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:47 */
  assign n6071 = n6069 ^ n6070;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:62 */
  assign n6072 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:57 */
  assign n6073 = n6071 ^ n6072;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:72 */
  assign n6074 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:67 */
  assign n6075 = n6073 ^ n6074;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:82 */
  assign n6076 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:77 */
  assign n6077 = n6075 ^ n6076;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:92 */
  assign n6078 = n5804[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:87 */
  assign n6079 = n6077 ^ n6078;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:101 */
  assign n6080 = n5804[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:96 */
  assign n6081 = n6079 ^ n6080;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:110 */
  assign n6082 = n5804[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:105 */
  assign n6083 = n6081 ^ n6082;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:119 */
  assign n6084 = n5804[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:114 */
  assign n6085 = n6083 ^ n6084;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:128 */
  assign n6086 = n5804[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:123 */
  assign n6087 = n6085 ^ n6086;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:33 */
  assign n6088 = crc_reg[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:42 */
  assign n6089 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:37 */
  assign n6090 = n6088 ^ n6089;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:52 */
  assign n6091 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:47 */
  assign n6092 = n6090 ^ n6091;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:62 */
  assign n6093 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:57 */
  assign n6094 = n6092 ^ n6093;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:72 */
  assign n6095 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:67 */
  assign n6096 = n6094 ^ n6095;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:82 */
  assign n6097 = n5804[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:77 */
  assign n6098 = n6096 ^ n6097;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:91 */
  assign n6099 = n5804[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:86 */
  assign n6100 = n6098 ^ n6099;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:100 */
  assign n6101 = n5804[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:95 */
  assign n6102 = n6100 ^ n6101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:109 */
  assign n6103 = n5804[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:104 */
  assign n6104 = n6102 ^ n6103;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:33 */
  assign n6105 = crc_reg[8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:42 */
  assign n6106 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:37 */
  assign n6107 = n6105 ^ n6106;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:52 */
  assign n6108 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:47 */
  assign n6109 = n6107 ^ n6108;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:62 */
  assign n6110 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:57 */
  assign n6111 = n6109 ^ n6110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:72 */
  assign n6112 = n5804[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:67 */
  assign n6113 = n6111 ^ n6112;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:81 */
  assign n6114 = n5804[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:76 */
  assign n6115 = n6113 ^ n6114;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:90 */
  assign n6116 = n5804[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:85 */
  assign n6117 = n6115 ^ n6116;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:33 */
  assign n6118 = crc_reg[9]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:42 */
  assign n6119 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:37 */
  assign n6120 = n6118 ^ n6119;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:52 */
  assign n6121 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:47 */
  assign n6122 = n6120 ^ n6121;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:62 */
  assign n6123 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:57 */
  assign n6124 = n6122 ^ n6123;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:72 */
  assign n6125 = n5804[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:67 */
  assign n6126 = n6124 ^ n6125;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:81 */
  assign n6127 = n5804[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:76 */
  assign n6128 = n6126 ^ n6127;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:90 */
  assign n6129 = n5804[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:85 */
  assign n6130 = n6128 ^ n6129;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:33 */
  assign n6131 = crc_reg[10]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:43 */
  assign n6132 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:38 */
  assign n6133 = n6131 ^ n6132;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:53 */
  assign n6134 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:48 */
  assign n6135 = n6133 ^ n6134;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:63 */
  assign n6136 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:58 */
  assign n6137 = n6135 ^ n6136;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:73 */
  assign n6138 = n5804[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:68 */
  assign n6139 = n6137 ^ n6138;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:82 */
  assign n6140 = n5804[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:77 */
  assign n6141 = n6139 ^ n6140;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:91 */
  assign n6142 = n5804[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:86 */
  assign n6143 = n6141 ^ n6142;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:53:33 */
  assign n6144 = crc_reg[11]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:53:43 */
  assign n6145 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:53:38 */
  assign n6146 = n6144 ^ n6145;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:53:53 */
  assign n6147 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:53:48 */
  assign n6148 = n6146 ^ n6147;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:53:63 */
  assign n6149 = n5804[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:53:58 */
  assign n6150 = n6148 ^ n6149;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:53:72 */
  assign n6151 = n5804[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:53:67 */
  assign n6152 = n6150 ^ n6151;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:54:33 */
  assign n6153 = crc_reg[12]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:54:43 */
  assign n6154 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:54:38 */
  assign n6155 = n6153 ^ n6154;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:54:53 */
  assign n6156 = n5804[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:54:48 */
  assign n6157 = n6155 ^ n6156;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:55:33 */
  assign n6158 = crc_reg[13]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:55:43 */
  assign n6159 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:55:38 */
  assign n6160 = n6158 ^ n6159;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:55:53 */
  assign n6161 = n5804[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:55:48 */
  assign n6162 = n6160 ^ n6161;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:56:33 */
  assign n6163 = crc_reg[14]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:56:43 */
  assign n6164 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:56:38 */
  assign n6165 = n6163 ^ n6164;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:56:53 */
  assign n6166 = n5804[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:56:48 */
  assign n6167 = n6165 ^ n6166;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:33 */
  assign n6168 = crc_reg[15]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:43 */
  assign n6169 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:38 */
  assign n6170 = n6168 ^ n6169;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:53 */
  assign n6171 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:48 */
  assign n6172 = n6170 ^ n6171;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:63 */
  assign n6173 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:58 */
  assign n6174 = n6172 ^ n6173;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:73 */
  assign n6175 = n5804[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:68 */
  assign n6176 = n6174 ^ n6175;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:82 */
  assign n6177 = n5804[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:77 */
  assign n6178 = n6176 ^ n6177;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:91 */
  assign n6179 = n5804[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:86 */
  assign n6180 = n6178 ^ n6179;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:33 */
  assign n6181 = crc_reg[16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:43 */
  assign n6182 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:38 */
  assign n6183 = n6181 ^ n6182;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:53 */
  assign n6184 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:48 */
  assign n6185 = n6183 ^ n6184;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:63 */
  assign n6186 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:58 */
  assign n6187 = n6185 ^ n6186;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:73 */
  assign n6188 = n5804[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:68 */
  assign n6189 = n6187 ^ n6188;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:82 */
  assign n6190 = n5804[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:77 */
  assign n6191 = n6189 ^ n6190;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:91 */
  assign n6192 = n5804[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:86 */
  assign n6193 = n6191 ^ n6192;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:59:33 */
  assign n6194 = crc_reg[17]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:59:43 */
  assign n6195 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:59:38 */
  assign n6196 = n6194 ^ n6195;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:59:53 */
  assign n6197 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:59:48 */
  assign n6198 = n6196 ^ n6197;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:59:63 */
  assign n6199 = n5804[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:59:58 */
  assign n6200 = n6198 ^ n6199;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:59:72 */
  assign n6201 = n5804[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:59:67 */
  assign n6202 = n6200 ^ n6201;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:33 */
  assign n6203 = crc_reg[18]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:43 */
  assign n6204 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:38 */
  assign n6205 = n6203 ^ n6204;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:53 */
  assign n6206 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:48 */
  assign n6207 = n6205 ^ n6206;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:63 */
  assign n6208 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:58 */
  assign n6209 = n6207 ^ n6208;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:73 */
  assign n6210 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:68 */
  assign n6211 = n6209 ^ n6210;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:83 */
  assign n6212 = n5804[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:78 */
  assign n6213 = n6211 ^ n6212;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:92 */
  assign n6214 = n5804[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:87 */
  assign n6215 = n6213 ^ n6214;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:101 */
  assign n6216 = n5804[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:96 */
  assign n6217 = n6215 ^ n6216;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:110 */
  assign n6218 = n5804[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:105 */
  assign n6219 = n6217 ^ n6218;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:33 */
  assign n6220 = crc_reg[19]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:43 */
  assign n6221 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:38 */
  assign n6222 = n6220 ^ n6221;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:53 */
  assign n6223 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:48 */
  assign n6224 = n6222 ^ n6223;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:63 */
  assign n6225 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:58 */
  assign n6226 = n6224 ^ n6225;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:73 */
  assign n6227 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:68 */
  assign n6228 = n6226 ^ n6227;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:83 */
  assign n6229 = n5804[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:78 */
  assign n6230 = n6228 ^ n6229;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:92 */
  assign n6231 = n5804[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:87 */
  assign n6232 = n6230 ^ n6231;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:101 */
  assign n6233 = n5804[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:96 */
  assign n6234 = n6232 ^ n6233;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:110 */
  assign n6235 = n5804[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:105 */
  assign n6236 = n6234 ^ n6235;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:33 */
  assign n6237 = crc_reg[20]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:43 */
  assign n6238 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:38 */
  assign n6239 = n6237 ^ n6238;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:53 */
  assign n6240 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:48 */
  assign n6241 = n6239 ^ n6240;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:63 */
  assign n6242 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:58 */
  assign n6243 = n6241 ^ n6242;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:73 */
  assign n6244 = n5804[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:68 */
  assign n6245 = n6243 ^ n6244;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:82 */
  assign n6246 = n5804[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:77 */
  assign n6247 = n6245 ^ n6246;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:91 */
  assign n6248 = n5804[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:86 */
  assign n6249 = n6247 ^ n6248;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:33 */
  assign n6250 = crc_reg[21]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:43 */
  assign n6251 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:38 */
  assign n6252 = n6250 ^ n6251;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:53 */
  assign n6253 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:48 */
  assign n6254 = n6252 ^ n6253;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:63 */
  assign n6255 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:58 */
  assign n6256 = n6254 ^ n6255;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:73 */
  assign n6257 = n5804[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:68 */
  assign n6258 = n6256 ^ n6257;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:82 */
  assign n6259 = n5804[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:77 */
  assign n6260 = n6258 ^ n6259;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:91 */
  assign n6261 = n5804[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:86 */
  assign n6262 = n6260 ^ n6261;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:64:33 */
  assign n6263 = crc_reg[22]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:64:43 */
  assign n6264 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:64:38 */
  assign n6265 = n6263 ^ n6264;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:64:53 */
  assign n6266 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:64:48 */
  assign n6267 = n6265 ^ n6266;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:64:63 */
  assign n6268 = n5804[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:64:58 */
  assign n6269 = n6267 ^ n6268;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:64:72 */
  assign n6270 = n5804[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:64:67 */
  assign n6271 = n6269 ^ n6270;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:65:33 */
  assign n6272 = crc_reg[23]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:65:43 */
  assign n6273 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:65:38 */
  assign n6274 = n6272 ^ n6273;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:65:53 */
  assign n6275 = n5804[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:65:48 */
  assign n6276 = n6274 ^ n6275;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:27:13 */
  assign n6277 = {n6276, n6271, n6262, n6249, n6236, n6219, n6202, n6193, n6180, n6167, n6162, n6157, n6152, n6143, n6130, n6117, n6104, n6087, n6066, n6041, n6016, n5999, n5982, n5965, n5948, n5929, n5906, n5879, n5860, n5845, n5826, n5811};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:26:9 */
  assign n6289 = en ? n6277 : crc_reg;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:26:9 */
  always @(posedge clk or posedge rst)
    if (rst)
      n6290 <= 32'b11111111111111111111111111111111;
    else
      n6290 <= n6289;
endmodule
