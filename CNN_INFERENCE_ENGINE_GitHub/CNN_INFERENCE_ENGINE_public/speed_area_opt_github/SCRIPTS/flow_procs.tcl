#================================================================
# Design name : CNN INTERFACE ENGINE
# Frequency   : 140 MHz
# Area        : 2736.6 x 2736.0 micrometer
# File        : flow_pros.tcl
# Tools       : Cadence Innovus
# Technology  : 45 nm - GPDK045
# Author      : Nguyen Phu Trong
#=================================================================

proc pd_begin {stage input outputs} {
    global var
    if {[info exists ::pd_stage_started]} {
        error "Start a fresh Innovus session for each stage"
    }
    set ::pd_stage_started 1
    set var(stage) $stage
    set var(stage_reports) [file join $var(reports) $stage]
    file mkdir $var(stage_reports)
    foreach db $outputs {
        if {[file exists [file join $var(dbs) $db]]} {
            error "Checkpoint already exists: $db. Use a fresh replay directory."
        }
    }
    if {$input ne ""} {
        set checkpoint [file join $var(dbs) $input]
        if {![file exists $checkpoint]} {error "Missing checkpoint: $checkpoint"}
        read_db $checkpoint
        if {[get_db current_design .name] ne $var(top)} {error "Unexpected design top"}
    }
    set_multi_cpu_usage -local_cpu $var(cpu)
    puts "Stage: $stage | Reports: $var(stage_reports)"
}
