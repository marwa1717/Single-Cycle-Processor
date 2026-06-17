`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/22/2026 06:21:26 PM
// Design Name: 
// Module Name: datapath_top_tb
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


module datapath_top_tb();
// Inputs
reg clk;
reg reset;
reg branch;
reg [31:0] imm_ext;
reg [31:0] rs1;
reg [31:0] rs2;


datapath_top ddatapath(
    .clk(clk),
    .reset(reset),
    .branch(branch),
    .imm_ext(imm_ext),
    .rs1(rs1),
    .rs2(rs2)
);


// Clock generation
always #5 clk = ~clk;
initial
begin
    // Initial values
    clk = 0;
    reset = 1;
    branch = 0;
    imm_ext = 0;
    rs1 = 0;
    rs2 = 0;
    #10;

    // Remove reset
    reset = 0;


    // ================= TEST 1 =================
    // Normal PC + 4
    branch = 0;
    imm_ext = 4;
    rs1 = 10;
    rs2 = 5;
    #20;

    // ================= TEST 2 =================
    // Branch Taken
    branch = 1;
    rs1 = 20;
    rs2 = 20;
    imm_ext = 8;
    #20;
    
    // ================= TEST 3 =================
    // Branch NOT Taken
    branch = 1;
    rs1 = 30;
    rs2 = 10;
    imm_ext = 6;
    #20;

    // ================= TEST 4 =================
    // Another Branch Taken
    branch = 1;
    rs1 = 7;
    rs2 = 7;
    imm_ext = 2;
    #20;

    $finish;

end
endmodule
