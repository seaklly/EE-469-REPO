onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -radix unsigned /CPU_tb/dut/reset
add wave -noupdate -radix unsigned /CPU_tb/dut/clk
add wave -noupdate -radix binary /CPU_tb/dut/instruction
add wave -noupdate /CPU_tb/dut/IFID_instruction
add wave -noupdate -radix unsigned /CPU_tb/dut/pc
add wave -noupdate -radix unsigned /CPU_tb/dut/pcPlus4
add wave -noupdate -radix unsigned /CPU_tb/dut/nextpc
add wave -noupdate /CPU_tb/dut/adder1/A
add wave -noupdate /CPU_tb/dut/adder1/B
add wave -noupdate /CPU_tb/dut/adder1/result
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
add wave -noupdate -radix unsigned /CPU_tb/dut/ALUNegative
add wave -noupdate -radix unsigned /CPU_tb/dut/ALUOverflow
add wave -noupdate -radix unsigned /CPU_tb/dut/ALUCarryOut
add wave -noupdate -radix unsigned /CPU_tb/dut/ALUSrc
add wave -noupdate -radix unsigned -childformat {{{/CPU_tb/dut/ALUop[2]} -radix decimal} {{/CPU_tb/dut/ALUop[1]} -radix decimal} {{/CPU_tb/dut/ALUop[0]} -radix decimal}} -subitemconfig {{/CPU_tb/dut/ALUop[2]} {-height 15 -radix decimal} {/CPU_tb/dut/ALUop[1]} {-height 15 -radix decimal} {/CPU_tb/dut/ALUop[0]} {-height 15 -radix decimal}} /CPU_tb/dut/ALUop
add wave -noupdate -radix unsigned -childformat {{{/CPU_tb/dut/imm9[8]} -radix decimal} {{/CPU_tb/dut/imm9[7]} -radix decimal} {{/CPU_tb/dut/imm9[6]} -radix decimal} {{/CPU_tb/dut/imm9[5]} -radix decimal} {{/CPU_tb/dut/imm9[4]} -radix decimal} {{/CPU_tb/dut/imm9[3]} -radix decimal} {{/CPU_tb/dut/imm9[2]} -radix decimal} {{/CPU_tb/dut/imm9[1]} -radix decimal} {{/CPU_tb/dut/imm9[0]} -radix decimal}} -subitemconfig {{/CPU_tb/dut/imm9[8]} {-height 15 -radix decimal} {/CPU_tb/dut/imm9[7]} {-height 15 -radix decimal} {/CPU_tb/dut/imm9[6]} {-height 15 -radix decimal} {/CPU_tb/dut/imm9[5]} {-height 15 -radix decimal} {/CPU_tb/dut/imm9[4]} {-height 15 -radix decimal} {/CPU_tb/dut/imm9[3]} {-height 15 -radix decimal} {/CPU_tb/dut/imm9[2]} {-height 15 -radix decimal} {/CPU_tb/dut/imm9[1]} {-height 15 -radix decimal} {/CPU_tb/dut/imm9[0]} {-height 15 -radix decimal}} /CPU_tb/dut/imm9
add wave -noupdate -radix unsigned /CPU_tb/dut/imm12
add wave -noupdate -radix unsigned /CPU_tb/dut/imm19
add wave -noupdate -radix unsigned /CPU_tb/dut/imm26
add wave -noupdate -radix unsigned /CPU_tb/dut/Da
add wave -noupdate -radix unsigned /CPU_tb/dut/Db
add wave -noupdate -radix decimal /CPU_tb/dut/ALUout
add wave -noupdate -radix decimal /CPU_tb/dut/Muxout
add wave -noupdate -radix decimal /CPU_tb/dut/LinkMuxOut2
add wave -noupdate -radix decimal /CPU_tb/dut/LinkMuxOut1
add wave -noupdate -radix unsigned /CPU_tb/dut/immOUT
add wave -noupdate -radix unsigned /CPU_tb/dut/imm26SE
add wave -noupdate -radix unsigned /CPU_tb/dut/imm19SE
add wave -noupdate -radix unsigned /CPU_tb/dut/imm12SE
add wave -noupdate -radix unsigned /CPU_tb/dut/imm9SE
add wave -noupdate -radix unsigned /CPU_tb/dut/Dout
add wave -noupdate -radix unsigned /CPU_tb/dut/ALUin2
add wave -noupdate -radix unsigned /CPU_tb/dut/AddrTarget
add wave -noupdate -radix unsigned /CPU_tb/dut/Addrout
add wave -noupdate -radix unsigned /CPU_tb/dut/Addr4
add wave -noupdate -radix unsigned /CPU_tb/dut/Ab
add wave -noupdate -divider {reg file}
add wave -noupdate -radix unsigned /CPU_tb/dut/registerfile/WriteRegister
add wave -noupdate -radix unsigned /CPU_tb/dut/registerfile/WriteData
add wave -noupdate -radix unsigned /CPU_tb/dut/registerfile/shifted
add wave -noupdate -radix unsigned /CPU_tb/dut/registerfile/reset
add wave -noupdate -radix unsigned /CPU_tb/dut/registerfile/RegWrite
add wave -noupdate -radix unsigned -childformat {{{/CPU_tb/dut/registerfile/regout[31]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[30]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[29]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[28]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[27]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[26]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[25]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[24]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[23]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[22]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[21]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[20]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[19]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[18]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[17]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[16]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[15]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[14]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[13]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[12]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[11]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[10]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[9]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[8]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[7]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[6]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[5]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[4]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[3]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[2]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[1]} -radix decimal} {{/CPU_tb/dut/registerfile/regout[0]} -radix decimal}} -expand -subitemconfig {{/CPU_tb/dut/registerfile/regout[31]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[30]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[29]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[28]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[27]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[26]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[25]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[24]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[23]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[22]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[21]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[20]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[19]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[18]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[17]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[16]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[15]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[14]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[13]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[12]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[11]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[10]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[9]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[8]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[7]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[6]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[5]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[4]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[3]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[2]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[1]} {-height 15 -radix decimal} {/CPU_tb/dut/registerfile/regout[0]} {-height 15 -radix decimal}} /CPU_tb/dut/registerfile/regout
add wave -noupdate /CPU_tb/dut/registerfile/ReadRegister2
add wave -noupdate /CPU_tb/dut/registerfile/ReadRegister1
add wave -noupdate /CPU_tb/dut/registerfile/ReadData2
add wave -noupdate /CPU_tb/dut/registerfile/ReadData1
add wave -noupdate /CPU_tb/dut/registerfile/decout
add wave -noupdate /CPU_tb/dut/registerfile/clk
add wave -noupdate -divider {data mem}
add wave -noupdate /CPU_tb/dut/datamemory/mem
add wave -noupdate /CPU_tb/dut/datamemory/address
add wave -noupdate /CPU_tb/dut/datamemory/write_enable
add wave -noupdate /CPU_tb/dut/datamemory/read_enable
add wave -noupdate /CPU_tb/dut/datamemory/write_data
add wave -noupdate /CPU_tb/dut/datamemory/clk
add wave -noupdate /CPU_tb/dut/datamemory/xfer_size
add wave -noupdate /CPU_tb/dut/datamemory/read_data
add wave -noupdate /CPU_tb/dut/datamemory/aligned_address
add wave -noupdate /CPU_tb/dut/datamemory/i
add wave -noupdate /CPU_tb/dut/datamemory/j
add wave -noupdate -divider FORWARDING
add wave -noupdate -radix decimal /CPU_tb/dut/ForwardMuxAout
add wave -noupdate -radix decimal /CPU_tb/dut/ForwardMuxBout
add wave -noupdate /CPU_tb/dut/ForwardA
add wave -noupdate /CPU_tb/dut/ForwardB
add wave -noupdate -radix decimal /CPU_tb/dut/Muxout
add wave -noupdate -radix decimal /CPU_tb/dut/EXMEM_ALUresult
add wave -noupdate /CPU_tb/dut/ForwardBr
add wave -noupdate /CPU_tb/dut/ForBr
add wave -noupdate -divider memwb
add wave -noupdate /CPU_tb/dut/MEMWB_WB
add wave -noupdate /CPU_tb/dut/MEMWB_Rd
add wave -noupdate /CPU_tb/dut/MEMWB_pcplus4
add wave -noupdate /CPU_tb/dut/MEMWB_Dout
add wave -noupdate -radix unsigned /CPU_tb/dut/MEMWB_ALUresult
add wave -noupdate -divider exmem
add wave -noupdate /CPU_tb/dut/EXMEM_WB
add wave -noupdate /CPU_tb/dut/EXMEM_Rd
add wave -noupdate /CPU_tb/dut/EXMEM_pcplus4
add wave -noupdate /CPU_tb/dut/EXMEM_MEM
add wave -noupdate /CPU_tb/dut/EXMEM_Db
add wave -noupdate -radix unsigned /CPU_tb/dut/EXMEM_ALUresult
add wave -noupdate -divider idex
add wave -noupdate /CPU_tb/dut/IDEX_WB
add wave -noupdate /CPU_tb/dut/IDEX_Rn
add wave -noupdate /CPU_tb/dut/IDEX_Rm
add wave -noupdate /CPU_tb/dut/IDEX_Rd
add wave -noupdate /CPU_tb/dut/IDEX_pcplus4
add wave -noupdate /CPU_tb/dut/IDEX_MEM
add wave -noupdate /CPU_tb/dut/IDEX_imm12SE
add wave -noupdate /CPU_tb/dut/IDEX_imm9SE
add wave -noupdate /CPU_tb/dut/IDEX_EX
add wave -noupdate /CPU_tb/dut/IDEX_Db
add wave -noupdate -radix unsigned /CPU_tb/dut/IDEX_Da
add wave -noupdate -divider ifid
add wave -noupdate /CPU_tb/dut/IFID_pcplus4
add wave -noupdate /CPU_tb/dut/IFID_pc
add wave -noupdate /CPU_tb/dut/IFID_instruction
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {69188356766 ps} 0}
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
WaveRestoreZoom {0 ps} {105262500 ns}
