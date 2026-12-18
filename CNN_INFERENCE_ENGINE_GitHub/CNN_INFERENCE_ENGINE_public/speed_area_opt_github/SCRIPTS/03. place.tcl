#=====================================================================================
# Design name : CNN INTERFACE ENGINE
# Frequency   : 140 MHz
# Area        : 2736.6 x 2736.0 micrometer
# File        : place_initial.tcl
# Output stage: place_initial.db
# # Tools       : Cadence Innovus
# Technology  : 45 nm - GPDK045
# Author      : Nguyen Phu Trong
#=====================================================================================
#*************************************************************************************
#In placement step, I have split this stage into 2 phase: place_initial and post_place
#When doing placement, bad results are inevitable
#Fist stage is place_initial.db and the final is place.db
#*************************************************************************************

source [file join [file dirname [file normalize [info script]]] setup.tcl]
pd_begin place {floorplan.db} {place_initial.db}

report_area > $var(stage_reports)/pre_place_area.rpt
report_design > $var(stage_reports)/pre_place_design.rpt
report_timing > $var(stage_reports)/pre_place_setup.rpt
report_timing -early > $var(stage_reports)/pre_place_hold.rpt
clear
time_design -pre_place -report_dir $var(stage_reports) -report_prefix pre_place_setup -drv_report
time_design -pre_place -hold -report_dir $var(stage_reports) -report_prefix pre_place_hold

set_db place_global_place_io_pins true

place_opt_design -report_dir $var(stage_reports) -report_prefix initial_place

write_db dbs/place_initial.db
