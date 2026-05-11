onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /regfile/ReadRegister1
add wave -noupdate /regfile/ReadRegister2
add wave -noupdate /regfile/WriteRegister
add wave -noupdate /regfile/WriteData
add wave -noupdate /regfile/RegWrite
add wave -noupdate /regfile/clk
add wave -noupdate /regfile/ReadData1
add wave -noupdate /regfile/ReadData2
add wave -noupdate /regfile/reset
add wave -noupdate /regfile/decout
add wave -noupdate /regfile/regout
add wave -noupdate /regfile/shifted
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ps} 0}
quietly wave cursor active 0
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
WaveRestoreZoom {0 ps} {1 ns}
