onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -format Logic -radix hexadecimal /tbw_zero/uut/clk
add wave -noupdate -format Literal -radix hexadecimal /tbw_zero/uut/inw0
add wave -noupdate -format Literal -radix hexadecimal /tbw_zero/uut/inw1
add wave -noupdate -format Literal -radix hexadecimal /tbw_zero/uut/outw0
add wave -noupdate -format Literal -radix hexadecimal /tbw_zero/uut/aluop
add wave -noupdate -format Literal -radix hexadecimal /tbw_zero/uut/aluresult
add wave -noupdate -format Logic -radix hexadecimal /tbw_zero/uut/branch
add wave -noupdate -format Literal -radix hexadecimal /tbw_zero/uut/instr
add wave -noupdate -format Literal -radix hexadecimal /tbw_zero/uut/memdataout
add wave -noupdate -format Logic -radix hexadecimal /tbw_zero/uut/memwr
add wave -noupdate -format Logic -radix hexadecimal /tbw_zero/uut/mem2reg
add wave -noupdate -format Literal -radix hexadecimal /tbw_zero/uut/new_pc
add wave -noupdate -format Literal -radix hexadecimal /tbw_zero/uut/pc
add wave -noupdate -format Literal -radix hexadecimal /tbw_zero/uut/rddata1
add wave -noupdate -format Literal -radix hexadecimal /tbw_zero/uut/rddata2
add wave -noupdate -format Logic -radix hexadecimal /tbw_zero/uut/regdest
add wave -noupdate -format Logic -radix hexadecimal /tbw_zero/uut/regtarget
add wave -noupdate -format Logic -radix hexadecimal /tbw_zero/uut/regwr
add wave -noupdate -format Literal -radix hexadecimal /tbw_zero/uut/targetreg
add wave -noupdate -format Literal -radix hexadecimal /tbw_zero/uut/wrdata
add wave -noupdate -format Literal -radix hexadecimal /tbw_zero/uut/wrreg
add wave -noupdate -format Logic -radix hexadecimal /tbw_zero/uut/n
add wave -noupdate -format Logic -radix hexadecimal /tbw_zero/uut/ov
add wave -noupdate -format Logic -radix hexadecimal /tbw_zero/uut/z
add wave -noupdate -format Logic -radix hexadecimal /tbw_zero/uut/c
add wave -noupdate -format Logic -radix hexadecimal /tbw_zero/uut/ce_n
add wave -noupdate -format Logic -radix hexadecimal /tbw_zero/uut/ce_ov
add wave -noupdate -format Logic -radix hexadecimal /tbw_zero/uut/ce_z
add wave -noupdate -format Logic -radix hexadecimal /tbw_zero/uut/ce_c
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {129865 ps} 0}
configure wave -namecolwidth 150
configure wave -valuecolwidth 154
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {3248687 ps}
