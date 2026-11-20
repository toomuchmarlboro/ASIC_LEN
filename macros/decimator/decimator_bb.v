// Blackbox of the hardened 8-channel decimator macro (config_decim.json), for
// the core's synthesis: the core instantiates it three times (u_decim_a/b/c in
// src/top_system.v) and places the hardened layout. Ports as src/decimator.v.
(* blackbox *)
module decimator (
`ifdef USE_POWER_PINS
    inout VPWR,
    inout VGND,
`endif
    input          clk,
    input          rst,
    input  [191:0] data_in,
    input          valid_in,
    output [191:0] data_out,
    output         valid_out,
    output         saturated
);
endmodule
