// DO NOT EDIT. Regenerate with synth/convert_vhdl.sh; see notes/conversion.md.
// Generated from legacy/rtl/udp_rx_core.vhd,
// by `ghdl --synth --std=08 --latches --out=verilog top_system`, which converts
// the whole hierarchy in one pass so the top's generic values are applied.
// Source: UATR_TDM commit c1fc108c68fad7cef11b884a3e889c5dd4281cc6, vendored in legacy/rtl.
// GHDL 6.0.0 (mcode). Module names are the VHDL entity names; GHDL's
// architecture/generic suffixes are stripped.

module udp_rx_core
  (input  clk_50m,
   input  rst,
   input  [47:0] fpga_mac,
   input  [31:0] fpga_ip,
   input  [7:0] rx_data,
   input  rx_valid,
   input  rx_end,
   input  rx_error,
   output udp_req,
   input  udp_ack,
   output [1:0] udp_adc_sel,
   output [1:0] udp_ch_sel,
   output [7:0] udp_gain,
   output [7:0] udp_flags,
   output udp_flags_wr);
  reg [1:0] state;
  reg [6:0] byte_cnt;
  reg is_valid_pkt;
  reg [1:0] int_adc_sel;
  reg [1:0] int_ch_sel;
  reg [7:0] int_gain;
  reg [7:0] int_flags;
  reg have_flags;
  wire [7:0] n4456;
  wire n4457;
  wire n4459;
  wire n4460;
  wire n4463;
  wire [1:0] n4465;
  wire [6:0] n4468;
  wire n4471;
  wire n4474;
  wire n4476;
  wire [31:0] n4477;
  wire n4479;
  wire [7:0] n4480;
  wire n4481;
  wire n4482;
  wire n4484;
  wire n4485;
  wire [31:0] n4486;
  wire n4488;
  wire [7:0] n4489;
  wire n4490;
  wire n4491;
  wire n4493;
  wire n4494;
  wire [31:0] n4495;
  wire n4497;
  wire [7:0] n4498;
  wire n4499;
  wire n4500;
  wire n4502;
  wire n4503;
  wire [31:0] n4504;
  wire n4506;
  wire [7:0] n4507;
  wire n4508;
  wire n4509;
  wire n4511;
  wire n4512;
  wire [31:0] n4513;
  wire n4515;
  wire [7:0] n4516;
  wire n4517;
  wire n4518;
  wire n4520;
  wire n4521;
  wire [31:0] n4522;
  wire n4524;
  wire n4526;
  wire n4527;
  wire [31:0] n4528;
  wire n4530;
  wire n4532;
  wire n4533;
  wire [31:0] n4534;
  wire n4536;
  wire n4538;
  wire n4539;
  wire [31:0] n4540;
  wire n4542;
  wire [7:0] n4543;
  wire n4544;
  wire n4545;
  wire [31:0] n4546;
  wire n4548;
  wire [7:0] n4549;
  wire n4550;
  wire n4551;
  wire [31:0] n4552;
  wire n4554;
  wire [7:0] n4555;
  wire n4556;
  wire n4557;
  wire [31:0] n4558;
  wire n4560;
  wire [7:0] n4561;
  wire n4562;
  wire n4563;
  wire [31:0] n4564;
  wire n4566;
  wire [1:0] n4567;
  wire [1:0] n4568;
  wire [31:0] n4569;
  wire n4571;
  wire [31:0] n4572;
  wire n4574;
  wire [7:0] n4575;
  wire n4577;
  wire [7:0] n4578;
  wire [7:0] n4579;
  wire n4580;
  wire [1:0] n4581;
  wire [1:0] n4582;
  wire [7:0] n4583;
  wire [7:0] n4584;
  wire n4585;
  wire n4587;
  wire [1:0] n4588;
  wire [1:0] n4589;
  wire [7:0] n4590;
  wire [7:0] n4591;
  wire n4592;
  wire n4594;
  wire [1:0] n4595;
  wire [1:0] n4596;
  wire [7:0] n4597;
  wire [7:0] n4598;
  wire n4599;
  wire n4601;
  wire [1:0] n4602;
  wire [1:0] n4603;
  wire [7:0] n4604;
  wire [7:0] n4605;
  wire n4606;
  wire n4608;
  wire [1:0] n4609;
  wire [1:0] n4610;
  wire [7:0] n4611;
  wire [7:0] n4612;
  wire n4613;
  wire n4615;
  wire [1:0] n4616;
  wire [1:0] n4617;
  wire [7:0] n4618;
  wire [7:0] n4619;
  wire n4620;
  wire n4622;
  wire [1:0] n4623;
  wire [1:0] n4624;
  wire [7:0] n4625;
  wire [7:0] n4626;
  wire n4627;
  wire n4629;
  wire [1:0] n4630;
  wire [1:0] n4631;
  wire [7:0] n4632;
  wire [7:0] n4633;
  wire n4634;
  wire n4636;
  wire [1:0] n4637;
  wire [1:0] n4638;
  wire [7:0] n4639;
  wire [7:0] n4640;
  wire n4641;
  wire n4643;
  wire [1:0] n4644;
  wire [1:0] n4645;
  wire [7:0] n4646;
  wire [7:0] n4647;
  wire n4648;
  wire n4650;
  wire [1:0] n4651;
  wire [1:0] n4652;
  wire [7:0] n4653;
  wire [7:0] n4654;
  wire n4655;
  wire n4657;
  wire [1:0] n4658;
  wire [1:0] n4659;
  wire [7:0] n4660;
  wire [7:0] n4661;
  wire n4662;
  wire n4664;
  wire [1:0] n4665;
  wire [1:0] n4666;
  wire [7:0] n4667;
  wire [7:0] n4668;
  wire n4669;
  wire [31:0] n4670;
  wire n4672;
  wire [31:0] n4673;
  wire [31:0] n4675;
  wire [6:0] n4676;
  wire [1:0] n4678;
  wire [6:0] n4679;
  wire n4680;
  wire [6:0] n4681;
  wire n4682;
  wire [1:0] n4683;
  wire [1:0] n4684;
  wire [7:0] n4685;
  wire [7:0] n4686;
  wire n4687;
  wire [1:0] n4689;
  wire [6:0] n4690;
  wire n4691;
  wire [1:0] n4692;
  wire [1:0] n4693;
  wire [7:0] n4694;
  wire [7:0] n4695;
  wire n4696;
  wire [1:0] n4698;
  wire n4700;
  wire n4701;
  wire n4702;
  wire [1:0] n4705;
  wire [1:0] n4706;
  wire n4708;
  wire [7:0] n4709;
  wire n4711;
  wire n4713;
  wire [3:0] n4714;
  reg n4717;
  reg [1:0] n4719;
  reg [1:0] n4721;
  reg [7:0] n4723;
  reg [7:0] n4725;
  reg n4728;
  reg [1:0] n4731;
  reg [6:0] n4733;
  reg n4735;
  reg [1:0] n4737;
  reg [1:0] n4739;
  reg [7:0] n4741;
  reg [7:0] n4743;
  reg n4746;
  wire n4748;
  wire [1:0] n4750;
  wire [1:0] n4752;
  wire [7:0] n4754;
  wire [7:0] n4756;
  wire n4758;
  wire [1:0] n4760;
  wire [6:0] n4762;
  wire n4764;
  wire [1:0] n4765;
  wire [1:0] n4766;
  wire [7:0] n4767;
  wire [7:0] n4768;
  wire n4770;
  reg n4786;
  reg [1:0] n4787;
  reg [1:0] n4788;
  reg [7:0] n4789;
  reg [7:0] n4790;
  reg n4791;
  reg [1:0] n4792;
  reg [6:0] n4793;
  reg n4794;
  reg [1:0] n4795;
  reg [1:0] n4796;
  reg [7:0] n4797;
  reg [7:0] n4798;
  reg n4799;
  assign udp_req = n4786; //(module output)
  assign udp_adc_sel = n4787; //(module output)
  assign udp_ch_sel = n4788; //(module output)
  assign udp_gain = n4789; //(module output)
  assign udp_flags = n4790; //(module output)
  assign udp_flags_wr = n4791; //(module output)
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:41:12 */
  always @*
    state = n4792; // (isignal)
  initial
    state = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:43:12 */
  always @*
    byte_cnt = n4793; // (isignal)
  initial
    byte_cnt = 7'b0000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:44:12 */
  always @*
    is_valid_pkt = n4794; // (isignal)
  initial
    is_valid_pkt = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:47:12 */
  always @*
    int_adc_sel = n4795; // (isignal)
  initial
    int_adc_sel = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:48:12 */
  always @*
    int_ch_sel = n4796; // (isignal)
  initial
    int_ch_sel = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:49:12 */
  always @*
    int_gain = n4797; // (isignal)
  initial
    int_gain = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:50:12 */
  always @*
    int_flags = n4798; // (isignal)
  initial
    int_flags = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:51:12 */
  always @*
    have_flags = n4799; // (isignal)
  initial
    have_flags = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:80:51 */
  assign n4456 = fpga_mac[47:40]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:80:40 */
  assign n4457 = rx_data != n4456;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:80:78 */
  assign n4459 = rx_data != 8'b11111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:80:66 */
  assign n4460 = n4459 & n4457;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:80:29 */
  assign n4463 = n4460 ? 1'b0 : 1'b1;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:76:25 */
  assign n4465 = rx_valid ? 2'b01 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:76:25 */
  assign n4468 = rx_valid ? 7'b0000001 : 7'b0000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:76:25 */
  assign n4471 = rx_valid ? n4463 : 1'b1;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:88:25 */
  assign n4474 = udp_ack ? 1'b0 : n4786;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:72:21 */
  assign n4476 = state == 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:41 */
  assign n4477 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:41 */
  assign n4479 = n4477 == 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:68 */
  assign n4480 = fpga_mac[39:32]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:57 */
  assign n4481 = rx_data != n4480;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:45 */
  assign n4482 = n4481 & n4479;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:95 */
  assign n4484 = rx_data != 8'b11111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:83 */
  assign n4485 = n4484 & n4482;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:44 */
  assign n4486 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:44 */
  assign n4488 = n4486 == 32'b00000000000000000000000000000010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:71 */
  assign n4489 = fpga_mac[31:24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:60 */
  assign n4490 = rx_data != n4489;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:48 */
  assign n4491 = n4490 & n4488;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:98 */
  assign n4493 = rx_data != 8'b11111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:86 */
  assign n4494 = n4493 & n4491;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:44 */
  assign n4495 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:44 */
  assign n4497 = n4495 == 32'b00000000000000000000000000000011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:71 */
  assign n4498 = fpga_mac[23:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:60 */
  assign n4499 = rx_data != n4498;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:48 */
  assign n4500 = n4499 & n4497;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:98 */
  assign n4502 = rx_data != 8'b11111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:86 */
  assign n4503 = n4502 & n4500;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:44 */
  assign n4504 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:44 */
  assign n4506 = n4504 == 32'b00000000000000000000000000000100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:71 */
  assign n4507 = fpga_mac[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:60 */
  assign n4508 = rx_data != n4507;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:48 */
  assign n4509 = n4508 & n4506;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:98 */
  assign n4511 = rx_data != 8'b11111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:86 */
  assign n4512 = n4511 & n4509;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:44 */
  assign n4513 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:44 */
  assign n4515 = n4513 == 32'b00000000000000000000000000000101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:71 */
  assign n4516 = fpga_mac[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:60 */
  assign n4517 = rx_data != n4516;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:48 */
  assign n4518 = n4517 & n4515;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:98 */
  assign n4520 = rx_data != 8'b11111111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:86 */
  assign n4521 = n4520 & n4518;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:105:44 */
  assign n4522 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:105:44 */
  assign n4524 = n4522 == 32'b00000000000000000000000000001100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:105:61 */
  assign n4526 = rx_data != 8'b00001000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:105:49 */
  assign n4527 = n4526 & n4524;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:106:44 */
  assign n4528 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:106:44 */
  assign n4530 = n4528 == 32'b00000000000000000000000000001101;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:106:61 */
  assign n4532 = rx_data != 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:106:49 */
  assign n4533 = n4532 & n4530;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:109:44 */
  assign n4534 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:109:44 */
  assign n4536 = n4534 == 32'b00000000000000000000000000010111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:109:61 */
  assign n4538 = rx_data != 8'b00010001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:109:49 */
  assign n4539 = n4538 & n4536;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:44 */
  assign n4540 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:44 */
  assign n4542 = n4540 == 32'b00000000000000000000000000011110;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:71 */
  assign n4543 = fpga_ip[31:24]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:61 */
  assign n4544 = rx_data != n4543;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:49 */
  assign n4545 = n4544 & n4542;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:44 */
  assign n4546 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:44 */
  assign n4548 = n4546 == 32'b00000000000000000000000000011111;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:71 */
  assign n4549 = fpga_ip[23:16]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:61 */
  assign n4550 = rx_data != n4549;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:49 */
  assign n4551 = n4550 & n4548;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:44 */
  assign n4552 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:44 */
  assign n4554 = n4552 == 32'b00000000000000000000000000100000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:71 */
  assign n4555 = fpga_ip[15:8]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:61 */
  assign n4556 = rx_data != n4555;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:49 */
  assign n4557 = n4556 & n4554;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:44 */
  assign n4558 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:44 */
  assign n4560 = n4558 == 32'b00000000000000000000000000100001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:71 */
  assign n4561 = fpga_ip[7:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:61 */
  assign n4562 = rx_data != n4561;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:49 */
  assign n4563 = n4562 & n4560;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:119:44 */
  assign n4564 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:119:44 */
  assign n4566 = n4564 == 32'b00000000000000000000000000101010;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:120:55 */
  assign n4567 = rx_data[3:2]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:121:55 */
  assign n4568 = rx_data[1:0]; // extract
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:123:44 */
  assign n4569 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:123:44 */
  assign n4571 = n4569 == 32'b00000000000000000000000000101011;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:126:44 */
  assign n4572 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:126:44 */
  assign n4574 = n4572 == 32'b00000000000000000000000000101100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:126:29 */
  assign n4575 = n4574 ? rx_data : int_flags;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:126:29 */
  assign n4577 = n4574 ? 1'b1 : have_flags;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:123:29 */
  assign n4578 = n4571 ? rx_data : int_gain;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:123:29 */
  assign n4579 = n4571 ? int_flags : n4575;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:123:29 */
  assign n4580 = n4571 ? have_flags : n4577;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:119:29 */
  assign n4581 = n4566 ? n4567 : int_adc_sel;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:119:29 */
  assign n4582 = n4566 ? n4568 : int_ch_sel;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:119:29 */
  assign n4583 = n4566 ? int_gain : n4578;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:119:29 */
  assign n4584 = n4566 ? int_flags : n4579;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:119:29 */
  assign n4585 = n4566 ? have_flags : n4580;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:29 */
  assign n4587 = n4563 ? 1'b0 : is_valid_pkt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:29 */
  assign n4588 = n4563 ? int_adc_sel : n4581;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:29 */
  assign n4589 = n4563 ? int_ch_sel : n4582;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:29 */
  assign n4590 = n4563 ? int_gain : n4583;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:29 */
  assign n4591 = n4563 ? int_flags : n4584;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:115:29 */
  assign n4592 = n4563 ? have_flags : n4585;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:29 */
  assign n4594 = n4557 ? 1'b0 : n4587;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:29 */
  assign n4595 = n4557 ? int_adc_sel : n4588;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:29 */
  assign n4596 = n4557 ? int_ch_sel : n4589;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:29 */
  assign n4597 = n4557 ? int_gain : n4590;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:29 */
  assign n4598 = n4557 ? int_flags : n4591;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:114:29 */
  assign n4599 = n4557 ? have_flags : n4592;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:29 */
  assign n4601 = n4551 ? 1'b0 : n4594;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:29 */
  assign n4602 = n4551 ? int_adc_sel : n4595;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:29 */
  assign n4603 = n4551 ? int_ch_sel : n4596;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:29 */
  assign n4604 = n4551 ? int_gain : n4597;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:29 */
  assign n4605 = n4551 ? int_flags : n4598;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:113:29 */
  assign n4606 = n4551 ? have_flags : n4599;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:29 */
  assign n4608 = n4545 ? 1'b0 : n4601;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:29 */
  assign n4609 = n4545 ? int_adc_sel : n4602;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:29 */
  assign n4610 = n4545 ? int_ch_sel : n4603;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:29 */
  assign n4611 = n4545 ? int_gain : n4604;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:29 */
  assign n4612 = n4545 ? int_flags : n4605;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:112:29 */
  assign n4613 = n4545 ? have_flags : n4606;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:109:29 */
  assign n4615 = n4539 ? 1'b0 : n4608;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:109:29 */
  assign n4616 = n4539 ? int_adc_sel : n4609;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:109:29 */
  assign n4617 = n4539 ? int_ch_sel : n4610;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:109:29 */
  assign n4618 = n4539 ? int_gain : n4611;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:109:29 */
  assign n4619 = n4539 ? int_flags : n4612;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:109:29 */
  assign n4620 = n4539 ? have_flags : n4613;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:106:29 */
  assign n4622 = n4533 ? 1'b0 : n4615;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:106:29 */
  assign n4623 = n4533 ? int_adc_sel : n4616;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:106:29 */
  assign n4624 = n4533 ? int_ch_sel : n4617;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:106:29 */
  assign n4625 = n4533 ? int_gain : n4618;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:106:29 */
  assign n4626 = n4533 ? int_flags : n4619;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:106:29 */
  assign n4627 = n4533 ? have_flags : n4620;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:105:29 */
  assign n4629 = n4527 ? 1'b0 : n4622;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:105:29 */
  assign n4630 = n4527 ? int_adc_sel : n4623;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:105:29 */
  assign n4631 = n4527 ? int_ch_sel : n4624;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:105:29 */
  assign n4632 = n4527 ? int_gain : n4625;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:105:29 */
  assign n4633 = n4527 ? int_flags : n4626;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:105:29 */
  assign n4634 = n4527 ? have_flags : n4627;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:29 */
  assign n4636 = n4521 ? 1'b0 : n4629;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:29 */
  assign n4637 = n4521 ? int_adc_sel : n4630;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:29 */
  assign n4638 = n4521 ? int_ch_sel : n4631;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:29 */
  assign n4639 = n4521 ? int_gain : n4632;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:29 */
  assign n4640 = n4521 ? int_flags : n4633;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:102:29 */
  assign n4641 = n4521 ? have_flags : n4634;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:29 */
  assign n4643 = n4512 ? 1'b0 : n4636;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:29 */
  assign n4644 = n4512 ? int_adc_sel : n4637;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:29 */
  assign n4645 = n4512 ? int_ch_sel : n4638;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:29 */
  assign n4646 = n4512 ? int_gain : n4639;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:29 */
  assign n4647 = n4512 ? int_flags : n4640;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:101:29 */
  assign n4648 = n4512 ? have_flags : n4641;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:29 */
  assign n4650 = n4503 ? 1'b0 : n4643;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:29 */
  assign n4651 = n4503 ? int_adc_sel : n4644;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:29 */
  assign n4652 = n4503 ? int_ch_sel : n4645;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:29 */
  assign n4653 = n4503 ? int_gain : n4646;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:29 */
  assign n4654 = n4503 ? int_flags : n4647;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:100:29 */
  assign n4655 = n4503 ? have_flags : n4648;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:29 */
  assign n4657 = n4494 ? 1'b0 : n4650;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:29 */
  assign n4658 = n4494 ? int_adc_sel : n4651;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:29 */
  assign n4659 = n4494 ? int_ch_sel : n4652;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:29 */
  assign n4660 = n4494 ? int_gain : n4653;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:29 */
  assign n4661 = n4494 ? int_flags : n4654;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:99:29 */
  assign n4662 = n4494 ? have_flags : n4655;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:29 */
  assign n4664 = n4485 ? 1'b0 : n4657;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:29 */
  assign n4665 = n4485 ? int_adc_sel : n4658;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:29 */
  assign n4666 = n4485 ? int_ch_sel : n4659;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:29 */
  assign n4667 = n4485 ? int_gain : n4660;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:29 */
  assign n4668 = n4485 ? int_flags : n4661;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:98:29 */
  assign n4669 = n4485 ? have_flags : n4662;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:136:41 */
  assign n4670 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:136:41 */
  assign n4672 = n4670 == 32'b00000000000000000000000000101100;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:139:54 */
  assign n4673 = {25'b0, byte_cnt};  // uext
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:139:54 */
  assign n4675 = n4673 + 32'b00000000000000000000000000000001;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:139:45 */
  assign n4676 = n4675[6:0];  // trunc
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:95:25 */
  assign n4678 = n4680 ? 2'b10 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:136:29 */
  assign n4679 = n4672 ? byte_cnt : n4676;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:95:25 */
  assign n4680 = n4672 & rx_valid;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:95:25 */
  assign n4681 = rx_valid ? n4679 : byte_cnt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:95:25 */
  assign n4682 = rx_valid ? n4664 : is_valid_pkt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:95:25 */
  assign n4683 = rx_valid ? n4665 : int_adc_sel;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:95:25 */
  assign n4684 = rx_valid ? n4666 : int_ch_sel;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:95:25 */
  assign n4685 = rx_valid ? n4667 : int_gain;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:95:25 */
  assign n4686 = rx_valid ? n4668 : int_flags;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:95:25 */
  assign n4687 = rx_valid ? n4669 : have_flags;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:93:25 */
  assign n4689 = rx_end ? 2'b00 : n4678;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:93:25 */
  assign n4690 = rx_end ? byte_cnt : n4681;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:93:25 */
  assign n4691 = rx_end ? is_valid_pkt : n4682;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:93:25 */
  assign n4692 = rx_end ? int_adc_sel : n4683;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:93:25 */
  assign n4693 = rx_end ? int_ch_sel : n4684;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:93:25 */
  assign n4694 = rx_end ? int_gain : n4685;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:93:25 */
  assign n4695 = rx_end ? int_flags : n4686;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:93:25 */
  assign n4696 = rx_end ? have_flags : n4687;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:144:25 */
  assign n4698 = rx_end ? 2'b10 : n4689;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:92:21 */
  assign n4700 = state == 2'b01;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:151:64 */
  assign n4701 = ~rx_error;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:151:51 */
  assign n4702 = n4701 & is_valid_pkt;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:151:29 */
  assign n4705 = n4702 ? 2'b11 : 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:150:25 */
  assign n4706 = rx_end ? n4705 : state;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:148:21 */
  assign n4708 = state == 2'b10;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:163:25 */
  assign n4709 = have_flags ? int_flags : n4790;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:163:25 */
  assign n4711 = have_flags ? 1'b1 : n4791;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:158:21 */
  assign n4713 = state == 2'b11;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  assign n4714 = {n4713, n4708, n4700, n4476};
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n4714)
      4'b1000: n4717 = 1'b1;
      4'b0100: n4717 = n4786;
      4'b0010: n4717 = n4786;
      4'b0001: n4717 = n4474;
      default: n4717 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n4714)
      4'b1000: n4719 = int_adc_sel;
      4'b0100: n4719 = n4787;
      4'b0010: n4719 = n4787;
      4'b0001: n4719 = n4787;
      default: n4719 = 2'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n4714)
      4'b1000: n4721 = int_ch_sel;
      4'b0100: n4721 = n4788;
      4'b0010: n4721 = n4788;
      4'b0001: n4721 = n4788;
      default: n4721 = 2'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n4714)
      4'b1000: n4723 = int_gain;
      4'b0100: n4723 = n4789;
      4'b0010: n4723 = n4789;
      4'b0001: n4723 = n4789;
      default: n4723 = 8'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n4714)
      4'b1000: n4725 = n4709;
      4'b0100: n4725 = n4790;
      4'b0010: n4725 = n4790;
      4'b0001: n4725 = n4790;
      default: n4725 = 8'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n4714)
      4'b1000: n4728 = n4711;
      4'b0100: n4728 = n4791;
      4'b0010: n4728 = n4791;
      4'b0001: n4728 = 1'b0;
      default: n4728 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n4714)
      4'b1000: n4731 = 2'b00;
      4'b0100: n4731 = n4706;
      4'b0010: n4731 = n4698;
      4'b0001: n4731 = n4465;
      default: n4731 = 2'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n4714)
      4'b1000: n4733 = byte_cnt;
      4'b0100: n4733 = byte_cnt;
      4'b0010: n4733 = n4690;
      4'b0001: n4733 = n4468;
      default: n4733 = 7'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n4714)
      4'b1000: n4735 = is_valid_pkt;
      4'b0100: n4735 = is_valid_pkt;
      4'b0010: n4735 = n4691;
      4'b0001: n4735 = n4471;
      default: n4735 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n4714)
      4'b1000: n4737 = int_adc_sel;
      4'b0100: n4737 = int_adc_sel;
      4'b0010: n4737 = n4692;
      4'b0001: n4737 = int_adc_sel;
      default: n4737 = 2'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n4714)
      4'b1000: n4739 = int_ch_sel;
      4'b0100: n4739 = int_ch_sel;
      4'b0010: n4739 = n4693;
      4'b0001: n4739 = int_ch_sel;
      default: n4739 = 2'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n4714)
      4'b1000: n4741 = int_gain;
      4'b0100: n4741 = int_gain;
      4'b0010: n4741 = n4694;
      4'b0001: n4741 = int_gain;
      default: n4741 = 8'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n4714)
      4'b1000: n4743 = int_flags;
      4'b0100: n4743 = int_flags;
      4'b0010: n4743 = n4695;
      4'b0001: n4743 = int_flags;
      default: n4743 = 8'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:70:17 */
  always @*
    case (n4714)
      4'b1000: n4746 = 1'b0;
      4'b0100: n4746 = have_flags;
      4'b0010: n4746 = n4696;
      4'b0001: n4746 = have_flags;
      default: n4746 = 1'bX;
    endcase
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n4748 = rst ? 1'b0 : n4717;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n4750 = rst ? 2'b00 : n4719;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n4752 = rst ? 2'b00 : n4721;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n4754 = rst ? 8'b10100000 : n4723;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n4756 = rst ? 8'b00000000 : n4725;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n4758 = rst ? 1'b0 : n4728;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n4760 = rst ? 2'b00 : n4731;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n4762 = rst ? 7'b0000000 : n4733;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n4764 = rst ? 1'b0 : n4735;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n4765 = rst ? int_adc_sel : n4737;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n4766 = rst ? int_ch_sel : n4739;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n4767 = rst ? int_gain : n4741;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n4768 = rst ? int_flags : n4743;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:58:13 */
  assign n4770 = rst ? 1'b0 : n4746;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n4786 <= n4748;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n4787 <= n4750;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n4788 <= n4752;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n4789 <= n4754;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n4790 <= n4756;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n4791 <= n4758;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n4792 <= n4760;
  initial
    n4792 = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n4793 <= n4762;
  initial
    n4793 = 7'b0000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n4794 <= n4764;
  initial
    n4794 = 1'b0;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n4795 <= n4765;
  initial
    n4795 = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n4796 <= n4766;
  initial
    n4796 = 2'b00;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n4797 <= n4767;
  initial
    n4797 = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n4798 <= n4768;
  initial
    n4798 = 8'b00000000;
  /*# /mnt/Data1/Peoples/faiz836b/ASIC_UATR/legacy/rtl/udp_rx_core.vhd:57:9 */
  always @(posedge clk_50m)
    n4799 <= n4770;
  initial
    n4799 = 1'b0;
endmodule
