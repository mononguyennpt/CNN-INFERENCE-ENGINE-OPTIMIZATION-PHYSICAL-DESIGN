#=====================================================================================
# Design name : CNN INTERFACE ENGINE
# Frequency   : 140 MHz
# Area        : 2736.6 x 2736.0 micrometer
# File        : route.tcl
# Output stage: route.db
# Tools       : Cadence Innovus
# Technology  : 45 nm - GPDK045
# Author      : Nguyen Phu Trong
#=====================================================================================

source [file join [file dirname [file normalize [info script]]] setup.tcl]
pd_begin route {cts.db} {route_inital.db route_pre_hold.db route.db}

check_drc -check_only special \
    -limit 1000 \
    -out_file [file join $var(stage_reports) pre_route_special_drc.rpt]

route_design -global_detail -placement_check
write_db dbs/route_inital.db

check_place

check_connectivity -type regular \
    -out_file [file join $var(stage_reports) initial_route_signal_connectivity.rpt]
#CHECK PG CONNECTIVITY 
check_connectivity -type special \
    -nets {VDD VSS} \
    -check_pg_ports \
    -out_file [file join $var(stage_reports) initial_route_pg_connectivity.rpt]

check_drc -check_only all \
    -limit 10000 \
    -out_file [file join $var(stage_reports) initial_route_drc.rpt]

check_drc \
    -limit 10000 \
    -out_file [file join $var(stage_reports) initial_route_default_drc.rpt]

check_drc -check_only cell \
    -limit 100 \
    -out_file [file join $var(stage_reports) initial_route_cell_drc.rpt]

set_db extract_rc_engine post_route
set_db extract_rc_effort_level medium

extract_rc

set_db timing_analysis_type ocv
set_db timing_analysis_cppr both
puts "Analysis type: [get_db timing_analysis_type]"
puts "CPPR: [get_db timing_analysis_cppr]"
puts "SI Enabled: [get_db delaycal_enable_si]"
puts "RC Engine: [get_db extract_rc_engine]"
puts "RC Effort: [get_db extract_rc_effort_level]"

time_design -post_route \
    -report_dir $var(stage_reports) \
    -report_prefix initial_route_setup
# POST-ROUTE HOLD TIMING CHECK
time_design -post_route -hold \
    -report_dir $var(stage_reports) \
    -report_prefix initial_route_hold
report_clock_trees -summary \
    -out_file [file join $var(stage_reports) initial_route_clock_tree_ocv.rpt]

report_skew_groups -summary \
    -out_file [file join $var(stage_reports) initial_route_skew_groups_ocv.rpt]

write_db [file join $var(dbs) route_pre_hold.db]

opt_design -post_route -hold
time_design -post_route -hold
time_design -post_route 
check_place
check_drc
check_connectivity
write_db dbs/route.db
