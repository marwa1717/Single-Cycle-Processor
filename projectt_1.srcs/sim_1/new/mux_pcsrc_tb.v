`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/22/2026 05:56:02 PM
// Design Name: 
// Module Name: mux_pcsrc_tb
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

module mux_pcsrc_tb();

reg [31:0] pc4;
reg [31:0] pc_target;
reg pcsrc;
wire [31:0] next_pc;

mux_pcsrc pcc(

    .pc4(pc4),
    .pc_target(pc_target),
    .pcsrc(pcsrc),
    .next_pc(next_pc)

);


initial
begin

    // Test 1
    pc4 = 4;
    pc_target = 100;
    pcsrc = 0;

    #10;

    // Test 2
    pcsrc = 1;

    #10;

    // Test 3
    pc4 = 8;
    pc_target = 200;
    pcsrc = 0;

    #10;

    // Test 4
    pcsrc = 1;

    #10;

    $finish;

end
endmodule