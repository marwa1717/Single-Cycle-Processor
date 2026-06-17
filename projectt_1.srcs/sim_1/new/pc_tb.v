`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/22/2026 04:39:34 PM
// Design Name: 
// Module Name: pc_tb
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


module pc_tb();
reg clk;
reg reset;
reg [31:0] next_pc;

wire [31:0] pc;


pc pc1 (
    .clk(clk),
    .reset(reset),
    .next_pc(next_pc),
    .pc(pc)
);


// Clock generation
always #5 clk = ~clk;


initial
begin

    // Initial values
    clk = 0;
    reset = 1;
    next_pc = 0;

    // Wait 10 ns
    #10;

    // Remove reset
    reset = 0;

    // First PC value
    next_pc = 32'd4;

    #10;

    // Second PC value
    next_pc = 32'd8;

    #10;

    // Third PC value
    next_pc = 32'd12;

    #10;


$finish;

end
endmodule

