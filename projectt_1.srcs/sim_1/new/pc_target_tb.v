`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/22/2026 05:45:37 PM
// Design Name: 
// Module Name: pc_target_tb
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


module pc_target_tb();

reg [31:0] pc4;
reg [31:0] imm_ext;

wire [31:0] pc_target;

pc_target pctar(

    .pc4(pc4),
    .imm_ext(imm_ext),
    .pc_target(pc_target)

);

initial
begin

    // Test 1
    pc4 = 100;
    imm_ext = 8;

    #10;

    // Test 2
    pc4 = 200;
    imm_ext = 4;

    #10;

    // Test 3
    pc4 = 50;
    imm_ext = 2;

    #10;

    $finish;

end
endmodule