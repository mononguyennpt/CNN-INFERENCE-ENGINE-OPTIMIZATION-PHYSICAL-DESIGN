#=====================================================================================
# Design name : CNN INTERFACE ENGINE
# Top module  : CNN_Inference_Engine
# Frequency   : 140 MHz
# Core size   : 2736.6 x 2736.0 um
# File        : finish.tcl
# Output stage: filler.db
# Tools       : Cadence Innovus
# Technology  : 45 nm - GPDK045
# Author      : Nguyen Phu Trong
#=====================================================================================


source [file join [file dirname [file normalize [info script]]] setup.tcl]
pd_begin filler {post_route_opt.db} {filler.db}

file mkdir $var(stage_reports)

# FILLER INSERTION
set var(filler_cells) {FILL64 FILL32 FILL16 FILL8 FILL4 FILL2}

set before_filler [llength [get_db insts]]

add_fillers \
    -base_cells $var(filler_cells) \
    -prefix FILLER \
    -fill_gap \
    -check_drc true

time_design -post_route -hold -setup

set after_filler [llength [get_db insts]]

puts "Instances before filler : $before_filler"
puts "Instances after pass 1  : $after_filler"
puts "Pass 1 instance increase: [expr {$after_filler - $before_filler}]"

# FILLER GAP INSERTION
set var(filler_cells) {FILL64 FILL32 FILL16 FILL8 FILL4 FILL2 FILL1}

add_fillers \
    -base_cells $var(filler_cells) \
    -prefix FILLER_GAP \
    -fill_gap \
    -check_drc true

set final_instances [llength [get_db insts]]

puts "Final instances         : $final_instances"
puts "Pass 2 instance increase: [expr {$final_instances - $after_filler}]"
puts "Total instance increase : [expr {$final_instances - $before_filler}]"

# FINAL PHYSICAL VERIFICATION
check_place
check_pin_assignment > [file join $var(stage_reports) final_pins.rpt]

check_connectivity \
    -type regular \
    -out_file [file join $var(stage_reports) final_signal_connectivity.rpt]

check_connectivity \
    -type special \
    -nets {VDD VSS} \
    -check_pg_ports \
    -out_file [file join $var(stage_reports) final_pg_connectivity.rpt]

check_drc \
    -limit 10000 \
    -out_file [file join $var(stage_reports) final_routing_drc.rpt]

check_antenna \
    -use all \
    -out_file [file join $var(stage_reports) final_antenna.rpt]

write_db [file join $var(dbs) filler.db]

# FINAL REPORTS

#Final timing report
redirect [file join $var(stage_reports) final_time_design.rpt] {
    time_design -post_route -setup -hold \
        -report_dir $var(stage_reports) -report_prefix final_post_filler
}

# Final area report
report_area > [file join $var(stage_reports) final_area.rpt]

# Final design summary
report_design > [file join $var(stage_reports) final_design.rpt]

# Final post-route average power estimation
set_db power_method static
set_db power_report_statistics true

report_power \
    -view VIEW_SETUP \
    -out_file [file join $var(stage_reports) final_power.rpt]

# filler.db was written after physical verification above; do not overwrite it.

