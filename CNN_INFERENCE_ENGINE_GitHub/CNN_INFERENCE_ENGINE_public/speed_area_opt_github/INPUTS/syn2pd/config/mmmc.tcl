source [file join [file dirname [file normalize [info script]]] design_config.tcl]

create_library_set -name LIB_SETUP  -timing [list $LIB_SLOW]

create_library_set -name LIB_HOLD  -timing [list $LIB_FAST]

create_rc_corner -name RC_NOMINAL  -cap_table $CAP_TABLE  -qx_tech_file $QRC_TECH_FILE  -T 25

create_delay_corner -name DC_SETUP  -library_set LIB_SETUP  -rc_corner RC_NOMINAL

create_delay_corner -name DC_HOLD  -library_set LIB_HOLD  -rc_corner RC_NOMINAL

create_constraint_mode -name CM_FUNCTIONAL  -sdc_files [list $SDC_FILE]

create_analysis_view -name VIEW_SETUP  -constraint_mode CM_FUNCTIONAL  -delay_corner DC_SETUP

create_analysis_view -name VIEW_HOLD  -constraint_mode CM_FUNCTIONAL  -delay_corner DC_HOLD

set_analysis_view  -setup [list VIEW_SETUP]  -hold [list VIEW_HOLD]
