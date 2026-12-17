onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -format Logic /tbw_overflow/uut/clk
add wave -noupdate -format Literal /tbw_overflow/uut/inw0
add wave -noupdate -format Literal /tbw_overflow/uut/inw1
add wave -noupdate -format Literal /tbw_overflow/uut/outw0
add wave -noupdate -format Literal /tbw_overflow/uut/aluop
add wave -noupdate -format Literal /tbw_overflow/uut/aluresult
add wave -noupdate -format Logic /tbw_overflow/uut/branch
add wave -noupdate -format Literal /tbw_overflow/uut/instr
add wave -noupdate -format Literal /tbw_overflow/uut/memdataout
add wave -noupdate -format Logic /tbw_overflow/uut/memwr
add wave -noupdate -format Logic /tbw_overflow/uut/mem2reg
add wave -noupdate -format Literal /tbw_overflow/uut/new_pc
add wave -noupdate -format Literal /tbw_overflow/uut/pc
add wave -noupdate -format Literal /tbw_overflow/uut/rddata1
add wave -noupdate -format Literal /tbw_overflow/uut/rddata2
add wave -noupdate -format Logic /tbw_overflow/uut/regdest
add wave -noupdate -format Logic /tbw_overflow/uut/regtarget
add wave -noupdate -format Logic /tbw_overflow/uut/regwr
add wave -noupdate -format Literal /tbw_overflow/uut/targetreg
add wave -noupdate -format Literal /tbw_overflow/uut/wrdata
add wave -noupdate -format Literal /tbw_overflow/uut/wrreg
add wave -noupdate -format Logic /tbw_overflow/uut/n
add wave -noupdate -format Logic /tbw_overflow/uut/ov
add wave -noupdate -format Logic /tbw_overflow/uut/z
add wave -noupdate -format Logic /tbw_overflow/uut/c
add wave -noupdate -format Logic /tbw_overflow/uut/ce_n
add wave -noupdate -format Logic /tbw_overflow/uut/ce_ov
add wave -noupdate -format Logic /tbw_overflow/uut/ce_c
add wave -noupdate -format Logic /tbw_overflow/uut/ce_z
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ps} 0}
configure wave -namecolwidth 189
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
WaveRestoreZoom {999050 ps} {1001896 ps}
