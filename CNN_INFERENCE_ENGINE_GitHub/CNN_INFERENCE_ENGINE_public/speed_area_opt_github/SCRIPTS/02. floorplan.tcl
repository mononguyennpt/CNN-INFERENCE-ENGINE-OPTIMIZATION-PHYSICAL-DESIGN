#================================================================
# Design name : CNN INTERFACE ENGINE
# Frequency   : 140 MHz
# Area        : 2736.6 x 2736.0 micrometer
# File        : floorplan.tcl
# Output stage: floorplan.db
# Tools       : Cadence Innovus
# Technology  : 45 nm - GPDK045
# Author      : Nguyen Phu Trong
#=================================================================

source [file join [file dirname [file normalize [info script]]] setup.tcl]
pd_begin floorplan {import.db} {floorplan_pre_pdn.db floorplan.db}

set var(fp_site) CoreSite
set var(site_width) 0.2
set var(row_height) 1.71
set var(mfg_grid) 0.005
set var(core_width) 2736.6
set var(core_height) 2736.0
set var(core_margin_left) 20
set var(core_margin_bottom) 20
set var(core_margin_right) 20
set var(core_margin_top) 20

create_floorplan -site $var(fp_site) -core_margins_by die -floorplan_origin llcorner -core_size [list $var(core_width) $var(core_height) $var(core_margin_left) $var(core_margin_bottom) $var(core_margin_right) $var(core_margin_top)]
get_db current_design .bbox
get_db current_design .core_bbox
puts "Number of rows: [llength [get_db rows]]"
puts "Number of instances: [llength [get_db insts]]"
write_db $var(dbs)/floorplan_pre_pdn.db
puts [file isdirectory $var(dbs)/floorplan_pre_pdn.db]
connect_global_net $var(power_net) -type pg_pin -pin_base_name VDD -all
connect_global_net $var(ground_net) -type pg_pin -pin_base_name VSS -all

set var(pg_nets) [list $var(power_net) $var(ground_net)]
set var(ring_h_layer) Metal9
set var(ring_v_layer) Metal8
set var(ring_width) 6.0
set var(ring_spacing) 2.0
set var(ring_offset) 2.0
set var(stripe_v_layer) Metal8
set var(stripe_h_layer) Metal9

add_rings -nets $var(pg_nets) -type core_rings -follow core -layer [list top $var(ring_h_layer) bottom $var(ring_h_layer) left $var(ring_v_layer) right $var(ring_v_layer)] -width $var(ring_width) -spacing $var(ring_spacing) -offset $var(ring_offset)

set var(stripe_width) 4.0
set var(stripe_spacing) 2.0
set var(stripe_pitch) 40.0
set var(stripe_start_offset) 20.0
add_stripes -nets $var(pg_nets) -layer $var(stripe_v_layer) -direction vertical -width $var(stripe_width) -spacing $var(stripe_spacing) -set_to_set_distance $var(stripe_pitch) -start_from left -start_offset $var(stripe_start_offset) -pad_core_ring_bottom_layer_limit Metal8 -pad_core_ring_top_layer_limit Metal9
add_stripes -nets $var(pg_nets) -layer $var(stripe_h_layer) -direction horizontal -width $var(stripe_width) -spacing $var(stripe_spacing) -set_to_set_distance $var(stripe_pitch) -start_from bottom -start_offset $var(stripe_start_offset) -pad_core_ring_bottom_layer_limit Metal8 -pad_core_ring_top_layer_limit Metal9
route_special -nets $var(pg_nets) -connect {core_pin} -core_pin_layer Metal1 -core_pin_target {stripe ring} -allow_jogging 1 -allow_layer_change 1 -layer_change_range {Metal1 Metal9} -target_via_layer_range {Metal1 Metal9}
check_connectivity
check_drc
check_floorplan
check_connectivity -type special

report_area > $var(stage_reports)/area.rpt
report_design > $var(stage_reports)/design.rpt
report_timing > $var(stage_reports)/setup.rpt
report_timing -early > $var(stage_reports)/hold.rpt
write_db dbs/floorplan.db
