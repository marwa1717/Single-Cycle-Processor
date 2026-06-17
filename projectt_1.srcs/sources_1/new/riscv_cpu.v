
module riscv_cpu (
    input wire clk,
    input wire reset
);
 
    // ================================================================
    //  INSTRUCTION FETCH WIRES
    // ================================================================
    wire [31:0] pc_current;       // Current PC value
    wire [31:0] pc_plus4;         // PC + 4
    wire [31:0] pc_branch_target; // PC + ImmExt  (branch / JAL target)
    wire [31:0] next_pc;          // Next PC (feeds back to PC register)
 
    // ================================================================
    //  INSTRUCTION DECODE WIRES
    // ================================================================
    wire [31:0] instr;            // 32-bit fetched instruction
 
    // Decode instruction fields
    wire [6:0]  op     = instr[6:0];
    wire [4:0]  rd     = instr[11:7];
    wire [2:0]  funct3 = instr[14:12];
    wire [4:0]  rs1    = instr[19:15];
    wire [4:0]  rs2    = instr[24:20];
    wire [6:0]  funct7 = instr[31:25];
 
    // ================================================================
    //  CONTROL SIGNALS
    // ================================================================
    wire        RegWrite, MemWrite, MemRead;
    wire        ALUSrc, MemToReg, Jump;
    wire [1:0]  Branch;
    wire [3:0]  ALUControl;
 
    // ================================================================
    //  REGISTER FILE WIRES
    // ================================================================
    wire [63:0] ReadData1;        // rs1 value
    wire [63:0] ReadData2;        // rs2 value
    wire [63:0] WriteBackData;    // data written to rd
 
    // ================================================================
    //  IMMEDIATE & ALU WIRES
    // ================================================================
    wire [63:0] ImmExt;           // Sign-extended immediate (64-bit)
    wire [63:0] ALU_B;            // Second ALU operand (after mux)
    wire [63:0] ALUResult;        // ALU output
    wire        zero_flag;        // ALU zero flag
 
    // ================================================================
    //  MEMORY WIRES
    // ================================================================
    wire [63:0] MemReadData;      // Data read from data memory
 
    // ================================================================
    //  BRANCH / PC WIRES
    // ================================================================
    wire        pcsrc;            // 0 = PC+4,  1 = branch/jump target
    wire        IsJALR = (op == 7'b1100111);
 
    // JALR jumps to ALUResult (rs1+imm); others jump to PC+ImmExt
    // Force LSB = 0 for JALR per RISC-V spec
    wire [31:0] jump_target = IsJALR
                              ? {ALUResult[31:1], 1'b0}
                              : pc_branch_target;
 
    // ================================================================
    //  SUBMODULE INSTANTIATION
    // ================================================================
 
    // --- PC Register ---
    pc u_pc (
        .clk     (clk),
        .reset   (reset),
        .next_pc (next_pc),
        .pc      (pc_current)
    );
 
    // --- PC + 4 Adder ---
    pc_add4 u_pc4 (
        .pc  (pc_current),
        .pc4 (pc_plus4)
    );
 
    // --- Branch Target Adder: PC + ImmExt ---
    //     ImmExt from ImmGen already has trailing 0 (LSB=0) for B/J types
    pc_target u_branch_adder (
        .pc        (pc_current),
        .imm_ext   (ImmExt[31:0]),
        .pc_target (pc_branch_target)
    );
 
    // --- Branch Decision Logic ---
    branch_logic u_branch (
        .Branch    (Branch),
        .Jump      (Jump),
        .funct3    (funct3),
        .zero      (zero_flag),
        .ALUResult (ALUResult),
        .pcsrc     (pcsrc)
    );
 
    // --- Next-PC MUX ---
    mux_pcsrc u_pcmux (
        .pc4       (pc_plus4),
        .pc_target (jump_target),
        .pcsrc     (pcsrc),
        .next_pc   (next_pc)
    );
 
    // --- Instruction Memory ---
    instr_mem u_imem (
        .addr  (pc_current),
        .instr (instr)
    );
 
    // --- Control Unit ---
    Control_Unit u_ctrl (
        .op         (op),
        .funct3     (funct3),
        .funct7     (funct7),
        .RegWrite   (RegWrite),
        .MemWrite   (MemWrite),
        .MemRead    (MemRead),
        .ALUSrc     (ALUSrc),
        .MemToReg   (MemToReg),
        .Jump       (Jump),
        .Branch     (Branch),
        .ALUControl (ALUControl)
    );
 
    // --- Register File ---
    RegisterFile u_rf (
        .clk       (clk),
        .RegWrite  (RegWrite),
        .ReadReg1  (rs1),
        .ReadReg2  (rs2),
        .WriteReg  (rd),
        .WriteData (WriteBackData),
        .ReadData1 (ReadData1),
        .ReadData2 (ReadData2)
    );
 
    // --- Immediate Generator ---
    ImmGen u_immgen (
        .instruction (instr),
        .imm_ext     (ImmExt)
    );
 
    // --- ALU Source MUX ---
    //     ALUSrc=0 → use rs2 register value
    //     ALUSrc=1 → use sign-extended immediate
    assign ALU_B = ALUSrc ? ImmExt : ReadData2;
 
  
 
    // --- ALU ---
    ALU u_alu (
        .SrcA       (ReadData1),
        .SrcB       (ALU_B),
        .ALUControl (ALUControl),
        .ALUResult  (ALUResult),
        .zero       (zero_flag)
    );
 
    // --- Data Memory ---
    data_mem u_dmem (
        .clk       (clk),
        .MemWrite  (MemWrite),
        .MemRead   (MemRead),
        .addr      (ALUResult),
        .WriteData (ReadData2),
        .ReadData  (MemReadData)
    );
 
    // --- Write-Back MUX ---
    //     Priority:
    //       Jump=1    → write PC+4  (link register for JAL/JALR)
    //       MemToReg=1 → write memory read data (ld)
    //       default   → write ALU result
    assign WriteBackData = Jump      ? {32'b0, pc_plus4} :
                           MemToReg  ? MemReadData        :
                           ALUResult;
 
endmodule
