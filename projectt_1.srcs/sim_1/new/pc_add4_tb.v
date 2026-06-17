`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/22/2026 05:34:39 PM
// Design Name: 
// Module Name: pc_add4_tb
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


module pc_add4_tb();
reg [31:0] pc;
wire [31:0] pc4;

pc_add4 pc2(
    .pc(pc),
    .pc4(pc4)
);


initial
begin

    // Test 1
    pc = 0;

    #10;

    // Test 2
    pc = 4;

    #10;

    // Test 3
    pc = 8;

    #10;

    // Test 4
    pc = 100;

    #20;

    $finish;

end
endmodule
