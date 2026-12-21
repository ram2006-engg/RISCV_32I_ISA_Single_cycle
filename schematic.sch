# File saved with Nlview 7.8.0 2024-04-26 e1825d835c VDI=44 GEI=38 GUI=JA:21.0 threadsafe
# 
# non-default properties - (restore without -noprops)
property -colorscheme classic
property attrcolor #000000
property attrfontsize 8
property autobundle 1
property backgroundcolor #ffffff
property boxcolor0 #000000
property boxcolor1 #000000
property boxcolor2 #000000
property boxinstcolor #000000
property boxpincolor #000000
property buscolor #008000
property closeenough 5
property createnetattrdsp 2048
property decorate 1
property elidetext 40
property fillcolor1 #ffffcc
property fillcolor2 #dfebf8
property fillcolor3 #f0f0f0
property gatecellname 2
property instattrmax 30
property instdrag 15
property instorder 1
property marksize 12
property maxfontsize 15
property maxzoom 6.25
property netcolor #19b400
property objecthighlight0 #ff00ff
property objecthighlight1 #ffff00
property objecthighlight2 #00ff00
property objecthighlight3 #0095ff
property objecthighlight4 #8000ff
property objecthighlight5 #ffc800
property objecthighlight7 #00ffff
property objecthighlight8 #ff00ff
property objecthighlight9 #ccccff
property objecthighlight10 #0ead00
property objecthighlight11 #cefc00
property objecthighlight12 #9e2dbe
property objecthighlight13 #ba6a29
property objecthighlight14 #fc0188
property objecthighlight15 #02f990
property objecthighlight16 #f1b0fb
property objecthighlight17 #fec004
property objecthighlight18 #149bff
property objecthighlight19 #0000ff
property overlaycolor #19b400
property pbuscolor #000000
property pbusnamecolor #000000
property pinattrmax 20
property pinorder 2
property pinpermute 0
property portcolor #000000
property portnamecolor #000000
property ripindexfontsize 4
property rippercolor #000000
property rubberbandcolor #000000
property rubberbandfontsize 15
property selectattr 0
property selectionappearance 2
property selectioncolor #0000ff
property sheetheight 44
property sheetwidth 68
property showmarks 1
property shownetname 0
property showpagenumbers 1
property showripindex 1
property timelimit 1
#
module new datapath_final_code work:datapath_final_code:NOFILE -nosplit
load symbol ALU_Src_Multiplexer work:ALU_Src_Multiplexer:NOFILE HIERBOX pin ALU_Src input.left pinBus Imm_Ext input.left [31:0] pinBus RD2 input.left [31:0] pinBus Src_B output.right [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol ALU work:ALU:NOFILE HIERBOX pin zero output.right pinBus ALUctrl input.left [2:0] pinBus Reg1 input.left [31:0] pinBus Reg2 input.left [31:0] pinBus result output.right [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol control_unit work:control_unit:NOFILE HIERBOX pin ALU_Src output.right pin memwrite output.right pin pc_src output.right pin regwrite output.right pin zero input.left pinBus ALU_ctrl output.right [2:0] pinBus Imm_Src output.right [1:0] pinBus Result_Src output.right [1:0] pinBus func3 input.left [2:0] pinBus func7 input.left [6:0] pinBus op input.left [6:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol data_memory work:data_memory:NOFILE HIERBOX pin WE input.left pin clk input.left pinBus A input.left [31:0] pinBus RD output.right [31:0] pinBus WD input.left [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol Imm_extend work:Imm_extend:NOFILE HIERBOX pinBus Imm_Ext output.right [31:0] pinBus Immsrc input.left [1:0] pinBus instruction input.left [31:7] boxcolor 1 fillcolor 2 minwidth 13%
load symbol instruction_memory work:instruction_memory:NOFILE HIERBOX pinBus instruction_code output.right [31:0] pinBus pc input.left [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol Next_PC_multiplexer work:Next_PC_multiplexer:NOFILE HIERBOX pin pc_src input.left pinBus pc_next output.right [31:0] pinBus pc_plus4 input.left [31:0] pinBus pc_target input.left [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol PC work:PC:NOFILE HIERBOX pin clk input.left pin reset input.left pinBus pc output.right [31:0] pinBus pc_next input.left [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol Adder_PC_plus4 work:Adder_PC_plus4:NOFILE HIERBOX pinBus pc_in input.left [31:0] pinBus pc_plus4 output.right [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol Register_file work:Register_file:NOFILE HIERBOX pin clk input.left pin reg_sel input.left pinBus A1 input.left [4:0] pinBus A2 input.left [4:0] pinBus A3 input.left [4:0] pinBus RD1 output.right [31:0] pinBus RD2 output.right [31:0] pinBus WD3 input.left [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol PC_Target4 work:PC_Target4:NOFILE HIERBOX pinBus Imm_Ext input.left [31:0] pinBus pc input.left [31:0] pinBus pc_out output.right [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol Result_Src work:Result_Src:NOFILE HIERBOX pinBus ALUresult input.left [31:0] pinBus Result output.right [31:0] pinBus ResultSrc input.left [1:0] pinBus pc_plus_4 input.left [31:0] pinBus readdata input.left [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load port clk input -pg 1 -lvl 0 -x 0 -y 520
load port reset input -pg 1 -lvl 0 -x 0 -y 550
load inst alu_input_mux ALU_Src_Multiplexer work:ALU_Src_Multiplexer:NOFILE -autohide -attr @cell(#000000) ALU_Src_Multiplexer -pinBusAttr Imm_Ext @name Imm_Ext[31:0] -pinBusAttr RD2 @name RD2[31:0] -pinBusAttr Src_B @name Src_B[31:0] -pg 1 -lvl 9 -x 2670 -y 280
load inst alu_unit ALU work:ALU:NOFILE -autohide -attr @cell(#000000) ALU -pinBusAttr ALUctrl @name ALUctrl[2:0] -pinBusAttr Reg1 @name Reg1[31:0] -pinBusAttr Reg2 @name Reg2[31:0] -pinBusAttr result @name result[31:0] -pg 1 -lvl 7 -x 2020 -y 80
load inst ctrl control_unit work:control_unit:NOFILE -autohide -attr @cell(#000000) control_unit -pinBusAttr ALU_ctrl @name ALU_ctrl[2:0] -pinBusAttr Imm_Src @name Imm_Src[1:0] -pinBusAttr Result_Src @name Result_Src[1:0] -pinBusAttr func3 @name func3[2:0] -pinBusAttr func7 @name func7[6:0] -pinBusAttr op @name op[6:0] -pg 1 -lvl 8 -x 2290 -y 80
load inst dmem data_memory work:data_memory:NOFILE -autohide -attr @cell(#000000) data_memory -pinBusAttr A @name A[31:0] -pinBusAttr RD @name RD[31:0] -pinBusAttr WD @name WD[31:0] -pg 1 -lvl 4 -x 1090 -y 80
load inst extender Imm_extend work:Imm_extend:NOFILE -autohide -attr @cell(#000000) Imm_extend -pinBusAttr Imm_Ext @name Imm_Ext[31:0] -pinBusAttr Immsrc @name Immsrc[1:0] -pinBusAttr instruction @name instruction[31:7] -pg 1 -lvl 1 -x 160 -y 320
load inst imem instruction_memory work:instruction_memory:NOFILE -autohide -attr @cell(#000000) instruction_memory -pinBusAttr instruction_code @name instruction_code[31:0] -pinBusAttr pc @name pc[31:0] -pg 1 -lvl 5 -x 1390 -y 500
load inst next_pc_mux Next_PC_multiplexer work:Next_PC_multiplexer:NOFILE -autohide -attr @cell(#000000) Next_PC_multiplexer -pinBusAttr pc_next @name pc_next[31:0] -pinBusAttr pc_plus4 @name pc_plus4[31:0] -pinBusAttr pc_target @name pc_target[31:0] -pg 1 -lvl 3 -x 770 -y 320
load inst pc_register PC work:PC:NOFILE -autohide -attr @cell(#000000) PC -pinBusAttr pc @name pc[31:0] -pinBusAttr pc_next @name pc_next[31:0] -pg 1 -lvl 4 -x 1090 -y 500
load inst plus4_adder Adder_PC_plus4 work:Adder_PC_plus4:NOFILE -autohide -attr @cell(#000000) Adder_PC_plus4 -pinBusAttr pc_in @name pc_in[31:0] -pinBusAttr pc_plus4 @name pc_plus4[31:0] -pg 1 -lvl 2 -x 440 -y 470
load inst rf Register_file work:Register_file:NOFILE -autohide -attr @cell(#000000) Register_file -pinBusAttr A1 @name A1[4:0] -pinBusAttr A2 @name A2[4:0] -pinBusAttr A3 @name A3[4:0] -pinBusAttr RD1 @name RD1[31:0] -pinBusAttr RD2 @name RD2[31:0] -pinBusAttr WD3 @name WD3[31:0] -pg 1 -lvl 6 -x 1750 -y 60
load inst target_adder PC_Target4 work:PC_Target4:NOFILE -autohide -attr @cell(#000000) PC_Target4 -pinBusAttr Imm_Ext @name Imm_Ext[31:0] -pinBusAttr pc @name pc[31:0] -pinBusAttr pc_out @name pc_out[31:0] -pg 1 -lvl 2 -x 440 -y 360
load inst writeback_mux Result_Src work:Result_Src:NOFILE -autohide -attr @cell(#000000) Result_Src -pinBusAttr ALUresult @name ALUresult[31:0] -pinBusAttr Result @name Result[31:0] -pinBusAttr ResultSrc @name ResultSrc[1:0] -pinBusAttr pc_plus_4 @name pc_plus_4[31:0] -pinBusAttr readdata @name readdata[31:0] -pg 1 -lvl 5 -x 1390 -y 80
load net ALU_Result[0] -attr @rip result[0] -pin alu_unit result[0] -pin dmem A[0] -pin writeback_mux ALUresult[0]
load net ALU_Result[10] -attr @rip result[10] -pin alu_unit result[10] -pin dmem A[10] -pin writeback_mux ALUresult[10]
load net ALU_Result[11] -attr @rip result[11] -pin alu_unit result[11] -pin dmem A[11] -pin writeback_mux ALUresult[11]
load net ALU_Result[12] -attr @rip result[12] -pin alu_unit result[12] -pin dmem A[12] -pin writeback_mux ALUresult[12]
load net ALU_Result[13] -attr @rip result[13] -pin alu_unit result[13] -pin dmem A[13] -pin writeback_mux ALUresult[13]
load net ALU_Result[14] -attr @rip result[14] -pin alu_unit result[14] -pin dmem A[14] -pin writeback_mux ALUresult[14]
load net ALU_Result[15] -attr @rip result[15] -pin alu_unit result[15] -pin dmem A[15] -pin writeback_mux ALUresult[15]
load net ALU_Result[16] -attr @rip result[16] -pin alu_unit result[16] -pin dmem A[16] -pin writeback_mux ALUresult[16]
load net ALU_Result[17] -attr @rip result[17] -pin alu_unit result[17] -pin dmem A[17] -pin writeback_mux ALUresult[17]
load net ALU_Result[18] -attr @rip result[18] -pin alu_unit result[18] -pin dmem A[18] -pin writeback_mux ALUresult[18]
load net ALU_Result[19] -attr @rip result[19] -pin alu_unit result[19] -pin dmem A[19] -pin writeback_mux ALUresult[19]
load net ALU_Result[1] -attr @rip result[1] -pin alu_unit result[1] -pin dmem A[1] -pin writeback_mux ALUresult[1]
load net ALU_Result[20] -attr @rip result[20] -pin alu_unit result[20] -pin dmem A[20] -pin writeback_mux ALUresult[20]
load net ALU_Result[21] -attr @rip result[21] -pin alu_unit result[21] -pin dmem A[21] -pin writeback_mux ALUresult[21]
load net ALU_Result[22] -attr @rip result[22] -pin alu_unit result[22] -pin dmem A[22] -pin writeback_mux ALUresult[22]
load net ALU_Result[23] -attr @rip result[23] -pin alu_unit result[23] -pin dmem A[23] -pin writeback_mux ALUresult[23]
load net ALU_Result[24] -attr @rip result[24] -pin alu_unit result[24] -pin dmem A[24] -pin writeback_mux ALUresult[24]
load net ALU_Result[25] -attr @rip result[25] -pin alu_unit result[25] -pin dmem A[25] -pin writeback_mux ALUresult[25]
load net ALU_Result[26] -attr @rip result[26] -pin alu_unit result[26] -pin dmem A[26] -pin writeback_mux ALUresult[26]
load net ALU_Result[27] -attr @rip result[27] -pin alu_unit result[27] -pin dmem A[27] -pin writeback_mux ALUresult[27]
load net ALU_Result[28] -attr @rip result[28] -pin alu_unit result[28] -pin dmem A[28] -pin writeback_mux ALUresult[28]
load net ALU_Result[29] -attr @rip result[29] -pin alu_unit result[29] -pin dmem A[29] -pin writeback_mux ALUresult[29]
load net ALU_Result[2] -attr @rip result[2] -pin alu_unit result[2] -pin dmem A[2] -pin writeback_mux ALUresult[2]
load net ALU_Result[30] -attr @rip result[30] -pin alu_unit result[30] -pin dmem A[30] -pin writeback_mux ALUresult[30]
load net ALU_Result[31] -attr @rip result[31] -pin alu_unit result[31] -pin dmem A[31] -pin writeback_mux ALUresult[31]
load net ALU_Result[3] -attr @rip result[3] -pin alu_unit result[3] -pin dmem A[3] -pin writeback_mux ALUresult[3]
load net ALU_Result[4] -attr @rip result[4] -pin alu_unit result[4] -pin dmem A[4] -pin writeback_mux ALUresult[4]
load net ALU_Result[5] -attr @rip result[5] -pin alu_unit result[5] -pin dmem A[5] -pin writeback_mux ALUresult[5]
load net ALU_Result[6] -attr @rip result[6] -pin alu_unit result[6] -pin dmem A[6] -pin writeback_mux ALUresult[6]
load net ALU_Result[7] -attr @rip result[7] -pin alu_unit result[7] -pin dmem A[7] -pin writeback_mux ALUresult[7]
load net ALU_Result[8] -attr @rip result[8] -pin alu_unit result[8] -pin dmem A[8] -pin writeback_mux ALUresult[8]
load net ALU_Result[9] -attr @rip result[9] -pin alu_unit result[9] -pin dmem A[9] -pin writeback_mux ALUresult[9]
load net ALU_Src -pin alu_input_mux ALU_Src -pin ctrl ALU_Src
netloc ALU_Src 1 8 1 2560 90n
load net ALU_ctrl[0] -attr @rip ALU_ctrl[0] -pin alu_unit ALUctrl[0] -pin ctrl ALU_ctrl[0]
load net ALU_ctrl[1] -attr @rip ALU_ctrl[1] -pin alu_unit ALUctrl[1] -pin ctrl ALU_ctrl[1]
load net ALU_ctrl[2] -attr @rip ALU_ctrl[2] -pin alu_unit ALUctrl[2] -pin ctrl ALU_ctrl[2]
load net Imm_Ext[0] -attr @rip Imm_Ext[0] -pin alu_input_mux Imm_Ext[0] -pin extender Imm_Ext[0] -pin target_adder Imm_Ext[0]
load net Imm_Ext[10] -attr @rip Imm_Ext[10] -pin alu_input_mux Imm_Ext[10] -pin extender Imm_Ext[10] -pin target_adder Imm_Ext[10]
load net Imm_Ext[11] -attr @rip Imm_Ext[11] -pin alu_input_mux Imm_Ext[11] -pin extender Imm_Ext[11] -pin target_adder Imm_Ext[11]
load net Imm_Ext[12] -attr @rip Imm_Ext[12] -pin alu_input_mux Imm_Ext[12] -pin extender Imm_Ext[12] -pin target_adder Imm_Ext[12]
load net Imm_Ext[13] -attr @rip Imm_Ext[13] -pin alu_input_mux Imm_Ext[13] -pin extender Imm_Ext[13] -pin target_adder Imm_Ext[13]
load net Imm_Ext[14] -attr @rip Imm_Ext[14] -pin alu_input_mux Imm_Ext[14] -pin extender Imm_Ext[14] -pin target_adder Imm_Ext[14]
load net Imm_Ext[15] -attr @rip Imm_Ext[15] -pin alu_input_mux Imm_Ext[15] -pin extender Imm_Ext[15] -pin target_adder Imm_Ext[15]
load net Imm_Ext[16] -attr @rip Imm_Ext[16] -pin alu_input_mux Imm_Ext[16] -pin extender Imm_Ext[16] -pin target_adder Imm_Ext[16]
load net Imm_Ext[17] -attr @rip Imm_Ext[17] -pin alu_input_mux Imm_Ext[17] -pin extender Imm_Ext[17] -pin target_adder Imm_Ext[17]
load net Imm_Ext[18] -attr @rip Imm_Ext[18] -pin alu_input_mux Imm_Ext[18] -pin extender Imm_Ext[18] -pin target_adder Imm_Ext[18]
load net Imm_Ext[19] -attr @rip Imm_Ext[19] -pin alu_input_mux Imm_Ext[19] -pin extender Imm_Ext[19] -pin target_adder Imm_Ext[19]
load net Imm_Ext[1] -attr @rip Imm_Ext[1] -pin alu_input_mux Imm_Ext[1] -pin extender Imm_Ext[1] -pin target_adder Imm_Ext[1]
load net Imm_Ext[20] -attr @rip Imm_Ext[20] -pin alu_input_mux Imm_Ext[20] -pin extender Imm_Ext[20] -pin target_adder Imm_Ext[20]
load net Imm_Ext[21] -attr @rip Imm_Ext[21] -pin alu_input_mux Imm_Ext[21] -pin extender Imm_Ext[21] -pin target_adder Imm_Ext[21]
load net Imm_Ext[22] -attr @rip Imm_Ext[22] -pin alu_input_mux Imm_Ext[22] -pin extender Imm_Ext[22] -pin target_adder Imm_Ext[22]
load net Imm_Ext[23] -attr @rip Imm_Ext[23] -pin alu_input_mux Imm_Ext[23] -pin extender Imm_Ext[23] -pin target_adder Imm_Ext[23]
load net Imm_Ext[24] -attr @rip Imm_Ext[24] -pin alu_input_mux Imm_Ext[24] -pin extender Imm_Ext[24] -pin target_adder Imm_Ext[24]
load net Imm_Ext[25] -attr @rip Imm_Ext[25] -pin alu_input_mux Imm_Ext[25] -pin extender Imm_Ext[25] -pin target_adder Imm_Ext[25]
load net Imm_Ext[26] -attr @rip Imm_Ext[26] -pin alu_input_mux Imm_Ext[26] -pin extender Imm_Ext[26] -pin target_adder Imm_Ext[26]
load net Imm_Ext[27] -attr @rip Imm_Ext[27] -pin alu_input_mux Imm_Ext[27] -pin extender Imm_Ext[27] -pin target_adder Imm_Ext[27]
load net Imm_Ext[28] -attr @rip Imm_Ext[28] -pin alu_input_mux Imm_Ext[28] -pin extender Imm_Ext[28] -pin target_adder Imm_Ext[28]
load net Imm_Ext[29] -attr @rip Imm_Ext[29] -pin alu_input_mux Imm_Ext[29] -pin extender Imm_Ext[29] -pin target_adder Imm_Ext[29]
load net Imm_Ext[2] -attr @rip Imm_Ext[2] -pin alu_input_mux Imm_Ext[2] -pin extender Imm_Ext[2] -pin target_adder Imm_Ext[2]
load net Imm_Ext[30] -attr @rip Imm_Ext[30] -pin alu_input_mux Imm_Ext[30] -pin extender Imm_Ext[30] -pin target_adder Imm_Ext[30]
load net Imm_Ext[31] -attr @rip Imm_Ext[31] -pin alu_input_mux Imm_Ext[31] -pin extender Imm_Ext[31] -pin target_adder Imm_Ext[31]
load net Imm_Ext[3] -attr @rip Imm_Ext[3] -pin alu_input_mux Imm_Ext[3] -pin extender Imm_Ext[3] -pin target_adder Imm_Ext[3]
load net Imm_Ext[4] -attr @rip Imm_Ext[4] -pin alu_input_mux Imm_Ext[4] -pin extender Imm_Ext[4] -pin target_adder Imm_Ext[4]
load net Imm_Ext[5] -attr @rip Imm_Ext[5] -pin alu_input_mux Imm_Ext[5] -pin extender Imm_Ext[5] -pin target_adder Imm_Ext[5]
load net Imm_Ext[6] -attr @rip Imm_Ext[6] -pin alu_input_mux Imm_Ext[6] -pin extender Imm_Ext[6] -pin target_adder Imm_Ext[6]
load net Imm_Ext[7] -attr @rip Imm_Ext[7] -pin alu_input_mux Imm_Ext[7] -pin extender Imm_Ext[7] -pin target_adder Imm_Ext[7]
load net Imm_Ext[8] -attr @rip Imm_Ext[8] -pin alu_input_mux Imm_Ext[8] -pin extender Imm_Ext[8] -pin target_adder Imm_Ext[8]
load net Imm_Ext[9] -attr @rip Imm_Ext[9] -pin alu_input_mux Imm_Ext[9] -pin extender Imm_Ext[9] -pin target_adder Imm_Ext[9]
load net Imm_Src[0] -attr @rip Imm_Src[0] -pin ctrl Imm_Src[0] -pin extender Immsrc[0]
load net Imm_Src[1] -attr @rip Imm_Src[1] -pin ctrl Imm_Src[1] -pin extender Immsrc[1]
load net RD1[0] -attr @rip RD1[0] -pin alu_unit Reg1[0] -pin rf RD1[0]
load net RD1[10] -attr @rip RD1[10] -pin alu_unit Reg1[10] -pin rf RD1[10]
load net RD1[11] -attr @rip RD1[11] -pin alu_unit Reg1[11] -pin rf RD1[11]
load net RD1[12] -attr @rip RD1[12] -pin alu_unit Reg1[12] -pin rf RD1[12]
load net RD1[13] -attr @rip RD1[13] -pin alu_unit Reg1[13] -pin rf RD1[13]
load net RD1[14] -attr @rip RD1[14] -pin alu_unit Reg1[14] -pin rf RD1[14]
load net RD1[15] -attr @rip RD1[15] -pin alu_unit Reg1[15] -pin rf RD1[15]
load net RD1[16] -attr @rip RD1[16] -pin alu_unit Reg1[16] -pin rf RD1[16]
load net RD1[17] -attr @rip RD1[17] -pin alu_unit Reg1[17] -pin rf RD1[17]
load net RD1[18] -attr @rip RD1[18] -pin alu_unit Reg1[18] -pin rf RD1[18]
load net RD1[19] -attr @rip RD1[19] -pin alu_unit Reg1[19] -pin rf RD1[19]
load net RD1[1] -attr @rip RD1[1] -pin alu_unit Reg1[1] -pin rf RD1[1]
load net RD1[20] -attr @rip RD1[20] -pin alu_unit Reg1[20] -pin rf RD1[20]
load net RD1[21] -attr @rip RD1[21] -pin alu_unit Reg1[21] -pin rf RD1[21]
load net RD1[22] -attr @rip RD1[22] -pin alu_unit Reg1[22] -pin rf RD1[22]
load net RD1[23] -attr @rip RD1[23] -pin alu_unit Reg1[23] -pin rf RD1[23]
load net RD1[24] -attr @rip RD1[24] -pin alu_unit Reg1[24] -pin rf RD1[24]
load net RD1[25] -attr @rip RD1[25] -pin alu_unit Reg1[25] -pin rf RD1[25]
load net RD1[26] -attr @rip RD1[26] -pin alu_unit Reg1[26] -pin rf RD1[26]
load net RD1[27] -attr @rip RD1[27] -pin alu_unit Reg1[27] -pin rf RD1[27]
load net RD1[28] -attr @rip RD1[28] -pin alu_unit Reg1[28] -pin rf RD1[28]
load net RD1[29] -attr @rip RD1[29] -pin alu_unit Reg1[29] -pin rf RD1[29]
load net RD1[2] -attr @rip RD1[2] -pin alu_unit Reg1[2] -pin rf RD1[2]
load net RD1[30] -attr @rip RD1[30] -pin alu_unit Reg1[30] -pin rf RD1[30]
load net RD1[31] -attr @rip RD1[31] -pin alu_unit Reg1[31] -pin rf RD1[31]
load net RD1[3] -attr @rip RD1[3] -pin alu_unit Reg1[3] -pin rf RD1[3]
load net RD1[4] -attr @rip RD1[4] -pin alu_unit Reg1[4] -pin rf RD1[4]
load net RD1[5] -attr @rip RD1[5] -pin alu_unit Reg1[5] -pin rf RD1[5]
load net RD1[6] -attr @rip RD1[6] -pin alu_unit Reg1[6] -pin rf RD1[6]
load net RD1[7] -attr @rip RD1[7] -pin alu_unit Reg1[7] -pin rf RD1[7]
load net RD1[8] -attr @rip RD1[8] -pin alu_unit Reg1[8] -pin rf RD1[8]
load net RD1[9] -attr @rip RD1[9] -pin alu_unit Reg1[9] -pin rf RD1[9]
load net RD2[0] -attr @rip RD2[0] -pin alu_input_mux RD2[0] -pin dmem WD[0] -pin rf RD2[0]
load net RD2[10] -attr @rip RD2[10] -pin alu_input_mux RD2[10] -pin dmem WD[10] -pin rf RD2[10]
load net RD2[11] -attr @rip RD2[11] -pin alu_input_mux RD2[11] -pin dmem WD[11] -pin rf RD2[11]
load net RD2[12] -attr @rip RD2[12] -pin alu_input_mux RD2[12] -pin dmem WD[12] -pin rf RD2[12]
load net RD2[13] -attr @rip RD2[13] -pin alu_input_mux RD2[13] -pin dmem WD[13] -pin rf RD2[13]
load net RD2[14] -attr @rip RD2[14] -pin alu_input_mux RD2[14] -pin dmem WD[14] -pin rf RD2[14]
load net RD2[15] -attr @rip RD2[15] -pin alu_input_mux RD2[15] -pin dmem WD[15] -pin rf RD2[15]
load net RD2[16] -attr @rip RD2[16] -pin alu_input_mux RD2[16] -pin dmem WD[16] -pin rf RD2[16]
load net RD2[17] -attr @rip RD2[17] -pin alu_input_mux RD2[17] -pin dmem WD[17] -pin rf RD2[17]
load net RD2[18] -attr @rip RD2[18] -pin alu_input_mux RD2[18] -pin dmem WD[18] -pin rf RD2[18]
load net RD2[19] -attr @rip RD2[19] -pin alu_input_mux RD2[19] -pin dmem WD[19] -pin rf RD2[19]
load net RD2[1] -attr @rip RD2[1] -pin alu_input_mux RD2[1] -pin dmem WD[1] -pin rf RD2[1]
load net RD2[20] -attr @rip RD2[20] -pin alu_input_mux RD2[20] -pin dmem WD[20] -pin rf RD2[20]
load net RD2[21] -attr @rip RD2[21] -pin alu_input_mux RD2[21] -pin dmem WD[21] -pin rf RD2[21]
load net RD2[22] -attr @rip RD2[22] -pin alu_input_mux RD2[22] -pin dmem WD[22] -pin rf RD2[22]
load net RD2[23] -attr @rip RD2[23] -pin alu_input_mux RD2[23] -pin dmem WD[23] -pin rf RD2[23]
load net RD2[24] -attr @rip RD2[24] -pin alu_input_mux RD2[24] -pin dmem WD[24] -pin rf RD2[24]
load net RD2[25] -attr @rip RD2[25] -pin alu_input_mux RD2[25] -pin dmem WD[25] -pin rf RD2[25]
load net RD2[26] -attr @rip RD2[26] -pin alu_input_mux RD2[26] -pin dmem WD[26] -pin rf RD2[26]
load net RD2[27] -attr @rip RD2[27] -pin alu_input_mux RD2[27] -pin dmem WD[27] -pin rf RD2[27]
load net RD2[28] -attr @rip RD2[28] -pin alu_input_mux RD2[28] -pin dmem WD[28] -pin rf RD2[28]
load net RD2[29] -attr @rip RD2[29] -pin alu_input_mux RD2[29] -pin dmem WD[29] -pin rf RD2[29]
load net RD2[2] -attr @rip RD2[2] -pin alu_input_mux RD2[2] -pin dmem WD[2] -pin rf RD2[2]
load net RD2[30] -attr @rip RD2[30] -pin alu_input_mux RD2[30] -pin dmem WD[30] -pin rf RD2[30]
load net RD2[31] -attr @rip RD2[31] -pin alu_input_mux RD2[31] -pin dmem WD[31] -pin rf RD2[31]
load net RD2[3] -attr @rip RD2[3] -pin alu_input_mux RD2[3] -pin dmem WD[3] -pin rf RD2[3]
load net RD2[4] -attr @rip RD2[4] -pin alu_input_mux RD2[4] -pin dmem WD[4] -pin rf RD2[4]
load net RD2[5] -attr @rip RD2[5] -pin alu_input_mux RD2[5] -pin dmem WD[5] -pin rf RD2[5]
load net RD2[6] -attr @rip RD2[6] -pin alu_input_mux RD2[6] -pin dmem WD[6] -pin rf RD2[6]
load net RD2[7] -attr @rip RD2[7] -pin alu_input_mux RD2[7] -pin dmem WD[7] -pin rf RD2[7]
load net RD2[8] -attr @rip RD2[8] -pin alu_input_mux RD2[8] -pin dmem WD[8] -pin rf RD2[8]
load net RD2[9] -attr @rip RD2[9] -pin alu_input_mux RD2[9] -pin dmem WD[9] -pin rf RD2[9]
load net ReadData[0] -attr @rip RD[0] -pin dmem RD[0] -pin writeback_mux readdata[0]
load net ReadData[10] -attr @rip RD[10] -pin dmem RD[10] -pin writeback_mux readdata[10]
load net ReadData[11] -attr @rip RD[11] -pin dmem RD[11] -pin writeback_mux readdata[11]
load net ReadData[12] -attr @rip RD[12] -pin dmem RD[12] -pin writeback_mux readdata[12]
load net ReadData[13] -attr @rip RD[13] -pin dmem RD[13] -pin writeback_mux readdata[13]
load net ReadData[14] -attr @rip RD[14] -pin dmem RD[14] -pin writeback_mux readdata[14]
load net ReadData[15] -attr @rip RD[15] -pin dmem RD[15] -pin writeback_mux readdata[15]
load net ReadData[16] -attr @rip RD[16] -pin dmem RD[16] -pin writeback_mux readdata[16]
load net ReadData[17] -attr @rip RD[17] -pin dmem RD[17] -pin writeback_mux readdata[17]
load net ReadData[18] -attr @rip RD[18] -pin dmem RD[18] -pin writeback_mux readdata[18]
load net ReadData[19] -attr @rip RD[19] -pin dmem RD[19] -pin writeback_mux readdata[19]
load net ReadData[1] -attr @rip RD[1] -pin dmem RD[1] -pin writeback_mux readdata[1]
load net ReadData[20] -attr @rip RD[20] -pin dmem RD[20] -pin writeback_mux readdata[20]
load net ReadData[21] -attr @rip RD[21] -pin dmem RD[21] -pin writeback_mux readdata[21]
load net ReadData[22] -attr @rip RD[22] -pin dmem RD[22] -pin writeback_mux readdata[22]
load net ReadData[23] -attr @rip RD[23] -pin dmem RD[23] -pin writeback_mux readdata[23]
load net ReadData[24] -attr @rip RD[24] -pin dmem RD[24] -pin writeback_mux readdata[24]
load net ReadData[25] -attr @rip RD[25] -pin dmem RD[25] -pin writeback_mux readdata[25]
load net ReadData[26] -attr @rip RD[26] -pin dmem RD[26] -pin writeback_mux readdata[26]
load net ReadData[27] -attr @rip RD[27] -pin dmem RD[27] -pin writeback_mux readdata[27]
load net ReadData[28] -attr @rip RD[28] -pin dmem RD[28] -pin writeback_mux readdata[28]
load net ReadData[29] -attr @rip RD[29] -pin dmem RD[29] -pin writeback_mux readdata[29]
load net ReadData[2] -attr @rip RD[2] -pin dmem RD[2] -pin writeback_mux readdata[2]
load net ReadData[30] -attr @rip RD[30] -pin dmem RD[30] -pin writeback_mux readdata[30]
load net ReadData[31] -attr @rip RD[31] -pin dmem RD[31] -pin writeback_mux readdata[31]
load net ReadData[3] -attr @rip RD[3] -pin dmem RD[3] -pin writeback_mux readdata[3]
load net ReadData[4] -attr @rip RD[4] -pin dmem RD[4] -pin writeback_mux readdata[4]
load net ReadData[5] -attr @rip RD[5] -pin dmem RD[5] -pin writeback_mux readdata[5]
load net ReadData[6] -attr @rip RD[6] -pin dmem RD[6] -pin writeback_mux readdata[6]
load net ReadData[7] -attr @rip RD[7] -pin dmem RD[7] -pin writeback_mux readdata[7]
load net ReadData[8] -attr @rip RD[8] -pin dmem RD[8] -pin writeback_mux readdata[8]
load net ReadData[9] -attr @rip RD[9] -pin dmem RD[9] -pin writeback_mux readdata[9]
load net Result[0] -attr @rip Result[0] -pin rf WD3[0] -pin writeback_mux Result[0]
load net Result[10] -attr @rip Result[10] -pin rf WD3[10] -pin writeback_mux Result[10]
load net Result[11] -attr @rip Result[11] -pin rf WD3[11] -pin writeback_mux Result[11]
load net Result[12] -attr @rip Result[12] -pin rf WD3[12] -pin writeback_mux Result[12]
load net Result[13] -attr @rip Result[13] -pin rf WD3[13] -pin writeback_mux Result[13]
load net Result[14] -attr @rip Result[14] -pin rf WD3[14] -pin writeback_mux Result[14]
load net Result[15] -attr @rip Result[15] -pin rf WD3[15] -pin writeback_mux Result[15]
load net Result[16] -attr @rip Result[16] -pin rf WD3[16] -pin writeback_mux Result[16]
load net Result[17] -attr @rip Result[17] -pin rf WD3[17] -pin writeback_mux Result[17]
load net Result[18] -attr @rip Result[18] -pin rf WD3[18] -pin writeback_mux Result[18]
load net Result[19] -attr @rip Result[19] -pin rf WD3[19] -pin writeback_mux Result[19]
load net Result[1] -attr @rip Result[1] -pin rf WD3[1] -pin writeback_mux Result[1]
load net Result[20] -attr @rip Result[20] -pin rf WD3[20] -pin writeback_mux Result[20]
load net Result[21] -attr @rip Result[21] -pin rf WD3[21] -pin writeback_mux Result[21]
load net Result[22] -attr @rip Result[22] -pin rf WD3[22] -pin writeback_mux Result[22]
load net Result[23] -attr @rip Result[23] -pin rf WD3[23] -pin writeback_mux Result[23]
load net Result[24] -attr @rip Result[24] -pin rf WD3[24] -pin writeback_mux Result[24]
load net Result[25] -attr @rip Result[25] -pin rf WD3[25] -pin writeback_mux Result[25]
load net Result[26] -attr @rip Result[26] -pin rf WD3[26] -pin writeback_mux Result[26]
load net Result[27] -attr @rip Result[27] -pin rf WD3[27] -pin writeback_mux Result[27]
load net Result[28] -attr @rip Result[28] -pin rf WD3[28] -pin writeback_mux Result[28]
load net Result[29] -attr @rip Result[29] -pin rf WD3[29] -pin writeback_mux Result[29]
load net Result[2] -attr @rip Result[2] -pin rf WD3[2] -pin writeback_mux Result[2]
load net Result[30] -attr @rip Result[30] -pin rf WD3[30] -pin writeback_mux Result[30]
load net Result[31] -attr @rip Result[31] -pin rf WD3[31] -pin writeback_mux Result[31]
load net Result[3] -attr @rip Result[3] -pin rf WD3[3] -pin writeback_mux Result[3]
load net Result[4] -attr @rip Result[4] -pin rf WD3[4] -pin writeback_mux Result[4]
load net Result[5] -attr @rip Result[5] -pin rf WD3[5] -pin writeback_mux Result[5]
load net Result[6] -attr @rip Result[6] -pin rf WD3[6] -pin writeback_mux Result[6]
load net Result[7] -attr @rip Result[7] -pin rf WD3[7] -pin writeback_mux Result[7]
load net Result[8] -attr @rip Result[8] -pin rf WD3[8] -pin writeback_mux Result[8]
load net Result[9] -attr @rip Result[9] -pin rf WD3[9] -pin writeback_mux Result[9]
load net Result_Src[0] -attr @rip Result_Src[0] -pin ctrl Result_Src[0] -pin writeback_mux ResultSrc[0]
load net Result_Src[1] -attr @rip Result_Src[1] -pin ctrl Result_Src[1] -pin writeback_mux ResultSrc[1]
load net Src_B[0] -attr @rip Src_B[0] -pin alu_input_mux Src_B[0] -pin alu_unit Reg2[0]
load net Src_B[10] -attr @rip Src_B[10] -pin alu_input_mux Src_B[10] -pin alu_unit Reg2[10]
load net Src_B[11] -attr @rip Src_B[11] -pin alu_input_mux Src_B[11] -pin alu_unit Reg2[11]
load net Src_B[12] -attr @rip Src_B[12] -pin alu_input_mux Src_B[12] -pin alu_unit Reg2[12]
load net Src_B[13] -attr @rip Src_B[13] -pin alu_input_mux Src_B[13] -pin alu_unit Reg2[13]
load net Src_B[14] -attr @rip Src_B[14] -pin alu_input_mux Src_B[14] -pin alu_unit Reg2[14]
load net Src_B[15] -attr @rip Src_B[15] -pin alu_input_mux Src_B[15] -pin alu_unit Reg2[15]
load net Src_B[16] -attr @rip Src_B[16] -pin alu_input_mux Src_B[16] -pin alu_unit Reg2[16]
load net Src_B[17] -attr @rip Src_B[17] -pin alu_input_mux Src_B[17] -pin alu_unit Reg2[17]
load net Src_B[18] -attr @rip Src_B[18] -pin alu_input_mux Src_B[18] -pin alu_unit Reg2[18]
load net Src_B[19] -attr @rip Src_B[19] -pin alu_input_mux Src_B[19] -pin alu_unit Reg2[19]
load net Src_B[1] -attr @rip Src_B[1] -pin alu_input_mux Src_B[1] -pin alu_unit Reg2[1]
load net Src_B[20] -attr @rip Src_B[20] -pin alu_input_mux Src_B[20] -pin alu_unit Reg2[20]
load net Src_B[21] -attr @rip Src_B[21] -pin alu_input_mux Src_B[21] -pin alu_unit Reg2[21]
load net Src_B[22] -attr @rip Src_B[22] -pin alu_input_mux Src_B[22] -pin alu_unit Reg2[22]
load net Src_B[23] -attr @rip Src_B[23] -pin alu_input_mux Src_B[23] -pin alu_unit Reg2[23]
load net Src_B[24] -attr @rip Src_B[24] -pin alu_input_mux Src_B[24] -pin alu_unit Reg2[24]
load net Src_B[25] -attr @rip Src_B[25] -pin alu_input_mux Src_B[25] -pin alu_unit Reg2[25]
load net Src_B[26] -attr @rip Src_B[26] -pin alu_input_mux Src_B[26] -pin alu_unit Reg2[26]
load net Src_B[27] -attr @rip Src_B[27] -pin alu_input_mux Src_B[27] -pin alu_unit Reg2[27]
load net Src_B[28] -attr @rip Src_B[28] -pin alu_input_mux Src_B[28] -pin alu_unit Reg2[28]
load net Src_B[29] -attr @rip Src_B[29] -pin alu_input_mux Src_B[29] -pin alu_unit Reg2[29]
load net Src_B[2] -attr @rip Src_B[2] -pin alu_input_mux Src_B[2] -pin alu_unit Reg2[2]
load net Src_B[30] -attr @rip Src_B[30] -pin alu_input_mux Src_B[30] -pin alu_unit Reg2[30]
load net Src_B[31] -attr @rip Src_B[31] -pin alu_input_mux Src_B[31] -pin alu_unit Reg2[31]
load net Src_B[3] -attr @rip Src_B[3] -pin alu_input_mux Src_B[3] -pin alu_unit Reg2[3]
load net Src_B[4] -attr @rip Src_B[4] -pin alu_input_mux Src_B[4] -pin alu_unit Reg2[4]
load net Src_B[5] -attr @rip Src_B[5] -pin alu_input_mux Src_B[5] -pin alu_unit Reg2[5]
load net Src_B[6] -attr @rip Src_B[6] -pin alu_input_mux Src_B[6] -pin alu_unit Reg2[6]
load net Src_B[7] -attr @rip Src_B[7] -pin alu_input_mux Src_B[7] -pin alu_unit Reg2[7]
load net Src_B[8] -attr @rip Src_B[8] -pin alu_input_mux Src_B[8] -pin alu_unit Reg2[8]
load net Src_B[9] -attr @rip Src_B[9] -pin alu_input_mux Src_B[9] -pin alu_unit Reg2[9]
load net clk -port clk -pin dmem clk -pin pc_register clk -pin rf clk
netloc clk 1 0 6 NJ 520 NJ 520 NJ 520 940 190 NJ 190 1640J
load net instruction_code[0] -attr @rip instruction_code[0] -pin ctrl op[0] -pin imem instruction_code[0]
load net instruction_code[10] -attr @rip instruction_code[10] -pin extender instruction[10] -pin imem instruction_code[10] -pin rf A3[3]
load net instruction_code[11] -attr @rip instruction_code[11] -pin extender instruction[11] -pin imem instruction_code[11] -pin rf A3[4]
load net instruction_code[12] -attr @rip instruction_code[12] -pin ctrl func3[0] -pin extender instruction[12] -pin imem instruction_code[12]
load net instruction_code[13] -attr @rip instruction_code[13] -pin ctrl func3[1] -pin extender instruction[13] -pin imem instruction_code[13]
load net instruction_code[14] -attr @rip instruction_code[14] -pin ctrl func3[2] -pin extender instruction[14] -pin imem instruction_code[14]
load net instruction_code[15] -attr @rip instruction_code[15] -pin extender instruction[15] -pin imem instruction_code[15] -pin rf A1[0]
load net instruction_code[16] -attr @rip instruction_code[16] -pin extender instruction[16] -pin imem instruction_code[16] -pin rf A1[1]
load net instruction_code[17] -attr @rip instruction_code[17] -pin extender instruction[17] -pin imem instruction_code[17] -pin rf A1[2]
load net instruction_code[18] -attr @rip instruction_code[18] -pin extender instruction[18] -pin imem instruction_code[18] -pin rf A1[3]
load net instruction_code[19] -attr @rip instruction_code[19] -pin extender instruction[19] -pin imem instruction_code[19] -pin rf A1[4]
load net instruction_code[1] -attr @rip instruction_code[1] -pin ctrl op[1] -pin imem instruction_code[1]
load net instruction_code[20] -attr @rip instruction_code[20] -pin extender instruction[20] -pin imem instruction_code[20] -pin rf A2[0]
load net instruction_code[21] -attr @rip instruction_code[21] -pin extender instruction[21] -pin imem instruction_code[21] -pin rf A2[1]
load net instruction_code[22] -attr @rip instruction_code[22] -pin extender instruction[22] -pin imem instruction_code[22] -pin rf A2[2]
load net instruction_code[23] -attr @rip instruction_code[23] -pin extender instruction[23] -pin imem instruction_code[23] -pin rf A2[3]
load net instruction_code[24] -attr @rip instruction_code[24] -pin extender instruction[24] -pin imem instruction_code[24] -pin rf A2[4]
load net instruction_code[25] -attr @rip instruction_code[25] -pin ctrl func7[0] -pin extender instruction[25] -pin imem instruction_code[25]
load net instruction_code[26] -attr @rip instruction_code[26] -pin ctrl func7[1] -pin extender instruction[26] -pin imem instruction_code[26]
load net instruction_code[27] -attr @rip instruction_code[27] -pin ctrl func7[2] -pin extender instruction[27] -pin imem instruction_code[27]
load net instruction_code[28] -attr @rip instruction_code[28] -pin ctrl func7[3] -pin extender instruction[28] -pin imem instruction_code[28]
load net instruction_code[29] -attr @rip instruction_code[29] -pin ctrl func7[4] -pin extender instruction[29] -pin imem instruction_code[29]
load net instruction_code[2] -attr @rip instruction_code[2] -pin ctrl op[2] -pin imem instruction_code[2]
load net instruction_code[30] -attr @rip instruction_code[30] -pin ctrl func7[5] -pin extender instruction[30] -pin imem instruction_code[30]
load net instruction_code[31] -attr @rip instruction_code[31] -pin ctrl func7[6] -pin extender instruction[31] -pin imem instruction_code[31]
load net instruction_code[3] -attr @rip instruction_code[3] -pin ctrl op[3] -pin imem instruction_code[3]
load net instruction_code[4] -attr @rip instruction_code[4] -pin ctrl op[4] -pin imem instruction_code[4]
load net instruction_code[5] -attr @rip instruction_code[5] -pin ctrl op[5] -pin imem instruction_code[5]
load net instruction_code[6] -attr @rip instruction_code[6] -pin ctrl op[6] -pin imem instruction_code[6]
load net instruction_code[7] -attr @rip instruction_code[7] -pin extender instruction[7] -pin imem instruction_code[7] -pin rf A3[0]
load net instruction_code[8] -attr @rip instruction_code[8] -pin extender instruction[8] -pin imem instruction_code[8] -pin rf A3[1]
load net instruction_code[9] -attr @rip instruction_code[9] -pin extender instruction[9] -pin imem instruction_code[9] -pin rf A3[2]
load net memwrite -pin ctrl memwrite -pin dmem WE
netloc memwrite 1 3 6 980 290 NJ 290 NJ 290 NJ 290 NJ 290 2480
load net pc[0] -attr @rip pc[0] -pin imem pc[0] -pin pc_register pc[0] -pin plus4_adder pc_in[0] -pin target_adder pc[0]
load net pc[10] -attr @rip pc[10] -pin imem pc[10] -pin pc_register pc[10] -pin plus4_adder pc_in[10] -pin target_adder pc[10]
load net pc[11] -attr @rip pc[11] -pin imem pc[11] -pin pc_register pc[11] -pin plus4_adder pc_in[11] -pin target_adder pc[11]
load net pc[12] -attr @rip pc[12] -pin imem pc[12] -pin pc_register pc[12] -pin plus4_adder pc_in[12] -pin target_adder pc[12]
load net pc[13] -attr @rip pc[13] -pin imem pc[13] -pin pc_register pc[13] -pin plus4_adder pc_in[13] -pin target_adder pc[13]
load net pc[14] -attr @rip pc[14] -pin imem pc[14] -pin pc_register pc[14] -pin plus4_adder pc_in[14] -pin target_adder pc[14]
load net pc[15] -attr @rip pc[15] -pin imem pc[15] -pin pc_register pc[15] -pin plus4_adder pc_in[15] -pin target_adder pc[15]
load net pc[16] -attr @rip pc[16] -pin imem pc[16] -pin pc_register pc[16] -pin plus4_adder pc_in[16] -pin target_adder pc[16]
load net pc[17] -attr @rip pc[17] -pin imem pc[17] -pin pc_register pc[17] -pin plus4_adder pc_in[17] -pin target_adder pc[17]
load net pc[18] -attr @rip pc[18] -pin imem pc[18] -pin pc_register pc[18] -pin plus4_adder pc_in[18] -pin target_adder pc[18]
load net pc[19] -attr @rip pc[19] -pin imem pc[19] -pin pc_register pc[19] -pin plus4_adder pc_in[19] -pin target_adder pc[19]
load net pc[1] -attr @rip pc[1] -pin imem pc[1] -pin pc_register pc[1] -pin plus4_adder pc_in[1] -pin target_adder pc[1]
load net pc[20] -attr @rip pc[20] -pin imem pc[20] -pin pc_register pc[20] -pin plus4_adder pc_in[20] -pin target_adder pc[20]
load net pc[21] -attr @rip pc[21] -pin imem pc[21] -pin pc_register pc[21] -pin plus4_adder pc_in[21] -pin target_adder pc[21]
load net pc[22] -attr @rip pc[22] -pin imem pc[22] -pin pc_register pc[22] -pin plus4_adder pc_in[22] -pin target_adder pc[22]
load net pc[23] -attr @rip pc[23] -pin imem pc[23] -pin pc_register pc[23] -pin plus4_adder pc_in[23] -pin target_adder pc[23]
load net pc[24] -attr @rip pc[24] -pin imem pc[24] -pin pc_register pc[24] -pin plus4_adder pc_in[24] -pin target_adder pc[24]
load net pc[25] -attr @rip pc[25] -pin imem pc[25] -pin pc_register pc[25] -pin plus4_adder pc_in[25] -pin target_adder pc[25]
load net pc[26] -attr @rip pc[26] -pin imem pc[26] -pin pc_register pc[26] -pin plus4_adder pc_in[26] -pin target_adder pc[26]
load net pc[27] -attr @rip pc[27] -pin imem pc[27] -pin pc_register pc[27] -pin plus4_adder pc_in[27] -pin target_adder pc[27]
load net pc[28] -attr @rip pc[28] -pin imem pc[28] -pin pc_register pc[28] -pin plus4_adder pc_in[28] -pin target_adder pc[28]
load net pc[29] -attr @rip pc[29] -pin imem pc[29] -pin pc_register pc[29] -pin plus4_adder pc_in[29] -pin target_adder pc[29]
load net pc[2] -attr @rip pc[2] -pin imem pc[2] -pin pc_register pc[2] -pin plus4_adder pc_in[2] -pin target_adder pc[2]
load net pc[30] -attr @rip pc[30] -pin imem pc[30] -pin pc_register pc[30] -pin plus4_adder pc_in[30] -pin target_adder pc[30]
load net pc[31] -attr @rip pc[31] -pin imem pc[31] -pin pc_register pc[31] -pin plus4_adder pc_in[31] -pin target_adder pc[31]
load net pc[3] -attr @rip pc[3] -pin imem pc[3] -pin pc_register pc[3] -pin plus4_adder pc_in[3] -pin target_adder pc[3]
load net pc[4] -attr @rip pc[4] -pin imem pc[4] -pin pc_register pc[4] -pin plus4_adder pc_in[4] -pin target_adder pc[4]
load net pc[5] -attr @rip pc[5] -pin imem pc[5] -pin pc_register pc[5] -pin plus4_adder pc_in[5] -pin target_adder pc[5]
load net pc[6] -attr @rip pc[6] -pin imem pc[6] -pin pc_register pc[6] -pin plus4_adder pc_in[6] -pin target_adder pc[6]
load net pc[7] -attr @rip pc[7] -pin imem pc[7] -pin pc_register pc[7] -pin plus4_adder pc_in[7] -pin target_adder pc[7]
load net pc[8] -attr @rip pc[8] -pin imem pc[8] -pin pc_register pc[8] -pin plus4_adder pc_in[8] -pin target_adder pc[8]
load net pc[9] -attr @rip pc[9] -pin imem pc[9] -pin pc_register pc[9] -pin plus4_adder pc_in[9] -pin target_adder pc[9]
load net pc_next[0] -attr @rip pc_next[0] -pin next_pc_mux pc_next[0] -pin pc_register pc_next[0]
load net pc_next[10] -attr @rip pc_next[10] -pin next_pc_mux pc_next[10] -pin pc_register pc_next[10]
load net pc_next[11] -attr @rip pc_next[11] -pin next_pc_mux pc_next[11] -pin pc_register pc_next[11]
load net pc_next[12] -attr @rip pc_next[12] -pin next_pc_mux pc_next[12] -pin pc_register pc_next[12]
load net pc_next[13] -attr @rip pc_next[13] -pin next_pc_mux pc_next[13] -pin pc_register pc_next[13]
load net pc_next[14] -attr @rip pc_next[14] -pin next_pc_mux pc_next[14] -pin pc_register pc_next[14]
load net pc_next[15] -attr @rip pc_next[15] -pin next_pc_mux pc_next[15] -pin pc_register pc_next[15]
load net pc_next[16] -attr @rip pc_next[16] -pin next_pc_mux pc_next[16] -pin pc_register pc_next[16]
load net pc_next[17] -attr @rip pc_next[17] -pin next_pc_mux pc_next[17] -pin pc_register pc_next[17]
load net pc_next[18] -attr @rip pc_next[18] -pin next_pc_mux pc_next[18] -pin pc_register pc_next[18]
load net pc_next[19] -attr @rip pc_next[19] -pin next_pc_mux pc_next[19] -pin pc_register pc_next[19]
load net pc_next[1] -attr @rip pc_next[1] -pin next_pc_mux pc_next[1] -pin pc_register pc_next[1]
load net pc_next[20] -attr @rip pc_next[20] -pin next_pc_mux pc_next[20] -pin pc_register pc_next[20]
load net pc_next[21] -attr @rip pc_next[21] -pin next_pc_mux pc_next[21] -pin pc_register pc_next[21]
load net pc_next[22] -attr @rip pc_next[22] -pin next_pc_mux pc_next[22] -pin pc_register pc_next[22]
load net pc_next[23] -attr @rip pc_next[23] -pin next_pc_mux pc_next[23] -pin pc_register pc_next[23]
load net pc_next[24] -attr @rip pc_next[24] -pin next_pc_mux pc_next[24] -pin pc_register pc_next[24]
load net pc_next[25] -attr @rip pc_next[25] -pin next_pc_mux pc_next[25] -pin pc_register pc_next[25]
load net pc_next[26] -attr @rip pc_next[26] -pin next_pc_mux pc_next[26] -pin pc_register pc_next[26]
load net pc_next[27] -attr @rip pc_next[27] -pin next_pc_mux pc_next[27] -pin pc_register pc_next[27]
load net pc_next[28] -attr @rip pc_next[28] -pin next_pc_mux pc_next[28] -pin pc_register pc_next[28]
load net pc_next[29] -attr @rip pc_next[29] -pin next_pc_mux pc_next[29] -pin pc_register pc_next[29]
load net pc_next[2] -attr @rip pc_next[2] -pin next_pc_mux pc_next[2] -pin pc_register pc_next[2]
load net pc_next[30] -attr @rip pc_next[30] -pin next_pc_mux pc_next[30] -pin pc_register pc_next[30]
load net pc_next[31] -attr @rip pc_next[31] -pin next_pc_mux pc_next[31] -pin pc_register pc_next[31]
load net pc_next[3] -attr @rip pc_next[3] -pin next_pc_mux pc_next[3] -pin pc_register pc_next[3]
load net pc_next[4] -attr @rip pc_next[4] -pin next_pc_mux pc_next[4] -pin pc_register pc_next[4]
load net pc_next[5] -attr @rip pc_next[5] -pin next_pc_mux pc_next[5] -pin pc_register pc_next[5]
load net pc_next[6] -attr @rip pc_next[6] -pin next_pc_mux pc_next[6] -pin pc_register pc_next[6]
load net pc_next[7] -attr @rip pc_next[7] -pin next_pc_mux pc_next[7] -pin pc_register pc_next[7]
load net pc_next[8] -attr @rip pc_next[8] -pin next_pc_mux pc_next[8] -pin pc_register pc_next[8]
load net pc_next[9] -attr @rip pc_next[9] -pin next_pc_mux pc_next[9] -pin pc_register pc_next[9]
load net pc_plus4[0] -attr @rip pc_plus4[0] -pin next_pc_mux pc_plus4[0] -pin plus4_adder pc_plus4[0] -pin writeback_mux pc_plus_4[0]
load net pc_plus4[10] -attr @rip pc_plus4[10] -pin next_pc_mux pc_plus4[10] -pin plus4_adder pc_plus4[10] -pin writeback_mux pc_plus_4[10]
load net pc_plus4[11] -attr @rip pc_plus4[11] -pin next_pc_mux pc_plus4[11] -pin plus4_adder pc_plus4[11] -pin writeback_mux pc_plus_4[11]
load net pc_plus4[12] -attr @rip pc_plus4[12] -pin next_pc_mux pc_plus4[12] -pin plus4_adder pc_plus4[12] -pin writeback_mux pc_plus_4[12]
load net pc_plus4[13] -attr @rip pc_plus4[13] -pin next_pc_mux pc_plus4[13] -pin plus4_adder pc_plus4[13] -pin writeback_mux pc_plus_4[13]
load net pc_plus4[14] -attr @rip pc_plus4[14] -pin next_pc_mux pc_plus4[14] -pin plus4_adder pc_plus4[14] -pin writeback_mux pc_plus_4[14]
load net pc_plus4[15] -attr @rip pc_plus4[15] -pin next_pc_mux pc_plus4[15] -pin plus4_adder pc_plus4[15] -pin writeback_mux pc_plus_4[15]
load net pc_plus4[16] -attr @rip pc_plus4[16] -pin next_pc_mux pc_plus4[16] -pin plus4_adder pc_plus4[16] -pin writeback_mux pc_plus_4[16]
load net pc_plus4[17] -attr @rip pc_plus4[17] -pin next_pc_mux pc_plus4[17] -pin plus4_adder pc_plus4[17] -pin writeback_mux pc_plus_4[17]
load net pc_plus4[18] -attr @rip pc_plus4[18] -pin next_pc_mux pc_plus4[18] -pin plus4_adder pc_plus4[18] -pin writeback_mux pc_plus_4[18]
load net pc_plus4[19] -attr @rip pc_plus4[19] -pin next_pc_mux pc_plus4[19] -pin plus4_adder pc_plus4[19] -pin writeback_mux pc_plus_4[19]
load net pc_plus4[1] -attr @rip pc_plus4[1] -pin next_pc_mux pc_plus4[1] -pin plus4_adder pc_plus4[1] -pin writeback_mux pc_plus_4[1]
load net pc_plus4[20] -attr @rip pc_plus4[20] -pin next_pc_mux pc_plus4[20] -pin plus4_adder pc_plus4[20] -pin writeback_mux pc_plus_4[20]
load net pc_plus4[21] -attr @rip pc_plus4[21] -pin next_pc_mux pc_plus4[21] -pin plus4_adder pc_plus4[21] -pin writeback_mux pc_plus_4[21]
load net pc_plus4[22] -attr @rip pc_plus4[22] -pin next_pc_mux pc_plus4[22] -pin plus4_adder pc_plus4[22] -pin writeback_mux pc_plus_4[22]
load net pc_plus4[23] -attr @rip pc_plus4[23] -pin next_pc_mux pc_plus4[23] -pin plus4_adder pc_plus4[23] -pin writeback_mux pc_plus_4[23]
load net pc_plus4[24] -attr @rip pc_plus4[24] -pin next_pc_mux pc_plus4[24] -pin plus4_adder pc_plus4[24] -pin writeback_mux pc_plus_4[24]
load net pc_plus4[25] -attr @rip pc_plus4[25] -pin next_pc_mux pc_plus4[25] -pin plus4_adder pc_plus4[25] -pin writeback_mux pc_plus_4[25]
load net pc_plus4[26] -attr @rip pc_plus4[26] -pin next_pc_mux pc_plus4[26] -pin plus4_adder pc_plus4[26] -pin writeback_mux pc_plus_4[26]
load net pc_plus4[27] -attr @rip pc_plus4[27] -pin next_pc_mux pc_plus4[27] -pin plus4_adder pc_plus4[27] -pin writeback_mux pc_plus_4[27]
load net pc_plus4[28] -attr @rip pc_plus4[28] -pin next_pc_mux pc_plus4[28] -pin plus4_adder pc_plus4[28] -pin writeback_mux pc_plus_4[28]
load net pc_plus4[29] -attr @rip pc_plus4[29] -pin next_pc_mux pc_plus4[29] -pin plus4_adder pc_plus4[29] -pin writeback_mux pc_plus_4[29]
load net pc_plus4[2] -attr @rip pc_plus4[2] -pin next_pc_mux pc_plus4[2] -pin plus4_adder pc_plus4[2] -pin writeback_mux pc_plus_4[2]
load net pc_plus4[30] -attr @rip pc_plus4[30] -pin next_pc_mux pc_plus4[30] -pin plus4_adder pc_plus4[30] -pin writeback_mux pc_plus_4[30]
load net pc_plus4[31] -attr @rip pc_plus4[31] -pin next_pc_mux pc_plus4[31] -pin plus4_adder pc_plus4[31] -pin writeback_mux pc_plus_4[31]
load net pc_plus4[3] -attr @rip pc_plus4[3] -pin next_pc_mux pc_plus4[3] -pin plus4_adder pc_plus4[3] -pin writeback_mux pc_plus_4[3]
load net pc_plus4[4] -attr @rip pc_plus4[4] -pin next_pc_mux pc_plus4[4] -pin plus4_adder pc_plus4[4] -pin writeback_mux pc_plus_4[4]
load net pc_plus4[5] -attr @rip pc_plus4[5] -pin next_pc_mux pc_plus4[5] -pin plus4_adder pc_plus4[5] -pin writeback_mux pc_plus_4[5]
load net pc_plus4[6] -attr @rip pc_plus4[6] -pin next_pc_mux pc_plus4[6] -pin plus4_adder pc_plus4[6] -pin writeback_mux pc_plus_4[6]
load net pc_plus4[7] -attr @rip pc_plus4[7] -pin next_pc_mux pc_plus4[7] -pin plus4_adder pc_plus4[7] -pin writeback_mux pc_plus_4[7]
load net pc_plus4[8] -attr @rip pc_plus4[8] -pin next_pc_mux pc_plus4[8] -pin plus4_adder pc_plus4[8] -pin writeback_mux pc_plus_4[8]
load net pc_plus4[9] -attr @rip pc_plus4[9] -pin next_pc_mux pc_plus4[9] -pin plus4_adder pc_plus4[9] -pin writeback_mux pc_plus_4[9]
load net pc_src -pin ctrl pc_src -pin next_pc_mux pc_src
netloc pc_src 1 2 7 650 430 NJ 430 NJ 430 NJ 430 NJ 430 NJ 430 2520
load net pc_target[0] -attr @rip pc_out[0] -pin next_pc_mux pc_target[0] -pin target_adder pc_out[0]
load net pc_target[10] -attr @rip pc_out[10] -pin next_pc_mux pc_target[10] -pin target_adder pc_out[10]
load net pc_target[11] -attr @rip pc_out[11] -pin next_pc_mux pc_target[11] -pin target_adder pc_out[11]
load net pc_target[12] -attr @rip pc_out[12] -pin next_pc_mux pc_target[12] -pin target_adder pc_out[12]
load net pc_target[13] -attr @rip pc_out[13] -pin next_pc_mux pc_target[13] -pin target_adder pc_out[13]
load net pc_target[14] -attr @rip pc_out[14] -pin next_pc_mux pc_target[14] -pin target_adder pc_out[14]
load net pc_target[15] -attr @rip pc_out[15] -pin next_pc_mux pc_target[15] -pin target_adder pc_out[15]
load net pc_target[16] -attr @rip pc_out[16] -pin next_pc_mux pc_target[16] -pin target_adder pc_out[16]
load net pc_target[17] -attr @rip pc_out[17] -pin next_pc_mux pc_target[17] -pin target_adder pc_out[17]
load net pc_target[18] -attr @rip pc_out[18] -pin next_pc_mux pc_target[18] -pin target_adder pc_out[18]
load net pc_target[19] -attr @rip pc_out[19] -pin next_pc_mux pc_target[19] -pin target_adder pc_out[19]
load net pc_target[1] -attr @rip pc_out[1] -pin next_pc_mux pc_target[1] -pin target_adder pc_out[1]
load net pc_target[20] -attr @rip pc_out[20] -pin next_pc_mux pc_target[20] -pin target_adder pc_out[20]
load net pc_target[21] -attr @rip pc_out[21] -pin next_pc_mux pc_target[21] -pin target_adder pc_out[21]
load net pc_target[22] -attr @rip pc_out[22] -pin next_pc_mux pc_target[22] -pin target_adder pc_out[22]
load net pc_target[23] -attr @rip pc_out[23] -pin next_pc_mux pc_target[23] -pin target_adder pc_out[23]
load net pc_target[24] -attr @rip pc_out[24] -pin next_pc_mux pc_target[24] -pin target_adder pc_out[24]
load net pc_target[25] -attr @rip pc_out[25] -pin next_pc_mux pc_target[25] -pin target_adder pc_out[25]
load net pc_target[26] -attr @rip pc_out[26] -pin next_pc_mux pc_target[26] -pin target_adder pc_out[26]
load net pc_target[27] -attr @rip pc_out[27] -pin next_pc_mux pc_target[27] -pin target_adder pc_out[27]
load net pc_target[28] -attr @rip pc_out[28] -pin next_pc_mux pc_target[28] -pin target_adder pc_out[28]
load net pc_target[29] -attr @rip pc_out[29] -pin next_pc_mux pc_target[29] -pin target_adder pc_out[29]
load net pc_target[2] -attr @rip pc_out[2] -pin next_pc_mux pc_target[2] -pin target_adder pc_out[2]
load net pc_target[30] -attr @rip pc_out[30] -pin next_pc_mux pc_target[30] -pin target_adder pc_out[30]
load net pc_target[31] -attr @rip pc_out[31] -pin next_pc_mux pc_target[31] -pin target_adder pc_out[31]
load net pc_target[3] -attr @rip pc_out[3] -pin next_pc_mux pc_target[3] -pin target_adder pc_out[3]
load net pc_target[4] -attr @rip pc_out[4] -pin next_pc_mux pc_target[4] -pin target_adder pc_out[4]
load net pc_target[5] -attr @rip pc_out[5] -pin next_pc_mux pc_target[5] -pin target_adder pc_out[5]
load net pc_target[6] -attr @rip pc_out[6] -pin next_pc_mux pc_target[6] -pin target_adder pc_out[6]
load net pc_target[7] -attr @rip pc_out[7] -pin next_pc_mux pc_target[7] -pin target_adder pc_out[7]
load net pc_target[8] -attr @rip pc_out[8] -pin next_pc_mux pc_target[8] -pin target_adder pc_out[8]
load net pc_target[9] -attr @rip pc_out[9] -pin next_pc_mux pc_target[9] -pin target_adder pc_out[9]
load net regwrite -pin ctrl regwrite -pin rf reg_sel
netloc regwrite 1 5 4 1660 310 NJ 310 NJ 310 2460
load net reset -pin pc_register reset -port reset
netloc reset 1 0 4 NJ 550 NJ 550 NJ 550 NJ
load net zero -pin alu_unit zero -pin ctrl zero
netloc zero 1 7 1 2180 110n
load netBundle @Src_B 32 Src_B[31] Src_B[30] Src_B[29] Src_B[28] Src_B[27] Src_B[26] Src_B[25] Src_B[24] Src_B[23] Src_B[22] Src_B[21] Src_B[20] Src_B[19] Src_B[18] Src_B[17] Src_B[16] Src_B[15] Src_B[14] Src_B[13] Src_B[12] Src_B[11] Src_B[10] Src_B[9] Src_B[8] Src_B[7] Src_B[6] Src_B[5] Src_B[4] Src_B[3] Src_B[2] Src_B[1] Src_B[0] -autobundled
netbloc @Src_B 1 6 4 1920 370 NJ 370 NJ 370 2820
load netBundle @ALU_Result 32 ALU_Result[31] ALU_Result[30] ALU_Result[29] ALU_Result[28] ALU_Result[27] ALU_Result[26] ALU_Result[25] ALU_Result[24] ALU_Result[23] ALU_Result[22] ALU_Result[21] ALU_Result[20] ALU_Result[19] ALU_Result[18] ALU_Result[17] ALU_Result[16] ALU_Result[15] ALU_Result[14] ALU_Result[13] ALU_Result[12] ALU_Result[11] ALU_Result[10] ALU_Result[9] ALU_Result[8] ALU_Result[7] ALU_Result[6] ALU_Result[5] ALU_Result[4] ALU_Result[3] ALU_Result[2] ALU_Result[1] ALU_Result[0] -autobundled
netbloc @ALU_Result 1 3 5 980 30 1230 10 NJ 10 NJ 10 2180
load netBundle @ALU_ctrl 3 ALU_ctrl[2] ALU_ctrl[1] ALU_ctrl[0] -autobundled
netbloc @ALU_ctrl 1 6 3 1920 30 NJ 30 2460
load netBundle @Imm_Src 2 Imm_Src[1] Imm_Src[0] -autobundled
netbloc @Imm_Src 1 0 9 20 250 NJ 250 NJ 250 NJ 250 NJ 250 NJ 250 NJ 250 NJ 250 2540
load netBundle @Result_Src 2 Result_Src[1] Result_Src[0] -autobundled
netbloc @Result_Src 1 4 5 1270 270 NJ 270 NJ 270 NJ 270 2500
load netBundle @ReadData 32 ReadData[31] ReadData[30] ReadData[29] ReadData[28] ReadData[27] ReadData[26] ReadData[25] ReadData[24] ReadData[23] ReadData[22] ReadData[21] ReadData[20] ReadData[19] ReadData[18] ReadData[17] ReadData[16] ReadData[15] ReadData[14] ReadData[13] ReadData[12] ReadData[11] ReadData[10] ReadData[9] ReadData[8] ReadData[7] ReadData[6] ReadData[5] ReadData[4] ReadData[3] ReadData[2] ReadData[1] ReadData[0] -autobundled
netbloc @ReadData 1 4 1 1230 110n
load netBundle @Imm_Ext 32 Imm_Ext[31] Imm_Ext[30] Imm_Ext[29] Imm_Ext[28] Imm_Ext[27] Imm_Ext[26] Imm_Ext[25] Imm_Ext[24] Imm_Ext[23] Imm_Ext[22] Imm_Ext[21] Imm_Ext[20] Imm_Ext[19] Imm_Ext[18] Imm_Ext[17] Imm_Ext[16] Imm_Ext[15] Imm_Ext[14] Imm_Ext[13] Imm_Ext[12] Imm_Ext[11] Imm_Ext[10] Imm_Ext[9] Imm_Ext[8] Imm_Ext[7] Imm_Ext[6] Imm_Ext[5] Imm_Ext[4] Imm_Ext[3] Imm_Ext[2] Imm_Ext[1] Imm_Ext[0] -autobundled
netbloc @Imm_Ext 1 1 8 330 310 610J 450 NJ 450 NJ 450 NJ 450 NJ 450 NJ 450 2560
load netBundle @instruction_code 32 instruction_code[31] instruction_code[30] instruction_code[29] instruction_code[28] instruction_code[27] instruction_code[26] instruction_code[25] instruction_code[24] instruction_code[23] instruction_code[22] instruction_code[21] instruction_code[20] instruction_code[19] instruction_code[18] instruction_code[17] instruction_code[16] instruction_code[15] instruction_code[14] instruction_code[13] instruction_code[12] instruction_code[11] instruction_code[10] instruction_code[9] instruction_code[8] instruction_code[7] instruction_code[6] instruction_code[5] instruction_code[4] instruction_code[3] instruction_code[2] instruction_code[1] instruction_code[0] -autobundled
netbloc @instruction_code 1 0 8 40 270 NJ 270 NJ 270 960J 310 NJ 310 1620 230 NJ 230 2200
load netBundle @pc_next 32 pc_next[31] pc_next[30] pc_next[29] pc_next[28] pc_next[27] pc_next[26] pc_next[25] pc_next[24] pc_next[23] pc_next[22] pc_next[21] pc_next[20] pc_next[19] pc_next[18] pc_next[17] pc_next[16] pc_next[15] pc_next[14] pc_next[13] pc_next[12] pc_next[11] pc_next[10] pc_next[9] pc_next[8] pc_next[7] pc_next[6] pc_next[5] pc_next[4] pc_next[3] pc_next[2] pc_next[1] pc_next[0] -autobundled
netbloc @pc_next 1 3 1 980 350n
load netBundle @pc 32 pc[31] pc[30] pc[29] pc[28] pc[27] pc[26] pc[25] pc[24] pc[23] pc[22] pc[21] pc[20] pc[19] pc[18] pc[17] pc[16] pc[15] pc[14] pc[13] pc[12] pc[11] pc[10] pc[9] pc[8] pc[7] pc[6] pc[5] pc[4] pc[3] pc[2] pc[1] pc[0] -autobundled
netbloc @pc 1 1 4 330 590 NJ 590 NJ 590 1230
load netBundle @pc_plus4 32 pc_plus4[31] pc_plus4[30] pc_plus4[29] pc_plus4[28] pc_plus4[27] pc_plus4[26] pc_plus4[25] pc_plus4[24] pc_plus4[23] pc_plus4[22] pc_plus4[21] pc_plus4[20] pc_plus4[19] pc_plus4[18] pc_plus4[17] pc_plus4[16] pc_plus4[15] pc_plus4[14] pc_plus4[13] pc_plus4[12] pc_plus4[11] pc_plus4[10] pc_plus4[9] pc_plus4[8] pc_plus4[7] pc_plus4[6] pc_plus4[5] pc_plus4[4] pc_plus4[3] pc_plus4[2] pc_plus4[1] pc_plus4[0] -autobundled
netbloc @pc_plus4 1 2 3 630 410 NJ 410 1250
load netBundle @RD1 32 RD1[31] RD1[30] RD1[29] RD1[28] RD1[27] RD1[26] RD1[25] RD1[24] RD1[23] RD1[22] RD1[21] RD1[20] RD1[19] RD1[18] RD1[17] RD1[16] RD1[15] RD1[14] RD1[13] RD1[12] RD1[11] RD1[10] RD1[9] RD1[8] RD1[7] RD1[6] RD1[5] RD1[4] RD1[3] RD1[2] RD1[1] RD1[0] -autobundled
netbloc @RD1 1 6 1 N 110
load netBundle @RD2 32 RD2[31] RD2[30] RD2[29] RD2[28] RD2[27] RD2[26] RD2[25] RD2[24] RD2[23] RD2[22] RD2[21] RD2[20] RD2[19] RD2[18] RD2[17] RD2[16] RD2[15] RD2[14] RD2[13] RD2[12] RD2[11] RD2[10] RD2[9] RD2[8] RD2[7] RD2[6] RD2[5] RD2[4] RD2[3] RD2[2] RD2[1] RD2[0] -autobundled
netbloc @RD2 1 3 6 960 210 NJ 210 NJ 210 1900 330 NJ 330 NJ
load netBundle @pc_target 32 pc_target[31] pc_target[30] pc_target[29] pc_target[28] pc_target[27] pc_target[26] pc_target[25] pc_target[24] pc_target[23] pc_target[22] pc_target[21] pc_target[20] pc_target[19] pc_target[18] pc_target[17] pc_target[16] pc_target[15] pc_target[14] pc_target[13] pc_target[12] pc_target[11] pc_target[10] pc_target[9] pc_target[8] pc_target[7] pc_target[6] pc_target[5] pc_target[4] pc_target[3] pc_target[2] pc_target[1] pc_target[0] -autobundled
netbloc @pc_target 1 2 1 N 370
load netBundle @Result 32 Result[31] Result[30] Result[29] Result[28] Result[27] Result[26] Result[25] Result[24] Result[23] Result[22] Result[21] Result[20] Result[19] Result[18] Result[17] Result[16] Result[15] Result[14] Result[13] Result[12] Result[11] Result[10] Result[9] Result[8] Result[7] Result[6] Result[5] Result[4] Result[3] Result[2] Result[1] Result[0] -autobundled
netbloc @Result 1 5 1 1600 110n
levelinfo -pg 1 0 160 440 770 1090 1390 1750 2020 2290 2670 2840
pagesize -pg 1 -db -bbox -sgen -80 0 2840 600
show
fullfit
#
# initialize ictrl to current module datapath_final_code work:datapath_final_code:NOFILE
ictrl init topinfo |
