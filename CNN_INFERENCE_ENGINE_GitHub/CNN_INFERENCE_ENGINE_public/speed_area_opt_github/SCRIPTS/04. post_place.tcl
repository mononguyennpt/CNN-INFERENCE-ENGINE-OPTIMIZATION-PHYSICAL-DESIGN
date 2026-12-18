#=====================================================================================
# Design name : CNN INTERFACE ENGINE
# Frequency   : 140 MHz
# Area        : 2736.6 x 2736.0 micrometer
# File        : post_place.tcl
# Output stage: place.db
# Tools       : Cadence Innovus
# Technology  : 45 nm - GPDK045
# Author      : Nguyen Phu Trong
#=====================================================================================
#*************************************************************************************
#In placement step, I have split this stage into 2 phase: place_initial and post_place
#When doing placement, bad results are inevitable
#Fist stage is place_initial.db and the final is place.db
#*************************************************************************************

source [file join [file dirname [file normalize [info script]]] setup.tcl]
pd_begin place {place_initial.db} {place_legal.db place.db}

place_detail
check_place
check_pin_assignment

check_connectivity
check_drc
time_design -pre_cts -report_dir $var(stage_reports) -report_prefix verify_place_setup -drv_report
time_design -pre_cts -hold -report_dir $var(stage_reports) -report_prefix verify_place_hold
check_connectivity -type special
check_connectivity -type regular
write_db $var(dbs)/place_legal.db

report_area > $var(stage_reports)/final_place_area.rpt
report_design > $var(stage_reports)/final_place_design.rpt
check_place > $var(stage_reports)/final_place_legality.rpt
check_pin_assignment > $var(stage_reports)/final_place_pins.rpt
check_connectivity -type special > $var(stage_reports)/final_place_pg.rpt
clear
check_connectivity -type special -nets {VDD VSS} -check_pg_ports -out_file $var(stage_reports)/final_place_pg_only.rpt
check_drc -check_only special -ignore_trial_route -out_file $var(stage_reports)/final_place_special_drc.rpt

report_congestion -overflow > $var(stage_reports)/final_place_overflow.rpt
report_congestion -hotspot -num_hotspot 20 > $var(stage_reports)/final_place_hotspot.rpt

write_db $var(dbs)/place.db
