module ImmGen (
    input wire [31:0] instruction,    // 32-bit instruction from Instruction Memory
    output reg [63:0] imm_ext         // Sign-extended 64-bit immediate output
);

    // We look at the Opcode (the last 7 bits in the command from bit 0 to 6)
        wire [6:0] opcode = instruction[6:0];

    always @(*) begin
        case (opcode)
            // 1) I-Type (e.g., addi, andi, xori, ori, ld)
            7'b0010011, 7'b0000011: begin
                // We take the 12 bits (from 20 to 31) and repeat the last bit (the sign) to fill the 64 bits ((sign-extend to 64 bits))
                imm_ext = {{52{instruction[31]}}, instruction[31:20]};
            end

            // 2) S-Type (e.g., store doubleword 'sd')
            7'b0100011: begin
                // Concatenate the split immediate fields for S-type and sign-extend to 64 bits
                imm_ext = {{52{instruction[31]}}, instruction[31:25], instruction[11:7]};
            end

            // 3) B-Type (e.g., branch conditional 'beq', 'blt')
            7'b1100011: begin
                // Reconstruct B-type immediate, pad with a trailing 0, and sign-extend to 64 bits
                                imm_ext = {{51{instruction[31]}}, instruction[31], instruction[7], instruction[30:25], instruction[11:8], 1'b0};
            end

            default: begin
                imm_ext = 64'b0; // If the request does not need an immediate number, we return 0 ((Default case for instructions without immediates))
                        end
        endcase
    end

endmodule


module RegisterFile (
    input wire clk,                    // Clock signal
    input wire RegWrite,               // Write enable signal (1 = allow write, 0 = disable write)
    input wire [4:0] ReadReg1,         // Register number for Read Port 1 (5 bits for 32 registers)
    input wire [4:0] ReadReg2,         // Register number for Read Port 2
    input wire [4:0] WriteReg,         // Register number for the Write Port
    input wire [63:0] WriteData,       // 64-bit data to be written into WriteReg
    output wire [63:0] ReadData1,      // 64-bit data output from Read Port 1
    output wire [63:0] ReadData2       // 64-bit data output from Read Port 2
);

    // Array of 32 registers, each 64-bits wide (Register File storage)
    reg [63:0] registers [31:0];

    // Asynchronous Read Logic: Data is available immediately when the read register address changes.
    // Hardwired Register x0: If register 0 is selected, output 0. Otherwise, output the register content.
    assign ReadData1 = (ReadReg1 == 5'b0) ? 64'b0 : registers[ReadReg1];
    assign ReadData2 = (ReadReg2 == 5'b0) ? 64'b0 : registers[ReadReg2];

    // Initialization block to initialize all registers to 0 at power-on
    integer i;
    initial begin
        for (i = 0; i < 32; i = i + 1) begin
            registers[i] = 64'b0;
        end
    end

    // Synchronous Write Logic: Writes occur on the positive edge of the clock signal.
    // Condition: Write is enabled (RegWrite = 1) and target register is NOT x0 (x0 is read-only).
    always @(posedge clk) begin
        if (RegWrite && (WriteReg != 5'b0)) begin
            registers[WriteReg] <= WriteData;
        end
    end

endmodule