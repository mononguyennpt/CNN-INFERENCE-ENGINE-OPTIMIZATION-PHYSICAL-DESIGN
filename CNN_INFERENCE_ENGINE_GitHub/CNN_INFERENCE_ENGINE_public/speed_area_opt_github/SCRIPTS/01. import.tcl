#================================================================
# Design name : CNN INTERFACE ENGINE
# Frequency   : 140 MHz
# Area        : 2736.6 x 2736.0 micrometer
# File        : import.tcl
# Stage       : import.db
# Tools       : Cadence Innovus
# Technology  : 45 nm - GPDK045
# Author      : Nguyen Phu Trong
#=================================================================

source [file join [file dirname [file normalize [info script]]] setup.tcl]
# Fail early when the private netlist or required PDK inputs are absent.
foreach key {netlist sdc mmmc lef lib_slow lib_fast cap_table qrc_tech_file} {
    if {![file exists $var($key)]} {
        error "Missing required input ($key): $var($key)"
    }
}
pd_begin import {} {import.db}

read_mmmc $var(mmmc)

read_physical -lef [list $var(lef)]
read_netlist $var(netlist) -top $var(top)
set_db init_power_nets $var(power_net)
set_db init_ground_nets $var(ground_net)
init_design

set_db design_process_node 45

report_area
report_analysis_views
report_clocks
check_design -type {library netlist timing extract_rc} \
    -format table \
    -out_file $var(reports)/$var(stage)/check_design.rpt

set var(import45_dir) [file join $var(reports) import_45nm]
file mkdir $var(import45_dir)/setup
file mkdir $var(import45_dir)/hold
time_design -pre_place \
    -report_dir $var(import45_dir)/setup
time_design -pre_place -hold \
    -report_dir $var(import45_dir)/hold

write_db $var(dbs)/import.db -sdc
