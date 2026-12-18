#=====================================================================================
#Design name : CNN INTERFACE ENGINE
#Frequency   : 140 MHz
#Area        : 2736.6 x 2736.0 micrometer
#File        : routeopt.tcl
#Output stage: post_route_opt.db
#Tools       : Cadence Innovus
#Technology  : 45 nm - GPDK045
#Author      : Nguyen Phu Trong
#=====================================================================================

source [file join [file dirname [file normalize [info script]]] setup.tcl]
pd_begin post_route_opt {route.db} {post_route_opt.db}

extract_rc
time_design -post_route -hold \
    -report_dir $var(stage_reports) \
    -report_prefix route_opt_baseline_hold

set_db opt_hold_target_slack 0.01
set_db opt_fix_hold_allow_setup_tns_degradation false
opt_design -post_route -hold
time_design -post_route -hold -report_dir $var(stage_reports) -report_prefix final_opt_hold
check_drc

check_pin_assignment
check_connectivity -type regular \
    -out_file $var(stage_reports)/final_opt_signal_connectivity.rpt
check_connectivity -type special \
    -nets {VDD VSS} -check_pg_ports \
    -out_file $var(stage_reports)/final_opt_pg_connectivity.rpt
check_drc -limit 10000 \
    -out_file $var(stage_reports)/final_opt_routing_drc.rpt
time_design -post_route \
    -report_dir $var(stage_reports) \
    -report_prefix final_opt_setup
report_clock_trees -summary \
    -out_file $var(stage_reports)/final_opt_clock_tree.rpt
report_skew_groups -summary \
    -out_file $var(stage_reports)/final_opt_skew_groups.rpt
puts "Instances: [llength [get_db insts]]"
all_registers -cells
sizeof_collection [all_registers -cells]
puts "Registers: [sizeof_collection [all_registers -cells]]"
write_db dbs/post_route_opt.db
