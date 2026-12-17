onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -format Logic -radix hexadecimal /tbw_branches/uut/clk
add wave -noupdate -format Literal -radix hexadecimal /tbw_branches/uut/inw0
add wave -noupdate -format Literal -radix hexadecimal /tbw_branches/uut/inw1
add wave -noupdate -format Literal -radix hexadecimal /tbw_branches/uut/outw0
add wave -noupdate -format Literal -radix hexadecimal /tbw_branches/uut/aluop
add wave -noupdate -format Literal -radix hexadecimal /tbw_branches/uut/aluresult
add wave -noupdate -format Logic -radix hexadecimal /tbw_branches/uut/branch
add wave -noupdate -format Literal -radix hexadecimal /tbw_branches/uut/instr
add wave -noupdate -format Literal -radix hexadecimal /tbw_branches/uut/memdataout
add wave -noupdate -format Logic -radix hexadecimal /tbw_branches/uut/memwr
add wave -noupdate -format Logic -radix hexadecimal /tbw_branches/uut/mem2reg
add wave -noupdate -format Literal -radix hexadecimal /tbw_branches/uut/new_pc
add wave -noupdate -format Literal -radix hexadecimal /tbw_branches/uut/pc
add wave -noupdate -format Literal -radix hexadecimal /tbw_branches/uut/rddata1
add wave -noupdate -format Literal -radix hexadecimal /tbw_branches/uut/rddata2
add wave -noupdate -format Logic -radix hexadecimal /tbw_branches/uut/regdest
add wave -noupdate -format Logic -radix hexadecimal /tbw_branches/uut/regtarget
add wave -noupdate -format Logic -radix hexadecimal /tbw_branches/uut/regwr
add wave -noupdate -format Literal -radix hexadecimal /tbw_branches/uut/targetreg
add wave -noupdate -format Literal -radix hexadecimal /tbw_branches/uut/wrdata
add wave -noupdate -format Literal -radix hexadecimal /tbw_branches/uut/wrreg
add wave -noupdate -format Logic -radix hexadecimal /tbw_branches/uut/n
add wave -noupdate -format Logic -radix hexadecimal /tbw_branches/uut/ov
add wave -noupdate -format Logic -radix hexadecimal /tbw_branches/uut/z
add wave -noupdate -format Logic -radix hexadecimal /tbw_branches/uut/c
add wave -noupdate -format Logic -radix hexadecimal /tbw_branches/uut/ce_n
add wave -noupdate -format Logic -radix hexadecimal /tbw_branches/uut/ce_ov
add wave -noupdate -format Logic -radix hexadecimal /tbw_branches/uut/ce_z
add wave -noupdate -format Logic -radix hexadecimal /tbw_branches/uut/ce_c
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ps} 0}
configure wave -namecolwidth 191
configure wave -valuecolwidth 100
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
WaveRestoreZoom {999050 ps} {1001893 ps}
