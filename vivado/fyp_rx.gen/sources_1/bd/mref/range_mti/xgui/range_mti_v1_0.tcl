# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "CW" -parent ${Page_0}
  ipgui::add_param $IPINST -name "LB" -parent ${Page_0}
  ipgui::add_param $IPINST -name "MF" -parent ${Page_0}
  ipgui::add_param $IPINST -name "NFFT" -parent ${Page_0}
  ipgui::add_param $IPINST -name "RB" -parent ${Page_0}
  ipgui::add_param $IPINST -name "RMAX" -parent ${Page_0}


}

proc update_PARAM_VALUE.CW { PARAM_VALUE.CW } {
	# Procedure called to update CW when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.CW { PARAM_VALUE.CW } {
	# Procedure called to validate CW
	return true
}

proc update_PARAM_VALUE.LB { PARAM_VALUE.LB } {
	# Procedure called to update LB when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.LB { PARAM_VALUE.LB } {
	# Procedure called to validate LB
	return true
}

proc update_PARAM_VALUE.MF { PARAM_VALUE.MF } {
	# Procedure called to update MF when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.MF { PARAM_VALUE.MF } {
	# Procedure called to validate MF
	return true
}

proc update_PARAM_VALUE.NFFT { PARAM_VALUE.NFFT } {
	# Procedure called to update NFFT when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.NFFT { PARAM_VALUE.NFFT } {
	# Procedure called to validate NFFT
	return true
}

proc update_PARAM_VALUE.RB { PARAM_VALUE.RB } {
	# Procedure called to update RB when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.RB { PARAM_VALUE.RB } {
	# Procedure called to validate RB
	return true
}

proc update_PARAM_VALUE.RMAX { PARAM_VALUE.RMAX } {
	# Procedure called to update RMAX when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.RMAX { PARAM_VALUE.RMAX } {
	# Procedure called to validate RMAX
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

proc update_MODELPARAM_VALUE.RMAX { MODELPARAM_VALUE.RMAX PARAM_VALUE.RMAX } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.RMAX}] ${MODELPARAM_VALUE.RMAX}
}

proc update_MODELPARAM_VALUE.RB { MODELPARAM_VALUE.RB PARAM_VALUE.RB } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.RB}] ${MODELPARAM_VALUE.RB}
}

proc update_MODELPARAM_VALUE.MF { MODELPARAM_VALUE.MF PARAM_VALUE.MF } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.MF}] ${MODELPARAM_VALUE.MF}
}

proc update_MODELPARAM_VALUE.CW { MODELPARAM_VALUE.CW PARAM_VALUE.CW } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.CW}] ${MODELPARAM_VALUE.CW}
}

