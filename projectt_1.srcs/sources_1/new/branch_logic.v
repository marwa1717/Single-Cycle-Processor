`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/22/2026 06:11:31 PM
// Design Name: 
// Module Name: branch_logic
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




 
module branch_logic(
    input  wire [1:0]  Branch,      
    input  wire        Jump,       
    input  wire [2:0]  funct3,      
    input  wire        zero,        
    input  wire [63:0] ALUResult,   
    output reg         pcsrc        
);
 
    always @(*) begin
        pcsrc = 1'b0; 
 
        if (Branch == 2'b10) begin
            
            pcsrc = 1'b1;
 
        end else if (Branch == 2'b01) begin
          
            case (funct3)
                3'b000: pcsrc =  zero;           // BEQ  
                3'b001: pcsrc = ~zero;           // BNE  
                3'b100: pcsrc =  ALUResult[0];   // BLT  
                3'b101: pcsrc = ~ALUResult[0];   // BGE  
                3'b110: pcsrc =  ALUResult[0];   // BLTU 
                3'b111: pcsrc = ~ALUResult[0];   // BGEU  
                default: pcsrc = 1'b0;
            endcase
        end
        
    end
 
endmodule
