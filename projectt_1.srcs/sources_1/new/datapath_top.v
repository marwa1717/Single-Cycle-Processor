`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/22/2026 06:18:53 PM
// Design Name: 
// Module Name: datapath_top
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module datapath_top(
    input clk,
    input reset,
    input branch,
    input [31:0] imm_ext,
    input [31:0] rs1,
    input [31:0] rs2
);
// Wires
wire [31:0] pc_current;
wire [31:0] pc4;
wire [31:0] pc_target_value;
wire pcsrc;
wire [31:0] next_pc;
// ================= PC =================

pc pc1(
    .clk(clk),
    .reset(reset),
    .next_pc(next_pc),
    .pc(pc_current)
);

// ============== PC + 4 ==============
pc_add4 add4(
    .pc(pc_current),
    .pc4(pc4)
);

// ============== PC TARGET ==============
pc_target target(
    .pc4(pc4),
    .imm_ext(imm_ext),
    .pc_target(pc_target_value)
);

// ============== BRANCH LOGIC ==============

branch_logic branch1(
    .rs1(rs1),
    .rs2(rs2),
    .branch(branch),
    .pcsrc(pcsrc)
);

// ============== MUX ==============

mux_pcsrc mux1(
    .pc4(pc4),
    .pc_target(pc_target_value),
    .pcsrc(pcsrc),
    .next_pc(next_pc)
);
endmodule