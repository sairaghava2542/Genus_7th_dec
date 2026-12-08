
write_template -outfile run_7th_DEC.tcl
ls
set DESIGN dtmf_recvr_core
set SYN_EFF medium
set MAP_EFF medium
set OPT_EFF medium
set DATE [clock format [clock seconds] -format "%b%d-%T"]
set _OUTPUTS_PATH outputs_${DATE}
set _REPORTS_PATH reports_${DATE}
set _LOG_PATH logs_${DATE}
set_attribute init_lib_search_path {. ../LIB} /
set_attribute script_search_path {. ../scripts} /

::legacy::set_attribute common_ui false

set_attribute init_lib_search_path {. ../LIB} /
set_attribute script_search_path {. ../scripts} /
set_attribute init_hdl_search_path {. ../RTL}


if {![file exists ${_LOG_PATH}]} {
file mkdir ${_LOG_PATH}
puts "Creating directory ${_LOG_PATH}"
}
if {![file exists ${_OUTPUTS_PATH}]} {
file mkdir ${_OUTPUTS_PATH}
puts "Creating directory ${_OUTPUTS_PATH}"
}
if {![file exists ${_REPORTS_PATH}]} {
file mkdir ${_REPORTS_PATH}
puts "Creating directory ${_REPORTS_PATH}"
}


set_attribute syn_generic_effort $SYN_EFF
set_attribute syn_map_effort $MAP_EFF
set_attribute syn_opt_effort $OPT_EFF
f
set_attribute information_level 9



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

time_info Elaboration
check_design -unresolved


read_sdc ../Constraints/dtmf_recvr_core_gate.sdc

report timing -lint


#The following commands create user cost groups. If clocks are defined by reading in sdc
#constraints then cost groups are automatically created for each of these clocks and path
#grouped into these groups.

if {[llength [all::all_seqs]] > 0} {
define_cost_group -name I2C -design $DESIGN
define_cost_group -name C2O -design $DESIGN
define_cost_group -name C2C -design $DESIGN
path_group -from [all::all_seqs] -to [all::all_seqs]
-group C2C -name C2C
path_group -from [all::all_seqs] -to [all::all_outs]
-group C2O -name C2O
path_group -from [all::all_inps] -to [all::all_seqs]
-group I2C -name I2C
}
define_cost_group -name I2O -design $DESIGN
path_group -from [all::all_inps] -to [all::all_outs]
-group I2O -name I2O


14. The following commands perform generic synthesis and global mapping:
syn_generic
syn_map


15. The following command generates a LEC dofile for logic verification:
write_hdl -lec > ${_OUTPUTS_PATH}/${DESIGN}_intermediate_with_lec.v
write_hdl  > ${_OUTPUTS_PATH}/${DESIGN}_intermediate.v
write_do_lec -revised_design
${_OUTPUTS_PATH}/${DESIGN}_intermediate.v -logfile
${_LOG_PATH}/rtl2intermediate.lec.log >
${_OUTPUTS_PATH}/rtl2intermediate.lec.do

16. The following command executes gate level optimization:
syn_opt
17. After synthesis , the following reports are generated using command ‘report’:
write_hdl >${_OUTPUTS_PATH}/${DESIGN}.v

write_script > ${_OUTPUTS_PATH}/${DESIGN}.script

report qor > $_REPORTS_PATH/${DESIGN}_qor.rpt
report area > $_REPORTS_PATH/${DESIGN}_area.rpt
report datapath >$_REPORTS_PATH/${DESIGN}_datapath_incr.rpt
report messages > $_REPORTS_PATH/${DESIGN}_messages.rpt
report gates > $_REPORTS_PATH/${DESIGN}_gates.rpt 





#The reports are written to the $_REPORTS_PATH directory. It will contain all the#
#area/timing/qor/gates/power reports. Review the directory and open the
# QOR report to get a summary of the results.

# 18. The following commands write out the database after ‘syn_generic’, ‘syn_map’, and
 # ‘syn_opt’:
write_db -to_file ${DESIGN}_generic.db
write_db -to_file ${DESIGN}_map.db
write_db -to_file ${DESIGN}_incr.db

#  19. The following commands save a snapshot of the design and dump the sdc file from Genus.
To restore design you will have to source the *rc_setup.tcl which is written as part of
write_design command.
write_design -basename ${_OUTPUTS_PATH}/${DESIGN}_m
write_sdc > ${_OUTPUTS_PATH}/${DESIGN}_m.sdc


20. The following command performs the second logical verification between the synthesized
netlist (after global mapping) and the synthesized netlist (after incremental optimization):
write_do_lec -golden_design
${_OUTPUTS_PATH}/${DESIGN}_intermediate.v -revised_design
${_OUTPUTS_PATH}/${DESIGN}_m.v -logfile
${_LOG_PATH}/intermediate2final.lec.log >
${_OUTPUTS_PATH}/intermediate2final.lec.do



