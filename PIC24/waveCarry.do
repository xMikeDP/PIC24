onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -format Logic -radix hexadecimal /tbw_carry/uut/clk
add wave -noupdate -format Literal -radix hexadecimal /tbw_carry/uut/inw0
add wave -noupdate -format Literal -radix hexadecimal /tbw_carry/uut/inw1
add wave -noupdate -format Literal -radix hexadecimal /tbw_carry/uut/outw0
add wave -noupdate -format Literal -radix hexadecimal /tbw_carry/uut/aluop
add wave -noupdate -format Literal -radix hexadecimal /tbw_carry/uut/aluresult
add wave -noupdate -format Logic -radix hexadecimal /tbw_carry/uut/branch
add wave -noupdate -format Literal -radix hexadecimal /tbw_carry/uut/instr
add wave -noupdate -format Literal -radix hexadecimal /tbw_carry/uut/memdataout
add wave -noupdate -format Logic -radix hexadecimal /tbw_carry/uut/memwr
add wave -noupdate -format Logic -radix hexadecimal /tbw_carry/uut/mem2reg
add wave -noupdate -format Literal -radix hexadecimal /tbw_carry/uut/new_pc
add wave -noupdate -format Literal -radix hexadecimal /tbw_carry/uut/pc
add wave -noupdate -format Literal -radix hexadecimal /tbw_carry/uut/rddata1
add wave -noupdate -format Literal -radix hexadecimal /tbw_carry/uut/rddata2
add wave -noupdate -format Logic -radix hexadecimal /tbw_carry/uut/regdest
add wave -noupdate -format Logic -radix hexadecimal /tbw_carry/uut/regtarget
add wave -noupdate -format Logic -radix hexadecimal /tbw_carry/uut/regwr
add wave -noupdate -format Literal -radix hexadecimal /tbw_carry/uut/targetreg
add wave -noupdate -format Literal -radix hexadecimal /tbw_carry/uut/wrdata
add wave -noupdate -format Literal -radix hexadecimal /tbw_carry/uut/wrreg
add wave -noupdate -format Logic -radix hexadecimal /tbw_carry/uut/n
add wave -noupdate -format Logic -radix hexadecimal /tbw_carry/uut/ov
add wave -noupdate -format Logic -radix hexadecimal /tbw_carry/uut/z
add wave -noupdate -format Logic -radix hexadecimal /tbw_carry/uut/c
add wave -noupdate -format Logic -radix hexadecimal /tbw_carry/uut/ce_n
add wave -noupdate -format Logic -radix hexadecimal /tbw_carry/uut/ce_ov
add wave -noupdate -format Logic -radix hexadecimal /tbw_carry/uut/ce_z
add wave -noupdate -format Logic -radix hexadecimal /tbw_carry/uut/ce_c
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {2916 ps} 0}
configure wave -namecolwidth 150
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
WaveRestoreZoom {0 ps} {16800 ns}
