 Cadence Genus(TM) Synthesis Solution, Version 21.14-s082_1, built Jun 23 2022 14:32:08

# Date: Tue Dec 08 09:41:37 2026
# Host: rao1-ban (x86_64 w/Linux 4.18.0-348.7.1.el8_5.x86_64) (12cores*24cpus*1physical cpu*Intel(R) Xeon(R) Silver 4410Y 30720KB)
# OS:   CentOS Linux release 8.5.2111

source -run_8th_DEC.tcl
guishow
gui_show
set DESIGN dtmf_recvr_core
set SYN_EFF medium
set MAP_EFF medium
set OPT_EFF medium
set DATE [clock format[clock seconds ]-format "%b%d-%T"]
set DATE [clock format [clock seconds]-format "%b%d-%T"]
set DATE [clock format [clock seconds] -format "%b%d-%T"]
ls'
ls
set _OUTPUTS_PATH outputs_${DATE}
set _REPORTS_PATH reports__${DATE}
set _LOG_PATH logs_${DATE}
set_attribute init_lib_search_path {. ../LIB/}
::legacy::set_attribute common_ui false
@genus:root: 17> ::legacy::set_attribute common_ui false
set_attribute init_lib_search_path {. ../LIB/}
set_attribute init_lib_search_path {. ../LIB/} /
set_attribute script_search_path {. ../scripts}
set_attribute init_hdl_search_path {. ../RTL}
ls
ls
mkdir ${_LOG_PATH}
ls
mkdir ${_OUTPUTS_PATH}
mkdir ${_REPORTS_PATH}
set_attribute syn_generic_effort $SYN_EFF
set_attribute syn_map_effort $MAP_EFF
set_attribute syn_opt_effort $OPT_EFF
set_attribute information_level 9
HSI
his
set_attribute library {../LIB/slow.lib ../LIB/pll.lib ../LIB/CDK_S128x16.lib ../LIB/CDK_S256x16.lib ../LIB/CDK_R512x16.lib }
set_attribute  lef_library {../LEF/gsclib045_tech.lef ../LEF/gsclib045_macro.lef ../LEF/pll.lef ../LEF/CDK_S128x16.lef ../LEF/CDK_S128x16.lef ../LEF/CDK_R512x16.lef }
read_hdl " pllclk.v accum_stat.v alu_32.v arb.v
data_bus_mach.v data_sample_mux.v
decode_i.v decoder.v \
digit_reg.v conv_subreg.v dma.v dtmf_recvr_core.v
execute_i.v m16x16.v mult_32_dp.v \
port_bus_mach.v prog_bus_mach.v ram_128x16_test.v
ram_256x16_test.v results_conv.v spi.v \
tdsp_core_glue.v tdsp_core_mach.v tdsp_core.v
tdsp_data_mux.v tdsp_ds_cs.v test_control.v \
ulaw_lin_conv.v power_manager.v"
elaborate $DESIGN
gui_show
time_info Elaboration
check_design -ALL
check_design -all
check_design -assigns
check_design -assigns
check_design
check_design -unresolved
check_design -undriven
read_sdc ../Constraints/dtmf_recvr_core_gate.sdc
report timing -lint
report timing -lint -verbose
his
report timing -lint -verbose
define_cost_group -name I2C -design $DESIGN
efine_cost_group -name C2O -design $DESIGN
define_cost_group -name C2C -design $DESIGN
path_group -from [all::all_seqs] -to [all::all_seqs]
path_group -from [all::all_seqs] -to [all::all_seqs] -group C2C -name C2C
path_group -from [all::all_seqs] -to [all::all_outs] -group C2O -name C2O
path_group -from [all::all_seqs] -to [all::all_outs] -group C2O name C2O
path_group -from [all::all_inps] -to [all::all_seqs] -group I2C -name I2C
define_cost_group -name C2O -design $DESIGN
path_group -from [all::all_seqs] -to [all::all_outs] -group C2O -name C2O
syn_generic
write_hdl > ${_OUTPUTS_PATH}/${DESIGN}_intermediate.v
write_hdl -lec  > ${_OUTPUTS_PATH}/${DESIGN}_intermediate_with_lec.v
write_sdc > ${_OUTPUTS_PATH}/${DESIGN}_m_intermediate.sdc
write_script > ${_OUTPUTS_PATH}/${DESIGN}.script
report_qor > $_REPORT_PATH/${DESIGN}_qor_intermediate.rpt
report_qor > ${_REPORT_PATH}/${DESIGN}_qor_intermediate.rpt
report_qor > ${_REPORTS_PATH}/${DESIGN}_qor_intermediate.rpt
report_qor > $_REPORTS_PATH/${DESIGN}_qor_intermediate2.rpt
report_area > $_REPORTS_PATH/${DESIGN}_area_intermediate.rpt
report_gates > $_REPORTS_PATH/${DESIGN}_gates_intermediate.rpt
syn_opt
his
syn_map
syn_opt
write_hdl >${_OUTPUTS_PATH}/${DESIGN}.v
write_script > ${_OUTPUTS_PATH}/${DESIGN}.script
report qor > $_REPORTS_PATH/${DESIGN}_qor.rpt
report area > $_REPORTS_PATH/${DESIGN}_area.rpt
report datapath >$_REPORTS_PATH/${DESIGN}_datapath_incr.rpt
report messages > $_REPORTS_PATH/${DESIGN}_messages.rpt
report gates > $_REPORTS_PATH/${DESIGN}_gates.rpt
write_db -to_file ${DESIGN}_generic.db
write_db -to_file ${DESIGN}_map.db
write_db -to_file ${DESIGN}_incr.db
write_design command.
write_design -basename ${_OUTPUTS_PATH}/${DESIGN}_m
write_sdc > ${_OUTPUTS_PATH}/${DESIGN}_m.sdc
rite_do_lec -revised_design
${_OUTPUTS_PATH}/${DESIGN}_intermediate.v -logfile
${_LOG_PATH}/rtl2intermediate.lec.log >
his
write_hdl >${_OUTPUTS_PATH}/${DESIGN}.v
write_hdl > ${_OUTPUTS_PATH}/${DESIGN}.v
his
his > 08DEC_SYN.tcl
redirect his > his_SYN.rpt
redirect his > his_SYN.tcl
exit
