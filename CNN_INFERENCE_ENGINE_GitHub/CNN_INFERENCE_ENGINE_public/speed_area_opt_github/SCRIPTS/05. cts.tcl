#=====================================================================================
# Design name : CNN INTERFACE ENGINE
# Frequency   : 140 MHz
# Area        : 2736.6 x 2736.0 micrometer
# File        : cts.tcl
# Output stage: cts.db
# Tools       : Cadence Innovus
# Technology  : 45 nm - GPDK045
# Author      : Nguyen Phu Trong
#=====================================================================================

source [file join [file dirname [file normalize [info script]]] setup.tcl]

pd_begin cts {place.db} {cts_initial.db cts_opt.db cts.db}

# STEP 1: PRE-CTS CHECKS

check_place
check_pin_assignment


# STEP 2: CLOCK TREE CONFIGURATION

set var(cts_spec) [file join $var(stage_reports) cts_spec_initial.tcl]

create_clock_tree_spec -out_file $var(cts_spec)

set cts_buffers {
    CLKBUFX2 CLKBUFX3 CLKBUFX4 CLKBUFX6
    CLKBUFX8 CLKBUFX12 CLKBUFX16 CLKBUFX20
}

set cts_inverters {
    CLKINVX1 CLKINVX2 CLKINVX3 CLKINVX4
    CLKINVX6 CLKINVX8 CLKINVX12 CLKINVX16
    CLKINVX20
}

set_db cts_buffer_cells $cts_buffers
set_db cts_inverter_cells $cts_inverters

set_db cts_target_skew 0.100
set_db cts_target_max_transition_time 0.150

source $var(cts_spec)

clock_opt_design -check_cts_config


# STEP 3: INITIAL CLOCK TREE SYNTHESIS

clock_opt_design -cts \
    -report_dir $var(stage_reports) \
    -report_prefix initial_cts

# Checkpoint 1: Initial CTS database
write_db $var(dbs)/cts_initial.db

report_clock_trees -summary \
    -out_file [file join $var(stage_reports) initial_clock_tree.rpt]

report_skew_groups -summary \
    -out_file [file join $var(stage_reports) initial_skew.rpt]

report_timing -late -view VIEW_SETUP -max_paths 3
report_timing -early -view VIEW_HOLD -max_paths 3

check_place
report_clocks -view VIEW_SETUP

# STEP 4: POST-CTS SETUP OPTIMIZATION

opt_design -post_cts -setup \
    -report_dir $var(stage_reports) \
    -report_prefix postcts_setup

# STEP 5: POST-CTS HOLD OPTIMIZATION

opt_design -post_cts -hold \
    -report_dir $var(stage_reports) \
    -report_prefix postcts_hold

report_clock_trees -summary \
    -out_file [file join $var(stage_reports) final_clock_tree.rpt]

report_skew_groups -summary \
    -out_file [file join $var(stage_reports) final_skew_groups.rpt]

# Checkpoint 2: Post-CTS optimized database
write_db $var(dbs)/cts_opt.db

# STEP 6: FINAL CTS VERIFICATION

check_place
check_pin_assignment

check_connectivity -type special \
    -nets {VDD VSS} \
    -check_pg_ports \
    -out_file [file join $var(stage_reports) final_cts_pg.rpt]

check_drc

report_timing -late -view VIEW_SETUP \
    -max_paths 1 -path_type summary

report_timing -early -view VIEW_HOLD \
    -max_paths 1 -path_type summary

# Final CTS database
write_db $var(dbs)/cts.db

redirect $var(stage_reports)/final_time_design_cts.rpt {
    time_design -post_cts -hold -setup
}

# CTS STAGE COMPLETED 
