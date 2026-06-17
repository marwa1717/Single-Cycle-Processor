`timescale 1ns / 1ps

module ALU_tb();
    // 1. Declare local signals to connect to the ALU
    reg  [63:0] A;
    reg  [63:0] B;
    reg  [3:0]  ALUControl;
    wire [63:0] Result;
    wire        Zero;

    // 2. Instantiate the ALU (Unit Under Test)
    ALU uut (
        .SrcA(A),
        .SrcB(B),
        .ALUControl(ALUControl),
        .ALUResult(Result),
        .zero(Zero)
    );

    // 3. Test Procedure
    initial begin
        // Display header in the Tcl Console
        $display("Time\t A\t B\t Ctrl\t Result\t Zero");
        $monitor("%0t\t %h\t %h\t %b\t %h\t %b", $time, A, B, ALUControl, Result, Zero);

        // --- Test 1: AND ---
        A = 64'hFFFF0000FFFF0000; B = 64'hAAAAAAAABBBBBBBB; ALUControl = 4'b0000; #10;

        // --- Test 2: OR ---
        A = 64'hF0F0F0F0F0F0F0F0; B = 64'h0F0F0F0F0F0F0F0F; ALUControl = 4'b0001; #10;

        // --- Test 3: ADD ---
        A = 64'd100; B = 64'd50; ALUControl = 4'b0010; #10;

        // --- Test 4: SUB ---
        A = 64'd100; B = 64'd50; ALUControl = 4'b0110; #10;

        // --- Test 5: XOR ---
        A = 64'h1234567812345678; B = 64'h1234567812345678; ALUControl = 4'b0100; #10;

        // --- Test 6: SLL (Shift Left Logical) ---
        A = 64'h1; B = 64'd4; ALUControl = 4'b0101; #10; // Should result in 16 (0x10)

        // --- Test 7: SRL (Shift Right Logical) ---
        A = 64'h10; B = 64'd4; ALUControl = 4'b1101; #10; // Should result in 1

        // --- Test 8: SRA (Arithmetic Shift - preserve sign) ---
        A = 64'h8000000000000000; B = 64'd1; ALUControl = 4'b1111; #10; 

        // --- Test 9: SLT (Set Less Than - True) ---
        A = 64'd10; B = 64'd20; ALUControl = 4'b0111; #10; // Should result in 1

        // --- Test 10: SLT (Set Less Than - False) ---
        A = 64'd50; B = 64'd20; ALUControl = 4'b0111; #10; // Should result in 0

        // --- Test 11: Zero Flag Check ---
        A = 64'd0; B = 64'd0; ALUControl = 4'b0010; #10; // 0+0 should set Zero=1

        $finish;
    end
endmodule