# Power grid of the pad-ring chip (FP_PDN_CFG in chip/config.json).
#
# OpenLane's default grid (common/pdn_cfg.tcl: met1 rails, met4 vertical and
# met5 horizontal straps, the core macro connected where the met5 straps
# cross its met4 pins), plus a wide core ring that is tied to the core-supply
# tabs (VCCD1/VSSD1, met3) of the clamped3 power pads. The I/O ring's own
# supplies (vccd, vddio, vdda and their grounds) are complete by abutment
# inside the pads and need nothing here. notes/padring.md.

source $::env(SCRIPTS_DIR)/openroad/common/set_global_connections.tcl
set_global_connections

set_voltage_domain -name CORE -power $::env(VDD_NET) -ground $::env(GND_NET)

define_pdn_grid \
    -name stdcell_grid \
    -starts_with POWER \
    -voltage_domain CORE \
    -pins "$::env(FP_PDN_VERTICAL_LAYER) $::env(FP_PDN_HORIZONTAL_LAYER)"

add_pdn_stripe -grid stdcell_grid -layer $::env(FP_PDN_VERTICAL_LAYER) \
    -width $::env(FP_PDN_VWIDTH) -pitch $::env(FP_PDN_VPITCH) \
    -offset $::env(FP_PDN_VOFFSET) -spacing $::env(FP_PDN_VSPACING) \
    -starts_with POWER -extend_to_core_ring

add_pdn_stripe -grid stdcell_grid -layer $::env(FP_PDN_HORIZONTAL_LAYER) \
    -width $::env(FP_PDN_HWIDTH) -pitch $::env(FP_PDN_HPITCH) \
    -offset $::env(FP_PDN_HOFFSET) -spacing $::env(FP_PDN_HSPACING) \
    -starts_with POWER -extend_to_core_ring

add_pdn_connect -grid stdcell_grid \
    -layers "$::env(FP_PDN_VERTICAL_LAYER) $::env(FP_PDN_HORIZONTAL_LAYER)"

add_pdn_stripe -grid stdcell_grid -layer $::env(FP_PDN_RAIL_LAYER) \
    -width $::env(FP_PDN_RAIL_WIDTH) -followpins -starts_with POWER

add_pdn_connect -grid stdcell_grid \
    -layers "$::env(FP_PDN_RAIL_LAYER) $::env(FP_PDN_VERTICAL_LAYER)"

# Core ring, 10 um per net, tied to the power pads' core-side tabs.
add_pdn_ring -grid stdcell_grid \
    -layers "$::env(FP_PDN_VERTICAL_LAYER) $::env(FP_PDN_HORIZONTAL_LAYER)" \
    -widths "10 10" -spacings "3 3" -core_offsets "4 4" \
    -connect_to_pads -connect_to_pad_layers met3

# met3 joins the ring on met5 only. A met3-met4 connect made pdngen put a
# via3 array wherever a core met4 stripe crossed a pad's met3 VCCD1 pin or
# pdngen's met3 pad strap, and stretch the stripe over the whole array: down
# into the pad (to y 113 / 150 um), across the pad's own met4 buses. In
# chip24r that shorted amuxbus_a, amuxbus_b and the ring vssa to vccd1
# (LVS, 3 nets; stripes at x 1486.7 over pad_vccd1_s and x 4558.7 over
# pad_vccd1_s3) and gave the 21 met4.5b at x 1488. The met3 straps still
# reach the met5 ring through met3-met5 via stacks, and UATR.PadPowerStraps
# places its own via3 + via4 arrays.
add_pdn_connect -grid stdcell_grid -layers "met3 $::env(FP_PDN_HORIZONTAL_LAYER)"

define_pdn_grid -macro -default -name macro -starts_with POWER \
    -halo "$::env(FP_PDN_HORIZONTAL_HALO) $::env(FP_PDN_VERTICAL_HALO)"

add_pdn_connect -grid macro \
    -layers "$::env(FP_PDN_VERTICAL_LAYER) $::env(FP_PDN_HORIZONTAL_LAYER)"
