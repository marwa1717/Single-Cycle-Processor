`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/22/2026 05:54:46 PM
// Design Name: 
// Module Name: mux_pcsrc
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


module mux_pcsrc(

    input [31:0] pc4,
    input [31:0] pc_target,

    input pcsrc,

    output [31:0] next_pc

);

assign next_pc =
        (pcsrc) ? pc_target : pc4;

endmodule
