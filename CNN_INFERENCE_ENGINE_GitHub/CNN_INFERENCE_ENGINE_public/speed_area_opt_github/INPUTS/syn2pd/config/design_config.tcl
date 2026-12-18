# Portable configuration for the recovered Innovus implementation flow.
# Set CNN_PDK_ROOT to an authorized GPDK045 installation.
set CONFIG_DIR [file dirname [file normalize [info script]]]
set HANDOFF_DIR [file dirname $CONFIG_DIR]
set PROJECT_ROOT [file normalize [file join $HANDOFF_DIR .. .. ..]]
set DESIGN_NAME CNN_Inference_Engine
set TARGET_FREQ_MHZ 140
set CLOCK_PERIOD_NS 7.142857
set CLOCK_NAME cnn_clk
set CLOCK_PORT clk
set POWER_NET VDD
set GROUND_NET VSS
set MAX_CPUS 8

set NETLIST_FILE [file join $HANDOFF_DIR netlist cnn_140mhz_mapped.v]
if {[info exists ::env(CNN_NETLIST)] && $::env(CNN_NETLIST) ne ""} {
    set NETLIST_FILE [file normalize $::env(CNN_NETLIST)]
}
set SDC_FILE [file join $HANDOFF_DIR constraints cnn_140mhz.sdc]
set MMMC_FILE [file join $CONFIG_DIR mmmc.tcl]

if {![info exists ::env(CNN_PDK_ROOT)] || $::env(CNN_PDK_ROOT) eq ""} {
    error "Set CNN_PDK_ROOT to the authorized GPDK installation before starting Innovus."
}
set PDK_ROOT [file normalize $::env(CNN_PDK_ROOT)]
set LIB_DIR [file join $PDK_ROOT LIBS GPDK045 timing]
set LIB_SLOW [file join $LIB_DIR slow.lib]
set LIB_TYPICAL [file join $LIB_DIR typical.lib]
set LIB_FAST [file join $LIB_DIR fast.lib]
set LEF_FILE [file join $PDK_ROOT LIBS GPDK045 gsclib045.lef]
set TECH_DIR [file join $PDK_ROOT TECH]
set CAP_TABLE [file join $TECH_DIR capTable]
set QRC_TECH_FILE [file join $TECH_DIR qrcTechFile]
set QRC_CONF [file join $TECH_DIR qrc.conf]
set MAP_FILE [file join $TECH_DIR mapFile]
