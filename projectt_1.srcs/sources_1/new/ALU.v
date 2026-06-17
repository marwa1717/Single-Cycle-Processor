`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/22/2026 07:13:29 PM
// Design Name: 
// Module Name: ALU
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


module ALU (
    //input 1
    input  [63:0] SrcA,
    //input 2        
    input  [63:0] SrcB, 
    ////operationnn       
    input  [3:0]  ALUControl, 
    //output 
    output reg [63:0] ALUResult, 
    //1 means 0 , 0 means anything other than 0
    output        zero          
);

    //0 wire is watching the ALUResult
    assign zero = (ALUResult == 64'b0);

  //run when inputs change
  always @(*) begin
        case (ALUControl)
        
            //+ , - , and, OR , xor
            4'b0000: ALUResult = SrcA + SrcB;                          
            4'b0001: ALUResult = SrcA - SrcB;                          
            4'b0010: ALUResult = SrcA & SrcB;                         
            4'b0011: ALUResult = SrcA | SrcB;                          
            4'b0100: ALUResult = SrcA ^ SrcB; 
                                    
            //Logic shift
            4'b0101: ALUResult = SrcA << SrcB[5:0]; // *2                  
            4'b0110: ALUResult = SrcA >> SrcB[5:0]; // /2 , [5:0] lower 6 bits
            
            //Arithmetic shift
            4'b0111: ALUResult = $signed(SrcA) >>> SrcB[5:0];  
            
            //Signed      
            4'b1000: ALUResult = ($signed(SrcA) < $signed(SrcB))     
                                 ? 64'd1 : 64'd0;
            //Unsigned
            4'b1001: ALUResult = (SrcA < SrcB)                      
                                 ? 64'd1 : 64'd0;
                                 
            //forwards source B directly to the output (load upper immediate case)
            4'b1010: ALUResult = SrcB;  
            
            //output 0 in any other case   
            default: ALUResult = 64'b0;
        endcase
    end

endmodule