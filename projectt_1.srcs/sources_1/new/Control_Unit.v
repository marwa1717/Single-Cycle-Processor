`timescale 1ns / 1ps


module Control_Unit(
     input wire [6:0] op,
     input wire [2:0] funct3,
     input wire [6:0] funct7,
     
     output reg MemWrite,RegWrite,MemRead,ALUSrc,MemToReg,Jump,
     output reg [1:0]Branch,
     output reg [3:0] ALUControl

    );
     //op parameter to know which type of instruction should the control unit 
    parameter OP_R_TYPE = 7'b0110011;
    parameter OP_I_ALU  = 7'b0010011;
    parameter OP_LOAD   = 7'b0000011;
    parameter OP_STORE  = 7'b0100011;
    parameter OP_BRANCH = 7'b1100011;
    parameter OP_LUI    = 7'b0110111;
    parameter OP_AUIPC  = 7'b0010111;
    parameter OP_JAL    = 7'b1101111;
    parameter OP_JALR   = 7'b1100111;
    parameter F7_ALT = 7'b0100000;
    
    always @(*) begin
    //states
      RegWrite =1'b0;
      MemWrite =1'b0;
      MemRead =1'b0;
      ALUSrc=1'b0;
      MemToReg= 1'b0;
      Branch =2'b00;
      Jump= 1'b0;
      ALUControl=4'b1111;
      
      case (op)
      
         // R type
         OP_R_TYPE:begin
         RegWrite=1'b1;
         ALUSrc=1'b0;
         
         case (funct3)
            3'b000:ALUControl=(funct7==F7_ALT)? 4'b0001:4'b0000; //sub or add
            3'b001:ALUControl=4'b0101;//sll
            3'b010:ALUControl=4'b1000;//slt
            3'b011:ALUControl=4'b1001;//sltu
            3'b100:ALUControl=4'b0100;//xor
            3'b101:ALUControl=(funct7==F7_ALT)? 4'b0111:4'b0110;//sra,srl
            3'b110:ALUControl=4'b0011;//or
            3'b111:ALUControl=4'b0010;//and
            default:ALUControl=4'b1111;
            
            endcase
         end
/*****************************************************/         
         
         //I type
         
         OP_I_ALU: begin
           RegWrite=1'b1;
           ALUSrc=1'b1;
           
           case (funct3)
             3'b000: ALUControl=4'b0000; //addi
             3'b001: ALUControl=4'b0101;//slli
             3'b010: ALUControl=4'b1000;//slti
             3'b011:ALUControl=4'b1001;//sltiu
             3'b100:ALUControl=4'b0100;//xor
             3'b101:ALUControl=(funct7==F7_ALT)? 4'b0111:4'b0110; //srai,srli
             3'b110:ALUControl=4'b0011;//ori
             3'b111:ALUControl=4'b0010;//andi
             default:ALUControl=4'b1111;
             
             endcase
         end
         
/**************************************************/         
          //load 
          
          OP_LOAD:begin 
             RegWrite=1'b1;
             MemRead=1'b1;
             ALUSrc=1'b1;
             MemToReg=1'b1;
             ALUControl=4'b0000;//add(base+offset)
          end
          
/****************************************************/ 

           //store
           
           OP_STORE:begin
              MemWrite=1'b1;
              ALUSrc=1'b1;
              ALUControl=4'b0000;//add(base+offset)
           end
/******************************************************/

           //branch
           
           OP_BRANCH:begin 
              Branch=2'b01;
              ALUSrc=1'b0;
              
              case(funct3)
                  3'b000:ALUControl=4'b0001;//beq>>sub,check zero
                  3'b001:ALUControl=4'b0001;//bne>>sub,check not zero
                  3'b100:ALUControl=4'b1000;//blt
                  3'b101:ALUControl=4'b1000;//bge
                  3'b110:ALUControl=4'b1001;//bltu
                  3'b111:ALUControl=4'b1001;//bgeu
                  default:ALUControl=4'b1111;
               endcase
            end
/*************************************************************************/ 
               //load upper immediate
               
               OP_LUI:begin
                  RegWrite=1'b1;
                  ALUSrc=1'b1;
                  ALUControl=4'b1010;
               end
 /******************************************************************/    
           //AUIPC-PC+upper immediate
             OP_AUIPC:begin
                RegWrite=1'b1;
                ALUSrc=1'b1;
                ALUControl=4'b0000;
             end   
 /***************************************************/
            //jal*
            
         OP_JAL:begin
            RegWrite=1'b1;
            Jump=1'b1;
            Branch=2'b10;
            ALUControl=4'b0000;//add(pc+offset)
         end
      
/***********************************************************/
            
            //jalr
            
            OP_JALR:begin               
               RegWrite=1'b1;
               Jump=1'b1;
               ALUSrc=1'b1;
               Branch=2'b10;
               ALUControl=4'b0000;//add(rs1+imm)
            end
/*********************************************************/
             
              default:begin 
              end
              
          endcase
          
       end       
              
  
endmodule