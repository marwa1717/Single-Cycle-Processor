`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/22/2026 06:13:12 PM
// Design Name: 
// Module Name: branch_logic_tb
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

module branch_logic_tb();

reg [31:0] rs1;
reg [31:0] rs2;
reg branch;
wire pcsrc;

branch_logic llogic(
    .rs1(rs1),
    .rs2(rs2),
    .branch(branch),
    .pcsrc(pcsrc)
);


initial
begin

    // Test 1
    rs1 = 10;
    rs2 = 10;
    branch = 1;

    #10;

    // Test 2
    rs1 = 10;
    rs2 = 5;
    branch = 1;

    #10;

    // Test 3
    rs1 = 20;
    rs2 = 20;
    branch = 0;

    #10;

    // Test 4
    rs1 = 7;
    rs2 = 7;
    branch = 1;

    #10;

    $finish;

end
endmodule