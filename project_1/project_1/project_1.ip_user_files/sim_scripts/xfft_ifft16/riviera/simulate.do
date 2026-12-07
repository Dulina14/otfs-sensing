transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

asim +access +r +m+xfft_ifft16  -L xil_defaultlib -L xpm -L xbip_utils_v3_0_16 -L axi_utils_v2_0_12 -L c_reg_fd_v12_0_12 -L xbip_dsp48_wrapper_v3_0_7 -L xbip_pipe_v3_0_12 -L c_addsub_v12_0_22 -L c_shift_ram_v12_0_21 -L mult_gen_v12_0_25 -L floating_point_v7_1_22 -L cmpy_v6_0_28 -L xfft_v9_1_16 -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.xfft_ifft16 xil_defaultlib.glbl

do {xfft_ifft16.udo}

run 1000ns

endsim

quit -force
