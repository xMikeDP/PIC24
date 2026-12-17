onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -format Logic -radix hexadecimal /tbw_specific/uut/clk
add wave -noupdate -format Literal -radix hexadecimal /tbw_specific/uut/inw0
add wave -noupdate -format Literal -radix hexadecimal /tbw_specific/uut/inw1
add wave -noupdate -format Literal -radix hexadecimal /tbw_specific/uut/outw0
add wave -noupdate -format Literal -radix hexadecimal /tbw_specific/uut/aluop
add wave -noupdate -format Literal -radix hexadecimal /tbw_specific/uut/aluresult
add wave -noupdate -format Logic -radix hexadecimal /tbw_specific/uut/branch
add wave -noupdate -format Literal -radix hexadecimal /tbw_specific/uut/instr
add wave -noupdate -format Literal -radix hexadecimal /tbw_specific/uut/memdataout
add wave -noupdate -format Logic -radix hexadecimal /tbw_specific/uut/memwr
add wave -noupdate -format Logic -radix hexadecimal /tbw_specific/uut/mem2reg
add wave -noupdate -format Literal -radix hexadecimal /tbw_specific/uut/new_pc
add wave -noupdate -format Literal -radix hexadecimal /tbw_specific/uut/pc
add wave -noupdate -format Literal -radix hexadecimal /tbw_specific/uut/rddata1
add wave -noupdate -format Literal -radix hexadecimal /tbw_specific/uut/rddata2
add wave -noupdate -format Logic -radix hexadecimal /tbw_specific/uut/regdest
add wave -noupdate -format Logic -radix hexadecimal /tbw_specific/uut/regtarget
add wave -noupdate -format Logic -radix hexadecimal /tbw_specific/uut/regwr
add wave -noupdate -format Literal -radix hexadecimal /tbw_specific/uut/targetreg
add wave -noupdate -format Literal -radix hexadecimal /tbw_specific/uut/wrdata
add wave -noupdate -format Literal -radix hexadecimal /tbw_specific/uut/wrreg
add wave -noupdate -format Logic -radix hexadecimal /tbw_specific/uut/n
add wave -noupdate -format Logic -radix hexadecimal /tbw_specific/uut/ov
add wave -noupdate -format Logic -radix hexadecimal /tbw_specific/uut/z
add wave -noupdate -format Logic -radix hexadecimal /tbw_specific/uut/c
add wave -noupdate -format Logic -radix hexadecimal /tbw_specific/uut/ce_n
add wave -noupdate -format Logic -radix hexadecimal /tbw_specific/uut/ce_ov
add wave -noupdate -format Logic -radix hexadecimal /tbw_specific/uut/ce_z
add wave -noupdate -format Logic -radix hexadecimal /tbw_specific/uut/ce_c
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {155761 ps} 0}
configure wave -namecolwidth 203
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
WaveRestoreZoom {0 ps} {609515 ps}
