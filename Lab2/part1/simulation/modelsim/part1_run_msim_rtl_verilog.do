transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog -vlog01compat -work work +incdir+D:/QUATUS/Lab2/part1 {D:/QUATUS/Lab2/part1/de10_lite_golden_top.v}

