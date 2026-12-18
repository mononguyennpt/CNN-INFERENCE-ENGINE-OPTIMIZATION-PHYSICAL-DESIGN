#================================================================
# Design name : CNN INTERFACE ENGINE
# Frequency   : 140 MHz
# Area        : 2736.6 x 2736.0 micrometer
# File        : setup.tcl
# Purpose     : Define and config variables paths in PD flow
# Tools       : Cadence Innovus
# Technology  : 45 nm - GPDK045
# Author      : Nguyen Phu Trong
#=================================================================


set ::pd_script_dir [file dirname [file normalize [info script]]]
source [file join $::pd_script_dir .. INPUTS syn2pd config design_config.tcl]
global var

set var(project_root) $PROJECT_ROOT
set var(pd_root) [file dirname $::pd_script_dir]

set var(scripts) [file join $var(pd_root) SCRIPTS]
set var(config) $CONFIG_DIR
set var(constraints) [file join $HANDOFF_DIR constraints]

set var(run_dir) [file normalize [pwd]]
# Archived reports are immutable; execute stages from a separate run directory.
set archive_root [file normalize $var(pd_root)]
if {$var(run_dir) eq [file normalize $PROJECT_ROOT] ||
    [string first "$archive_root/" "$var(run_dir)/"] == 0} {
    error "Use a dedicated replay working directory, not the archive directories."
}
set var(dbs) [file join $var(run_dir) dbs]
set var(outputs) [file join $var(run_dir) OUTPUTS]
set var(reports) [file join $var(outputs) reports]
set var(logs) [file join $var(outputs) logs]
set var(command_history) [file join $var(run_dir) command_history]
set var(notes) [file join $var(run_dir) notes]

set var(top) $DESIGN_NAME
set var(handoff) $HANDOFF_DIR
set var(netlist) $NETLIST_FILE
set var(sdc) $SDC_FILE
set var(mmmc_handoff) $MMMC_FILE
set var(mmmc) $MMMC_FILE

set var(pdk_root) $PDK_ROOT
set var(lib_dir) $LIB_DIR
set var(lib_slow) $LIB_SLOW
set var(lib_typical) $LIB_TYPICAL
set var(lib_fast) $LIB_FAST
set var(lef) $LEF_FILE

set var(tech_dir) $TECH_DIR
set var(cap_table) $CAP_TABLE
set var(qrc_tech_file) $QRC_TECH_FILE
set var(qrc_conf) $QRC_CONF
set var(map_file) $MAP_FILE

set var(freq_mhz) $TARGET_FREQ_MHZ
set var(period_ns) $CLOCK_PERIOD_NS
set var(clock_name) $CLOCK_NAME
set var(clock_port) $CLOCK_PORT

set var(power_net) $POWER_NET
set var(ground_net) $GROUND_NET

set var(cpu) $MAX_CPUS
set var(stage) pre_import


# New replay directories are created under the current working directory.
foreach key {dbs outputs reports logs command_history notes} {
    file mkdir $var($key)
}
source [file join $::pd_script_dir flow_procs.tcl]
