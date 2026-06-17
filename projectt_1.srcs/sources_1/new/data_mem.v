`timescale 1ns / 1ps

//  PERSON B - Data Memory
// ============================================================
//
//  Responsibilities:
//    - 64-bit data memory (supports ld / sd)
//    - Word-addressed via addr[10:3] (8-byte / doubleword aligned)
//    - Synchronous WRITE  on posedge clk when MemWrite = 1
//    - Asynchronous READ  when MemRead = 1
//    - Memory size: 256 doublewords × 64 bits = 2 KB
// ============================================================
module data_mem (

    //clock signal to synchronize write op.
    input  wire        clk,
    
    //control signal , 1 means write to memory (sd)
    input  wire        MemWrite,   
    //control signal , 1 means read from memory (ld)
    input  wire        MemRead,   
      
    //The byte address coming from the ALU result
    input  wire [63:0] addr,      
    //The data to be stored into memory during an sd instruction
    input  wire [63:0] WriteData,  
    //The data loaded from memory during an ld instruction.
    output wire [63:0] ReadData   
     
);


    // declares the actual mempry array
    // 256 doublewords (64-bit each)
    reg [63:0] mem [0:255];
 
 
    //loop through all 256 locations and fill them with 0 
    //to avoid undefined x values during simulation
    integer j;
    initial begin
        for (j = 0; j < 256; j = j + 1)
            mem[j] = 64'b0;
    end
 
 
 
    // Synchronous write (sd)
    //only triggers on the rising edge of the clock
    always @(posedge clk) begin
        //only writes if the control signal says
        if (MemWrite)
            //extracts bits 10 down to 3 from the address
            mem[addr[10:3]] <= WriteData;
    end
 
    // Asynchronous read (ld)
    //if MemRead =1 output the value on addr[10:3] , else 0 which is th default
    assign ReadData = MemRead ? mem[addr[10:3]] : 64'b0;
 
endmodule