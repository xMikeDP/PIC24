onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -format Logic -radix hexadecimal /tbw_all/clk
add wave -noupdate -format Literal -radix hexadecimal /tbw_all/inw0
add wave -noupdate -format Literal -radix hexadecimal /tbw_all/inw1
add wave -noupdate -format Literal -radix hexadecimal /tbw_all/outw0
add wave -noupdate -format Literal -radix hexadecimal /tbw_all/uut/aluop
add wave -noupdate -format Literal -radix hexadecimal /tbw_all/uut/aluresult
add wave -noupdate -format Logic -radix hexadecimal /tbw_all/uut/branch
add wave -noupdate -format Literal -radix hexadecimal /tbw_all/uut/instr
add wave -noupdate -format Literal -radix hexadecimal /tbw_all/uut/memdataout
add wave -noupdate -format Logic -radix hexadecimal /tbw_all/uut/memwr
add wave -noupdate -format Logic -radix hexadecimal /tbw_all/uut/mem2reg
add wave -noupdate -format Literal -radix hexadecimal /tbw_all/uut/new_pc
add wave -noupdate -format Literal -radix hexadecimal /tbw_all/uut/pc
add wave -noupdate -format Literal -radix hexadecimal /tbw_all/uut/rddata1
add wave -noupdate -format Literal -radix hexadecimal /tbw_all/uut/rddata2
add wave -noupdate -format Logic -radix hexadecimal /tbw_all/uut/regdest
add wave -noupdate -format Logic -radix hexadecimal /tbw_all/uut/regtarget
add wave -noupdate -format Logic -radix hexadecimal /tbw_all/uut/regwr
add wave -noupdate -format Literal -radix hexadecimal /tbw_all/uut/targetreg
add wave -noupdate -format Literal -radix hexadecimal /tbw_all/uut/wrdata
add wave -noupdate -format Literal -radix hexadecimal /tbw_all/uut/wrreg
add wave -noupdate -format Logic -radix hexadecimal /tbw_all/uut/n
add wave -noupdate -format Logic -radix hexadecimal /tbw_all/uut/ov
add wave -noupdate -format Logic -radix hexadecimal /tbw_all/uut/z
add wave -noupdate -format Logic -radix hexadecimal /tbw_all/uut/c
add wave -noupdate -format Logic -radix hexadecimal /tbw_all/uut/ce_n
add wave -noupdate -format Logic -radix hexadecimal /tbw_all/uut/ce_ov
add wave -noupdate -format Logic -radix hexadecimal /tbw_all/uut/ce_z
add wave -noupdate -format Logic -radix hexadecimal /tbw_all/uut/ce_c
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {179172 ps} 0}
configure wave -namecolwidth 186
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
WaveRestoreZoom {0 ps} {4200 ns}
