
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
set_attribute common_ui false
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
set_attribute information_level 9
set_attribute library
{ ../LIB/slow.lib ../LIB/pll.lib ../LIB/CDK_S128x16.lib .
./LIB/CDK_S256x16.lib
../LIB/CDK_R512x16.lib} /
set_attribute lef_library
{ ../LEF/gsclib045_tech.lef ../LEF/gsclib045_macro.lef ../L
EF/pll.lef
../LEF/CDK_S128x16.lef ../LEF/CDK_S256x16.lef ../LEF/CDK
_R512x16.lef
}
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
set_attribute library
{ ../LIB/slow.lib ../LIB/pll.lib ../LIB/CDK_S128x16.lib .
./LIB/CDK_S256x16.lib
../LIB/CDK_R512x16.lib} /
set_attribute lef_library
{ ../LEF/gsclib045_tech.lef ../LEF/gsclib045_macro.lef ../L
EF/pll.lef
../LEF/CDK_S128x16.lef ../LEF/CDK_S256x16.lef ../LEF/CDK
_R512x16.lef
}
set_attribute library {../LIB/slow.lib ../LIB/pll.lib ../LIB/CDK_S128x16.lib ../LIB/CDK_S256x16.lib ../LIB/CDK_R512x16.lib }
set_attribute  lef_library {../LEF/gsclib045_tech.lef ../LEF/gsclib045_macro.lef ../LEF/pll.lef ../LEF/CDK_S128x16.lef ../LEF/CDK_S128x16.lef ../LEF/CDK_R512x16.lef }
