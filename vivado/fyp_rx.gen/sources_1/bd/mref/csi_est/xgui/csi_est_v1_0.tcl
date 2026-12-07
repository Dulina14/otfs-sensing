# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "AW" -parent ${Page_0}
  ipgui::add_param $IPINST -name "LB" -parent ${Page_0}
  ipgui::add_param $IPINST -name "LF" -parent ${Page_0}
  ipgui::add_param $IPINST -name "NFFT" -parent ${Page_0}
  ipgui::add_param $IPINST -name "QW" -parent ${Page_0}


}

proc update_PARAM_VALUE.AW { PARAM_VALUE.AW } {
	# Procedure called to update AW when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.AW { PARAM_VALUE.AW } {
	# Procedure called to validate AW
	return true
}

proc update_PARAM_VALUE.LB { PARAM_VALUE.LB } {
	# Procedure called to update LB when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.LB { PARAM_VALUE.LB } {
	# Procedure called to validate LB
	return true
}

proc update_PARAM_VALUE.LF { PARAM_VALUE.LF } {
	# Procedure called to update LF when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.LF { PARAM_VALUE.LF } {
	# Procedure called to validate LF
	return true
}

proc update_PARAM_VALUE.NFFT { PARAM_VALUE.NFFT } {
	# Procedure called to update NFFT when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.NFFT { PARAM_VALUE.NFFT } {
	# Procedure called to validate NFFT
	return true
}

proc update_PARAM_VALUE.QW { PARAM_VALUE.QW } {
	# Procedure called to update QW when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.QW { PARAM_VALUE.QW } {
	# Procedure called to validate QW
	return true
}


proc update_MODELPARAM_VALUE.NFFT { MODELPARAM_VALUE.NFFT PARAM_VALUE.NFFT } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.NFFT}] ${MODELPARAM_VALUE.NFFT}
}

proc update_MODELPARAM_VALUE.LB { MODELPARAM_VALUE.LB PARAM_VALUE.LB } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.LB}] ${MODELPARAM_VALUE.LB}
}

proc update_MODELPARAM_VALUE.LF { MODELPARAM_VALUE.LF PARAM_VALUE.LF } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.LF}] ${MODELPARAM_VALUE.LF}
}

proc update_MODELPARAM_VALUE.QW { MODELPARAM_VALUE.QW PARAM_VALUE.QW } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.QW}] ${MODELPARAM_VALUE.QW}
}

proc update_MODELPARAM_VALUE.AW { MODELPARAM_VALUE.AW PARAM_VALUE.AW } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.AW}] ${MODELPARAM_VALUE.AW}
}

