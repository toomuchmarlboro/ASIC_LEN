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
  wire [31:0] n5934;
  wire n5940;
  wire n5941;
  wire [1:0] n5942;
  wire n5943;
  wire [2:0] n5944;
  wire n5945;
  wire [3:0] n5946;
  wire n5947;
  wire [4:0] n5948;
  wire n5949;
  wire [5:0] n5950;
  wire n5951;
  wire [6:0] n5952;
  wire n5953;
  wire [7:0] n5954;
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
  wire n6277;
  wire n6278;
  wire n6279;
  wire n6280;
  wire n6281;
  wire n6282;
  wire n6283;
  wire n6284;
  wire n6285;
  wire n6286;
  wire n6287;
  wire n6288;
  wire n6289;
  wire n6290;
  wire n6291;
  wire n6292;
  wire n6293;
  wire n6294;
  wire n6295;
  wire n6296;
  wire n6297;
  wire n6298;
  wire n6299;
  wire n6300;
  wire n6301;
  wire n6302;
  wire n6303;
  wire n6304;
  wire n6305;
  wire n6306;
  wire n6307;
  wire n6308;
  wire n6309;
  wire n6310;
  wire n6311;
  wire n6312;
  wire n6313;
  wire n6314;
  wire n6315;
  wire n6316;
  wire n6317;
  wire n6318;
  wire n6319;
  wire n6320;
  wire n6321;
  wire n6322;
  wire n6323;
  wire n6324;
  wire n6325;
  wire n6326;
  wire n6327;
  wire n6328;
  wire n6329;
  wire n6330;
  wire n6331;
  wire n6332;
  wire n6333;
  wire n6334;
  wire n6335;
  wire n6336;
  wire n6337;
  wire n6338;
  wire n6339;
  wire n6340;
  wire n6341;
  wire n6342;
  wire n6343;
  wire n6344;
  wire n6345;
  wire n6346;
  wire n6347;
  wire n6348;
  wire n6349;
  wire n6350;
  wire n6351;
  wire n6352;
  wire n6353;
  wire n6354;
  wire n6355;
  wire n6356;
  wire n6357;
  wire n6358;
  wire n6359;
  wire n6360;
  wire n6361;
  wire n6362;
  wire n6363;
  wire n6364;
  wire n6365;
  wire n6366;
  wire n6367;
  wire n6368;
  wire n6369;
  wire n6370;
  wire n6371;
  wire n6372;
  wire n6373;
  wire n6374;
  wire n6375;
  wire n6376;
  wire n6377;
  wire n6378;
  wire n6379;
  wire n6380;
  wire n6381;
  wire n6382;
  wire n6383;
  wire n6384;
  wire n6385;
  wire n6386;
  wire n6387;
  wire n6388;
  wire n6389;
  wire n6390;
  wire n6391;
  wire n6392;
  wire n6393;
  wire n6394;
  wire n6395;
  wire n6396;
  wire n6397;
  wire n6398;
  wire n6399;
  wire n6400;
  wire n6401;
  wire n6402;
  wire n6403;
  wire n6404;
  wire n6405;
  wire n6406;
  wire n6407;
  wire n6408;
  wire n6409;
  wire n6410;
  wire n6411;
  wire n6412;
  wire n6413;
  wire n6414;
  wire n6415;
  wire n6416;
  wire n6417;
  wire n6418;
  wire n6419;
  wire n6420;
  wire n6421;
  wire n6422;
  wire n6423;
  wire n6424;
  wire n6425;
  wire n6426;
  wire [31:0] n6427;
  wire [31:0] n6439;
  reg [31:0] n6440;
  assign crc_out = n5934; //(module output)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:15:12 */
  always @*
    crc_reg = n6440; // (isignal)
  initial
    crc_reg = 32'b11111111111111111111111111111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:18:16 */
  assign n5934 = ~crc_reg;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:30:29 */
  assign n5940 = data_in[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:30:42 */
  assign n5941 = data_in[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:30:33 */
  assign n5942 = {n5940, n5941};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:30:55 */
  assign n5943 = data_in[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:30:46 */
  assign n5944 = {n5942, n5943};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:30:68 */
  assign n5945 = data_in[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:30:59 */
  assign n5946 = {n5944, n5945};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:31:29 */
  assign n5947 = data_in[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:30:72 */
  assign n5948 = {n5946, n5947};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:31:42 */
  assign n5949 = data_in[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:31:33 */
  assign n5950 = {n5948, n5949};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:31:55 */
  assign n5951 = data_in[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:31:46 */
  assign n5952 = {n5950, n5951};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:31:68 */
  assign n5953 = data_in[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:31:59 */
  assign n5954 = {n5952, n5953};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:34:32 */
  assign n5955 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:34:42 */
  assign n5956 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:34:37 */
  assign n5957 = n5955 ^ n5956;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:34:52 */
  assign n5958 = n5954[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:34:47 */
  assign n5959 = n5957 ^ n5958;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:34:61 */
  assign n5960 = n5954[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:34:56 */
  assign n5961 = n5959 ^ n5960;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:32 */
  assign n5962 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:42 */
  assign n5963 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:37 */
  assign n5964 = n5962 ^ n5963;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:52 */
  assign n5965 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:47 */
  assign n5966 = n5964 ^ n5965;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:62 */
  assign n5967 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:57 */
  assign n5968 = n5966 ^ n5967;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:72 */
  assign n5969 = n5954[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:67 */
  assign n5970 = n5968 ^ n5969;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:81 */
  assign n5971 = n5954[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:76 */
  assign n5972 = n5970 ^ n5971;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:90 */
  assign n5973 = n5954[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:85 */
  assign n5974 = n5972 ^ n5973;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:99 */
  assign n5975 = n5954[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:35:94 */
  assign n5976 = n5974 ^ n5975;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:32 */
  assign n5977 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:42 */
  assign n5978 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:37 */
  assign n5979 = n5977 ^ n5978;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:52 */
  assign n5980 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:47 */
  assign n5981 = n5979 ^ n5980;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:62 */
  assign n5982 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:57 */
  assign n5983 = n5981 ^ n5982;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:72 */
  assign n5984 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:67 */
  assign n5985 = n5983 ^ n5984;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:82 */
  assign n5986 = n5954[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:77 */
  assign n5987 = n5985 ^ n5986;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:91 */
  assign n5988 = n5954[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:86 */
  assign n5989 = n5987 ^ n5988;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:100 */
  assign n5990 = n5954[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:95 */
  assign n5991 = n5989 ^ n5990;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:109 */
  assign n5992 = n5954[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:104 */
  assign n5993 = n5991 ^ n5992;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:118 */
  assign n5994 = n5954[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:36:113 */
  assign n5995 = n5993 ^ n5994;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:32 */
  assign n5996 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:42 */
  assign n5997 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:37 */
  assign n5998 = n5996 ^ n5997;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:52 */
  assign n5999 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:47 */
  assign n6000 = n5998 ^ n5999;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:62 */
  assign n6001 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:57 */
  assign n6002 = n6000 ^ n6001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:72 */
  assign n6003 = n5954[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:67 */
  assign n6004 = n6002 ^ n6003;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:81 */
  assign n6005 = n5954[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:76 */
  assign n6006 = n6004 ^ n6005;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:90 */
  assign n6007 = n5954[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:85 */
  assign n6008 = n6006 ^ n6007;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:99 */
  assign n6009 = n5954[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:37:94 */
  assign n6010 = n6008 ^ n6009;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:32 */
  assign n6011 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:42 */
  assign n6012 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:37 */
  assign n6013 = n6011 ^ n6012;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:52 */
  assign n6014 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:47 */
  assign n6015 = n6013 ^ n6014;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:62 */
  assign n6016 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:57 */
  assign n6017 = n6015 ^ n6016;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:72 */
  assign n6018 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:67 */
  assign n6019 = n6017 ^ n6018;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:82 */
  assign n6020 = n5954[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:77 */
  assign n6021 = n6019 ^ n6020;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:91 */
  assign n6022 = n5954[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:86 */
  assign n6023 = n6021 ^ n6022;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:100 */
  assign n6024 = n5954[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:95 */
  assign n6025 = n6023 ^ n6024;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:109 */
  assign n6026 = n5954[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:104 */
  assign n6027 = n6025 ^ n6026;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:118 */
  assign n6028 = n5954[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:38:113 */
  assign n6029 = n6027 ^ n6028;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:32 */
  assign n6030 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:42 */
  assign n6031 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:37 */
  assign n6032 = n6030 ^ n6031;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:52 */
  assign n6033 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:47 */
  assign n6034 = n6032 ^ n6033;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:62 */
  assign n6035 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:57 */
  assign n6036 = n6034 ^ n6035;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:72 */
  assign n6037 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:67 */
  assign n6038 = n6036 ^ n6037;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:82 */
  assign n6039 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:77 */
  assign n6040 = n6038 ^ n6039;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:92 */
  assign n6041 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:87 */
  assign n6042 = n6040 ^ n6041;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:102 */
  assign n6043 = n5954[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:97 */
  assign n6044 = n6042 ^ n6043;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:111 */
  assign n6045 = n5954[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:106 */
  assign n6046 = n6044 ^ n6045;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:120 */
  assign n6047 = n5954[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:115 */
  assign n6048 = n6046 ^ n6047;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:129 */
  assign n6049 = n5954[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:124 */
  assign n6050 = n6048 ^ n6049;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:138 */
  assign n6051 = n5954[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:133 */
  assign n6052 = n6050 ^ n6051;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:147 */
  assign n6053 = n5954[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:142 */
  assign n6054 = n6052 ^ n6053;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:156 */
  assign n6055 = n5954[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:39:151 */
  assign n6056 = n6054 ^ n6055;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:32 */
  assign n6057 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:42 */
  assign n6058 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:37 */
  assign n6059 = n6057 ^ n6058;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:52 */
  assign n6060 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:47 */
  assign n6061 = n6059 ^ n6060;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:62 */
  assign n6062 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:57 */
  assign n6063 = n6061 ^ n6062;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:72 */
  assign n6064 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:67 */
  assign n6065 = n6063 ^ n6064;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:82 */
  assign n6066 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:77 */
  assign n6067 = n6065 ^ n6066;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:92 */
  assign n6068 = n5954[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:87 */
  assign n6069 = n6067 ^ n6068;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:101 */
  assign n6070 = n5954[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:96 */
  assign n6071 = n6069 ^ n6070;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:110 */
  assign n6072 = n5954[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:105 */
  assign n6073 = n6071 ^ n6072;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:119 */
  assign n6074 = n5954[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:114 */
  assign n6075 = n6073 ^ n6074;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:128 */
  assign n6076 = n5954[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:123 */
  assign n6077 = n6075 ^ n6076;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:137 */
  assign n6078 = n5954[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:40:132 */
  assign n6079 = n6077 ^ n6078;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:32 */
  assign n6080 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:42 */
  assign n6081 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:37 */
  assign n6082 = n6080 ^ n6081;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:52 */
  assign n6083 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:47 */
  assign n6084 = n6082 ^ n6083;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:62 */
  assign n6085 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:57 */
  assign n6086 = n6084 ^ n6085;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:72 */
  assign n6087 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:67 */
  assign n6088 = n6086 ^ n6087;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:82 */
  assign n6089 = n5954[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:77 */
  assign n6090 = n6088 ^ n6089;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:91 */
  assign n6091 = n5954[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:86 */
  assign n6092 = n6090 ^ n6091;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:100 */
  assign n6093 = n5954[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:95 */
  assign n6094 = n6092 ^ n6093;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:109 */
  assign n6095 = n5954[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:104 */
  assign n6096 = n6094 ^ n6095;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:118 */
  assign n6097 = n5954[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:41:113 */
  assign n6098 = n6096 ^ n6097;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:32 */
  assign n6099 = crc_reg[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:41 */
  assign n6100 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:36 */
  assign n6101 = n6099 ^ n6100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:51 */
  assign n6102 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:46 */
  assign n6103 = n6101 ^ n6102;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:61 */
  assign n6104 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:56 */
  assign n6105 = n6103 ^ n6104;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:71 */
  assign n6106 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:66 */
  assign n6107 = n6105 ^ n6106;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:81 */
  assign n6108 = n5954[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:76 */
  assign n6109 = n6107 ^ n6108;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:90 */
  assign n6110 = n5954[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:85 */
  assign n6111 = n6109 ^ n6110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:99 */
  assign n6112 = n5954[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:94 */
  assign n6113 = n6111 ^ n6112;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:108 */
  assign n6114 = n5954[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:42:103 */
  assign n6115 = n6113 ^ n6114;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:32 */
  assign n6116 = crc_reg[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:41 */
  assign n6117 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:36 */
  assign n6118 = n6116 ^ n6117;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:51 */
  assign n6119 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:46 */
  assign n6120 = n6118 ^ n6119;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:61 */
  assign n6121 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:56 */
  assign n6122 = n6120 ^ n6121;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:71 */
  assign n6123 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:66 */
  assign n6124 = n6122 ^ n6123;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:81 */
  assign n6125 = n5954[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:76 */
  assign n6126 = n6124 ^ n6125;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:90 */
  assign n6127 = n5954[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:85 */
  assign n6128 = n6126 ^ n6127;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:99 */
  assign n6129 = n5954[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:94 */
  assign n6130 = n6128 ^ n6129;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:108 */
  assign n6131 = n5954[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:43:103 */
  assign n6132 = n6130 ^ n6131;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:33 */
  assign n6133 = crc_reg[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:42 */
  assign n6134 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:37 */
  assign n6135 = n6133 ^ n6134;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:52 */
  assign n6136 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:47 */
  assign n6137 = n6135 ^ n6136;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:62 */
  assign n6138 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:57 */
  assign n6139 = n6137 ^ n6138;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:72 */
  assign n6140 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:67 */
  assign n6141 = n6139 ^ n6140;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:82 */
  assign n6142 = n5954[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:77 */
  assign n6143 = n6141 ^ n6142;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:91 */
  assign n6144 = n5954[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:86 */
  assign n6145 = n6143 ^ n6144;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:100 */
  assign n6146 = n5954[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:95 */
  assign n6147 = n6145 ^ n6146;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:109 */
  assign n6148 = n5954[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:44:104 */
  assign n6149 = n6147 ^ n6148;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:33 */
  assign n6150 = crc_reg[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:42 */
  assign n6151 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:37 */
  assign n6152 = n6150 ^ n6151;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:52 */
  assign n6153 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:47 */
  assign n6154 = n6152 ^ n6153;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:62 */
  assign n6155 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:57 */
  assign n6156 = n6154 ^ n6155;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:72 */
  assign n6157 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:67 */
  assign n6158 = n6156 ^ n6157;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:82 */
  assign n6159 = n5954[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:77 */
  assign n6160 = n6158 ^ n6159;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:91 */
  assign n6161 = n5954[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:86 */
  assign n6162 = n6160 ^ n6161;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:100 */
  assign n6163 = n5954[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:95 */
  assign n6164 = n6162 ^ n6163;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:109 */
  assign n6165 = n5954[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:45:104 */
  assign n6166 = n6164 ^ n6165;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:33 */
  assign n6167 = crc_reg[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:42 */
  assign n6168 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:37 */
  assign n6169 = n6167 ^ n6168;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:52 */
  assign n6170 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:47 */
  assign n6171 = n6169 ^ n6170;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:62 */
  assign n6172 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:57 */
  assign n6173 = n6171 ^ n6172;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:72 */
  assign n6174 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:67 */
  assign n6175 = n6173 ^ n6174;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:82 */
  assign n6176 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:77 */
  assign n6177 = n6175 ^ n6176;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:92 */
  assign n6178 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:87 */
  assign n6179 = n6177 ^ n6178;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:102 */
  assign n6180 = n5954[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:97 */
  assign n6181 = n6179 ^ n6180;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:111 */
  assign n6182 = n5954[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:106 */
  assign n6183 = n6181 ^ n6182;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:120 */
  assign n6184 = n5954[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:115 */
  assign n6185 = n6183 ^ n6184;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:129 */
  assign n6186 = n5954[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:124 */
  assign n6187 = n6185 ^ n6186;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:138 */
  assign n6188 = n5954[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:133 */
  assign n6189 = n6187 ^ n6188;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:147 */
  assign n6190 = n5954[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:46:142 */
  assign n6191 = n6189 ^ n6190;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:33 */
  assign n6192 = crc_reg[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:42 */
  assign n6193 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:37 */
  assign n6194 = n6192 ^ n6193;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:52 */
  assign n6195 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:47 */
  assign n6196 = n6194 ^ n6195;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:62 */
  assign n6197 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:57 */
  assign n6198 = n6196 ^ n6197;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:72 */
  assign n6199 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:67 */
  assign n6200 = n6198 ^ n6199;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:82 */
  assign n6201 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:77 */
  assign n6202 = n6200 ^ n6201;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:92 */
  assign n6203 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:87 */
  assign n6204 = n6202 ^ n6203;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:102 */
  assign n6205 = n5954[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:97 */
  assign n6206 = n6204 ^ n6205;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:111 */
  assign n6207 = n5954[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:106 */
  assign n6208 = n6206 ^ n6207;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:120 */
  assign n6209 = n5954[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:115 */
  assign n6210 = n6208 ^ n6209;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:129 */
  assign n6211 = n5954[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:124 */
  assign n6212 = n6210 ^ n6211;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:138 */
  assign n6213 = n5954[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:133 */
  assign n6214 = n6212 ^ n6213;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:147 */
  assign n6215 = n5954[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:47:142 */
  assign n6216 = n6214 ^ n6215;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:33 */
  assign n6217 = crc_reg[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:42 */
  assign n6218 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:37 */
  assign n6219 = n6217 ^ n6218;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:52 */
  assign n6220 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:47 */
  assign n6221 = n6219 ^ n6220;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:62 */
  assign n6222 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:57 */
  assign n6223 = n6221 ^ n6222;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:72 */
  assign n6224 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:67 */
  assign n6225 = n6223 ^ n6224;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:82 */
  assign n6226 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:77 */
  assign n6227 = n6225 ^ n6226;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:92 */
  assign n6228 = n5954[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:87 */
  assign n6229 = n6227 ^ n6228;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:101 */
  assign n6230 = n5954[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:96 */
  assign n6231 = n6229 ^ n6230;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:110 */
  assign n6232 = n5954[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:105 */
  assign n6233 = n6231 ^ n6232;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:119 */
  assign n6234 = n5954[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:114 */
  assign n6235 = n6233 ^ n6234;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:128 */
  assign n6236 = n5954[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:48:123 */
  assign n6237 = n6235 ^ n6236;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:33 */
  assign n6238 = crc_reg[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:42 */
  assign n6239 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:37 */
  assign n6240 = n6238 ^ n6239;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:52 */
  assign n6241 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:47 */
  assign n6242 = n6240 ^ n6241;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:62 */
  assign n6243 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:57 */
  assign n6244 = n6242 ^ n6243;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:72 */
  assign n6245 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:67 */
  assign n6246 = n6244 ^ n6245;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:82 */
  assign n6247 = n5954[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:77 */
  assign n6248 = n6246 ^ n6247;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:91 */
  assign n6249 = n5954[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:86 */
  assign n6250 = n6248 ^ n6249;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:100 */
  assign n6251 = n5954[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:95 */
  assign n6252 = n6250 ^ n6251;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:109 */
  assign n6253 = n5954[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:49:104 */
  assign n6254 = n6252 ^ n6253;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:33 */
  assign n6255 = crc_reg[8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:42 */
  assign n6256 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:37 */
  assign n6257 = n6255 ^ n6256;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:52 */
  assign n6258 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:47 */
  assign n6259 = n6257 ^ n6258;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:62 */
  assign n6260 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:57 */
  assign n6261 = n6259 ^ n6260;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:72 */
  assign n6262 = n5954[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:67 */
  assign n6263 = n6261 ^ n6262;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:81 */
  assign n6264 = n5954[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:76 */
  assign n6265 = n6263 ^ n6264;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:90 */
  assign n6266 = n5954[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:50:85 */
  assign n6267 = n6265 ^ n6266;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:33 */
  assign n6268 = crc_reg[9]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:42 */
  assign n6269 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:37 */
  assign n6270 = n6268 ^ n6269;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:52 */
  assign n6271 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:47 */
  assign n6272 = n6270 ^ n6271;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:62 */
  assign n6273 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:57 */
  assign n6274 = n6272 ^ n6273;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:72 */
  assign n6275 = n5954[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:67 */
  assign n6276 = n6274 ^ n6275;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:81 */
  assign n6277 = n5954[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:76 */
  assign n6278 = n6276 ^ n6277;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:90 */
  assign n6279 = n5954[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:51:85 */
  assign n6280 = n6278 ^ n6279;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:33 */
  assign n6281 = crc_reg[10]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:43 */
  assign n6282 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:38 */
  assign n6283 = n6281 ^ n6282;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:53 */
  assign n6284 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:48 */
  assign n6285 = n6283 ^ n6284;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:63 */
  assign n6286 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:58 */
  assign n6287 = n6285 ^ n6286;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:73 */
  assign n6288 = n5954[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:68 */
  assign n6289 = n6287 ^ n6288;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:82 */
  assign n6290 = n5954[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:77 */
  assign n6291 = n6289 ^ n6290;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:91 */
  assign n6292 = n5954[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:52:86 */
  assign n6293 = n6291 ^ n6292;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:53:33 */
  assign n6294 = crc_reg[11]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:53:43 */
  assign n6295 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:53:38 */
  assign n6296 = n6294 ^ n6295;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:53:53 */
  assign n6297 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:53:48 */
  assign n6298 = n6296 ^ n6297;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:53:63 */
  assign n6299 = n5954[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:53:58 */
  assign n6300 = n6298 ^ n6299;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:53:72 */
  assign n6301 = n5954[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:53:67 */
  assign n6302 = n6300 ^ n6301;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:54:33 */
  assign n6303 = crc_reg[12]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:54:43 */
  assign n6304 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:54:38 */
  assign n6305 = n6303 ^ n6304;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:54:53 */
  assign n6306 = n5954[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:54:48 */
  assign n6307 = n6305 ^ n6306;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:55:33 */
  assign n6308 = crc_reg[13]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:55:43 */
  assign n6309 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:55:38 */
  assign n6310 = n6308 ^ n6309;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:55:53 */
  assign n6311 = n5954[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:55:48 */
  assign n6312 = n6310 ^ n6311;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:56:33 */
  assign n6313 = crc_reg[14]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:56:43 */
  assign n6314 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:56:38 */
  assign n6315 = n6313 ^ n6314;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:56:53 */
  assign n6316 = n5954[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:56:48 */
  assign n6317 = n6315 ^ n6316;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:33 */
  assign n6318 = crc_reg[15]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:43 */
  assign n6319 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:38 */
  assign n6320 = n6318 ^ n6319;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:53 */
  assign n6321 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:48 */
  assign n6322 = n6320 ^ n6321;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:63 */
  assign n6323 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:58 */
  assign n6324 = n6322 ^ n6323;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:73 */
  assign n6325 = n5954[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:68 */
  assign n6326 = n6324 ^ n6325;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:82 */
  assign n6327 = n5954[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:77 */
  assign n6328 = n6326 ^ n6327;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:91 */
  assign n6329 = n5954[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:57:86 */
  assign n6330 = n6328 ^ n6329;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:33 */
  assign n6331 = crc_reg[16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:43 */
  assign n6332 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:38 */
  assign n6333 = n6331 ^ n6332;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:53 */
  assign n6334 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:48 */
  assign n6335 = n6333 ^ n6334;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:63 */
  assign n6336 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:58 */
  assign n6337 = n6335 ^ n6336;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:73 */
  assign n6338 = n5954[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:68 */
  assign n6339 = n6337 ^ n6338;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:82 */
  assign n6340 = n5954[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:77 */
  assign n6341 = n6339 ^ n6340;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:91 */
  assign n6342 = n5954[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:58:86 */
  assign n6343 = n6341 ^ n6342;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:59:33 */
  assign n6344 = crc_reg[17]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:59:43 */
  assign n6345 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:59:38 */
  assign n6346 = n6344 ^ n6345;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:59:53 */
  assign n6347 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:59:48 */
  assign n6348 = n6346 ^ n6347;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:59:63 */
  assign n6349 = n5954[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:59:58 */
  assign n6350 = n6348 ^ n6349;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:59:72 */
  assign n6351 = n5954[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:59:67 */
  assign n6352 = n6350 ^ n6351;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:33 */
  assign n6353 = crc_reg[18]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:43 */
  assign n6354 = crc_reg[24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:38 */
  assign n6355 = n6353 ^ n6354;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:53 */
  assign n6356 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:48 */
  assign n6357 = n6355 ^ n6356;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:63 */
  assign n6358 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:58 */
  assign n6359 = n6357 ^ n6358;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:73 */
  assign n6360 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:68 */
  assign n6361 = n6359 ^ n6360;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:83 */
  assign n6362 = n5954[0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:78 */
  assign n6363 = n6361 ^ n6362;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:92 */
  assign n6364 = n5954[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:87 */
  assign n6365 = n6363 ^ n6364;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:101 */
  assign n6366 = n5954[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:96 */
  assign n6367 = n6365 ^ n6366;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:110 */
  assign n6368 = n5954[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:60:105 */
  assign n6369 = n6367 ^ n6368;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:33 */
  assign n6370 = crc_reg[19]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:43 */
  assign n6371 = crc_reg[25]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:38 */
  assign n6372 = n6370 ^ n6371;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:53 */
  assign n6373 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:48 */
  assign n6374 = n6372 ^ n6373;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:63 */
  assign n6375 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:58 */
  assign n6376 = n6374 ^ n6375;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:73 */
  assign n6377 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:68 */
  assign n6378 = n6376 ^ n6377;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:83 */
  assign n6379 = n5954[1]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:78 */
  assign n6380 = n6378 ^ n6379;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:92 */
  assign n6381 = n5954[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:87 */
  assign n6382 = n6380 ^ n6381;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:101 */
  assign n6383 = n5954[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:96 */
  assign n6384 = n6382 ^ n6383;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:110 */
  assign n6385 = n5954[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:61:105 */
  assign n6386 = n6384 ^ n6385;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:33 */
  assign n6387 = crc_reg[20]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:43 */
  assign n6388 = crc_reg[26]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:38 */
  assign n6389 = n6387 ^ n6388;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:53 */
  assign n6390 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:48 */
  assign n6391 = n6389 ^ n6390;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:63 */
  assign n6392 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:58 */
  assign n6393 = n6391 ^ n6392;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:73 */
  assign n6394 = n5954[2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:68 */
  assign n6395 = n6393 ^ n6394;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:82 */
  assign n6396 = n5954[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:77 */
  assign n6397 = n6395 ^ n6396;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:91 */
  assign n6398 = n5954[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:62:86 */
  assign n6399 = n6397 ^ n6398;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:33 */
  assign n6400 = crc_reg[21]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:43 */
  assign n6401 = crc_reg[27]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:38 */
  assign n6402 = n6400 ^ n6401;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:53 */
  assign n6403 = crc_reg[30]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:48 */
  assign n6404 = n6402 ^ n6403;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:63 */
  assign n6405 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:58 */
  assign n6406 = n6404 ^ n6405;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:73 */
  assign n6407 = n5954[3]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:68 */
  assign n6408 = n6406 ^ n6407;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:82 */
  assign n6409 = n5954[6]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:77 */
  assign n6410 = n6408 ^ n6409;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:91 */
  assign n6411 = n5954[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:63:86 */
  assign n6412 = n6410 ^ n6411;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:64:33 */
  assign n6413 = crc_reg[22]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:64:43 */
  assign n6414 = crc_reg[28]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:64:38 */
  assign n6415 = n6413 ^ n6414;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:64:53 */
  assign n6416 = crc_reg[31]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:64:48 */
  assign n6417 = n6415 ^ n6416;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:64:63 */
  assign n6418 = n5954[4]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:64:58 */
  assign n6419 = n6417 ^ n6418;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:64:72 */
  assign n6420 = n5954[7]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:64:67 */
  assign n6421 = n6419 ^ n6420;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:65:33 */
  assign n6422 = crc_reg[23]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:65:43 */
  assign n6423 = crc_reg[29]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:65:38 */
  assign n6424 = n6422 ^ n6423;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:65:53 */
  assign n6425 = n5954[5]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:65:48 */
  assign n6426 = n6424 ^ n6425;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:27:13 */
  assign n6427 = {n6426, n6421, n6412, n6399, n6386, n6369, n6352, n6343, n6330, n6317, n6312, n6307, n6302, n6293, n6280, n6267, n6254, n6237, n6216, n6191, n6166, n6149, n6132, n6115, n6098, n6079, n6056, n6029, n6010, n5995, n5976, n5961};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:26:9 */
  assign n6439 = en ? n6427 : crc_reg;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/crc32.vhd:26:9 */
  always @(posedge clk or posedge rst)
    if (rst)
      n6440 <= 32'b11111111111111111111111111111111;
    else
      n6440 <= n6439;
endmodule
