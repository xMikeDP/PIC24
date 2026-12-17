onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -format Logic -radix hexadecimal /tbw_negative/uut/clk
add wave -noupdate -format Literal -radix hexadecimal /tbw_negative/uut/inw0
add wave -noupdate -format Literal -radix hexadecimal /tbw_negative/uut/inw1
add wave -noupdate -format Literal -radix hexadecimal /tbw_negative/uut/outw0
add wave -noupdate -format Literal -radix hexadecimal /tbw_negative/uut/aluop
add wave -noupdate -format Literal -radix hexadecimal /tbw_negative/uut/aluresult
add wave -noupdate -format Logic -radix hexadecimal /tbw_negative/uut/branch
add wave -noupdate -format Literal -radix hexadecimal /tbw_negative/uut/instr
add wave -noupdate -format Literal -radix hexadecimal /tbw_negative/uut/memdataout
add wave -noupdate -format Logic -radix hexadecimal /tbw_negative/uut/memwr
add wave -noupdate -format Logic -radix hexadecimal /tbw_negative/uut/mem2reg
add wave -noupdate -format Literal -radix hexadecimal /tbw_negative/uut/new_pc
add wave -noupdate -format Literal -radix hexadecimal /tbw_negative/uut/pc
add wave -noupdate -format Literal -radix hexadecimal /tbw_negative/uut/rddata1
add wave -noupdate -format Literal -radix hexadecimal /tbw_negative/uut/rddata2
add wave -noupdate -format Logic -radix hexadecimal /tbw_negative/uut/regdest
add wave -noupdate -format Logic -radix hexadecimal /tbw_negative/uut/regtarget
add wave -noupdate -format Logic -radix hexadecimal /tbw_negative/uut/regwr
add wave -noupdate -format Literal -radix hexadecimal /tbw_negative/uut/targetreg
add wave -noupdate -format Literal -radix hexadecimal /tbw_negative/uut/wrdata
add wave -noupdate -format Literal -radix hexadecimal /tbw_negative/uut/wrreg
add wave -noupdate -format Logic -radix hexadecimal /tbw_negative/uut/n
add wave -noupdate -format Logic -radix hexadecimal /tbw_negative/uut/ov
add wave -noupdate -format Logic -radix hexadecimal /tbw_negative/uut/z
add wave -noupdate -format Logic -radix hexadecimal /tbw_negative/uut/c
add wave -noupdate -format Logic -radix hexadecimal /tbw_negative/uut/ce_n
add wave -noupdate -format Logic -radix hexadecimal /tbw_negative/uut/ce_ov
add wave -noupdate -format Logic -radix hexadecimal /tbw_negative/uut/ce_z
add wave -noupdate -format Logic -radix hexadecimal /tbw_negative/uut/ce_c
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {119558 ps} 0}
configure wave -namecolwidth 209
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
WaveRestoreZoom {0 ps} {3238380 ps}
