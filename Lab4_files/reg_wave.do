onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /regstim/ClockDelay
add wave -noupdate -radix unsigned /regstim/ReadRegister1
add wave -noupdate -radix unsigned /regstim/ReadRegister2
add wave -noupdate -radix unsigned /regstim/WriteRegister
add wave -noupdate -radix hexadecimal /regstim/WriteData
add wave -noupdate /regstim/RegWrite
add wave -noupdate /regstim/clk
add wave -noupdate -radix hexadecimal /regstim/ReadData1
add wave -noupdate -radix hexadecimal /regstim/ReadData2
add wave -noupdate /regstim/i
add wave -noupdate -radix hexadecimal -childformat {{{/regstim/dut/regout[31]} -radix hexadecimal} {{/regstim/dut/regout[30]} -radix hexadecimal} {{/regstim/dut/regout[29]} -radix hexadecimal} {{/regstim/dut/regout[28]} -radix hexadecimal} {{/regstim/dut/regout[27]} -radix hexadecimal} {{/regstim/dut/regout[26]} -radix hexadecimal} {{/regstim/dut/regout[25]} -radix hexadecimal} {{/regstim/dut/regout[24]} -radix hexadecimal} {{/regstim/dut/regout[23]} -radix hexadecimal} {{/regstim/dut/regout[22]} -radix hexadecimal} {{/regstim/dut/regout[21]} -radix hexadecimal} {{/regstim/dut/regout[20]} -radix hexadecimal} {{/regstim/dut/regout[19]} -radix hexadecimal} {{/regstim/dut/regout[18]} -radix hexadecimal} {{/regstim/dut/regout[17]} -radix hexadecimal} {{/regstim/dut/regout[16]} -radix hexadecimal} {{/regstim/dut/regout[15]} -radix hexadecimal} {{/regstim/dut/regout[14]} -radix hexadecimal} {{/regstim/dut/regout[13]} -radix hexadecimal} {{/regstim/dut/regout[12]} -radix hexadecimal} {{/regstim/dut/regout[11]} -radix hexadecimal} {{/regstim/dut/regout[10]} -radix hexadecimal} {{/regstim/dut/regout[9]} -radix hexadecimal} {{/regstim/dut/regout[8]} -radix hexadecimal} {{/regstim/dut/regout[7]} -radix hexadecimal} {{/regstim/dut/regout[6]} -radix hexadecimal} {{/regstim/dut/regout[5]} -radix hexadecimal} {{/regstim/dut/regout[4]} -radix hexadecimal} {{/regstim/dut/regout[3]} -radix hexadecimal} {{/regstim/dut/regout[2]} -radix hexadecimal} {{/regstim/dut/regout[1]} -radix hexadecimal}} -expand -subitemconfig {{/regstim/dut/regout[31]} {-radix hexadecimal} {/regstim/dut/regout[30]} {-radix hexadecimal} {/regstim/dut/regout[29]} {-radix hexadecimal} {/regstim/dut/regout[28]} {-radix hexadecimal} {/regstim/dut/regout[27]} {-radix hexadecimal} {/regstim/dut/regout[26]} {-radix hexadecimal} {/regstim/dut/regout[25]} {-radix hexadecimal} {/regstim/dut/regout[24]} {-radix hexadecimal} {/regstim/dut/regout[23]} {-radix hexadecimal} {/regstim/dut/regout[22]} {-radix hexadecimal} {/regstim/dut/regout[21]} {-radix hexadecimal} {/regstim/dut/regout[20]} {-radix hexadecimal} {/regstim/dut/regout[19]} {-radix hexadecimal} {/regstim/dut/regout[18]} {-radix hexadecimal} {/regstim/dut/regout[17]} {-radix hexadecimal} {/regstim/dut/regout[16]} {-radix hexadecimal} {/regstim/dut/regout[15]} {-radix hexadecimal} {/regstim/dut/regout[14]} {-radix hexadecimal} {/regstim/dut/regout[13]} {-radix hexadecimal} {/regstim/dut/regout[12]} {-radix hexadecimal} {/regstim/dut/regout[11]} {-radix hexadecimal} {/regstim/dut/regout[10]} {-radix hexadecimal} {/regstim/dut/regout[9]} {-radix hexadecimal} {/regstim/dut/regout[8]} {-radix hexadecimal} {/regstim/dut/regout[7]} {-radix hexadecimal} {/regstim/dut/regout[6]} {-radix hexadecimal} {/regstim/dut/regout[5]} {-radix hexadecimal} {/regstim/dut/regout[4]} {-radix hexadecimal} {/regstim/dut/regout[3]} {-radix hexadecimal} {/regstim/dut/regout[2]} {-radix hexadecimal} {/regstim/dut/regout[1]} {-radix hexadecimal}} /regstim/dut/regout
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {110000000 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 230
configure wave -valuecolwidth 181
configure wave -justifyvalue left
configure wave -signalnamewidth 1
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
WaveRestoreZoom {0 ps} {436889393 ps}
