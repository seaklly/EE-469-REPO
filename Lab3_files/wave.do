onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -radix unsigned /CPU_tb/dut/reset
add wave -noupdate -radix unsigned /CPU_tb/dut/clk
add wave -noupdate -radix binary /CPU_tb/dut/instruction
add wave -noupdate -radix unsigned /CPU_tb/dut/pc
add wave -noupdate -radix unsigned /CPU_tb/dut/pcPlus4
add wave -noupdate -radix unsigned /CPU_tb/dut/nextpc
add wave -noupdate -radix unsigned /CPU_tb/dut/MemWrite
add wave -noupdate -radix unsigned /CPU_tb/dut/MemToReg
add wave -noupdate -radix unsigned /CPU_tb/dut/MemRead
add wave -noupdate -radix unsigned /CPU_tb/dut/RegWrite
add wave -noupdate -radix unsigned /CPU_tb/dut/Reg2Loc
add wave -noupdate -radix unsigned /CPU_tb/dut/UncondBr
add wave -noupdate -radix unsigned /CPU_tb/dut/Link
add wave -noupdate -radix unsigned /CPU_tb/dut/Jump
add wave -noupdate -radix unsigned /CPU_tb/dut/SType
add wave -noupdate -radix unsigned /CPU_tb/dut/IType
add wave -noupdate -radix unsigned /CPU_tb/dut/BrTaken
add wave -noupdate -radix unsigned /CPU_tb/dut/Rn
add wave -noupdate -radix unsigned /CPU_tb/dut/Rm
add wave -noupdate -radix unsigned /CPU_tb/dut/Rd
add wave -noupdate -radix unsigned -childformat {{{/CPU_tb/dut/storedFlags[3]} -radix decimal} {{/CPU_tb/dut/storedFlags[2]} -radix decimal} {{/CPU_tb/dut/storedFlags[1]} -radix decimal} {{/CPU_tb/dut/storedFlags[0]} -radix decimal}} -subitemconfig {{/CPU_tb/dut/storedFlags[3]} {-height 15 -radix decimal} {/CPU_tb/dut/storedFlags[2]} {-height 15 -radix decimal} {/CPU_tb/dut/storedFlags[1]} {-height 15 -radix decimal} {/CPU_tb/dut/storedFlags[0]} {-height 15 -radix decimal}} /CPU_tb/dut/storedFlags
add wave -noupdate -radix unsigned /CPU_tb/dut/ALUZero
add wave -noupdate -radix unsigned /CPU_tb/dut/ALUSrc
add wave -noupdate -radix unsigned /CPU_tb/dut/ALUOverflow
add wave -noupdate -radix unsigned -childformat {{{/CPU_tb/dut/ALUop[2]} -radix decimal} {{/CPU_tb/dut/ALUop[1]} -radix decimal} {{/CPU_tb/dut/ALUop[0]} -radix decimal}} -subitemconfig {{/CPU_tb/dut/ALUop[2]} {-height 15 -radix decimal} {/CPU_tb/dut/ALUop[1]} {-height 15 -radix decimal} {/CPU_tb/dut/ALUop[0]} {-height 15 -radix decimal}} /CPU_tb/dut/ALUop
add wave -noupdate -radix unsigned -childformat {{{/CPU_tb/dut/imm9[8]} -radix decimal} {{/CPU_tb/dut/imm9[7]} -radix decimal} {{/CPU_tb/dut/imm9[6]} -radix decimal} {{/CPU_tb/dut/imm9[5]} -radix decimal} {{/CPU_tb/dut/imm9[4]} -radix decimal} {{/CPU_tb/dut/imm9[3]} -radix decimal} {{/CPU_tb/dut/imm9[2]} -radix decimal} {{/CPU_tb/dut/imm9[1]} -radix decimal} {{/CPU_tb/dut/imm9[0]} -radix decimal}} -subitemconfig {{/CPU_tb/dut/imm9[8]} {-height 15 -radix decimal} {/CPU_tb/dut/imm9[7]} {-height 15 -radix decimal} {/CPU_tb/dut/imm9[6]} {-height 15 -radix decimal} {/CPU_tb/dut/imm9[5]} {-height 15 -radix decimal} {/CPU_tb/dut/imm9[4]} {-height 15 -radix decimal} {/CPU_tb/dut/imm9[3]} {-height 15 -radix decimal} {/CPU_tb/dut/imm9[2]} {-height 15 -radix decimal} {/CPU_tb/dut/imm9[1]} {-height 15 -radix decimal} {/CPU_tb/dut/imm9[0]} {-height 15 -radix decimal}} /CPU_tb/dut/imm9
add wave -noupdate -radix unsigned /CPU_tb/dut/imm12
add wave -noupdate -radix unsigned /CPU_tb/dut/imm19
add wave -noupdate -radix unsigned /CPU_tb/dut/imm26
add wave -noupdate -radix unsigned /CPU_tb/dut/Da
add wave -noupdate -radix unsigned /CPU_tb/dut/Db
add wave -noupdate -radix unsigned /CPU_tb/dut/ALUout
add wave -noupdate -radix unsigned /CPU_tb/dut/Muxout
add wave -noupdate -radix unsigned /CPU_tb/dut/LinkMuxOut2
add wave -noupdate -radix unsigned /CPU_tb/dut/LinkMuxOut1
add wave -noupdate -radix unsigned /CPU_tb/dut/immOUT
add wave -noupdate -radix unsigned /CPU_tb/dut/imm26SE
add wave -noupdate -radix unsigned /CPU_tb/dut/imm19SE
add wave -noupdate -radix unsigned /CPU_tb/dut/imm12SE
add wave -noupdate -radix unsigned /CPU_tb/dut/imm9SE
add wave -noupdate -radix unsigned /CPU_tb/dut/Dout
add wave -noupdate -radix unsigned /CPU_tb/dut/ALUNegative
add wave -noupdate -radix unsigned /CPU_tb/dut/ALUin2
add wave -noupdate -radix unsigned /CPU_tb/dut/ALUCarryOut
add wave -noupdate -radix unsigned /CPU_tb/dut/AddrTarget
add wave -noupdate -radix unsigned /CPU_tb/dut/Addrout
add wave -noupdate -radix unsigned /CPU_tb/dut/Addr4
add wave -noupdate -radix unsigned /CPU_tb/dut/Ab
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {2438 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 156
configure wave -valuecolwidth 210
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
WaveRestoreZoom {0 ps} {210377 ps}
