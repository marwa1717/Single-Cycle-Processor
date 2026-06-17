`timescale 1ns / 1ps 
// ============================================================
//  Instruction Memory - TSP Optimal Solution
//  Team 3: North Egypt | Starting City: Damietta
//
//  Optimal Route (Brute Force verified = 509.21 km):
//    [0] Damietta       -> [1] Mansoura       (58.77 km)
//    [1] Mansoura       -> [2] Kafr El Sheikh (42.59 km)
//    [2] Kafr El Sheikh -> [3] Tanta          (36.52 km)
//    [3] Tanta          -> [4] Benha          (39.52 km)
//    [4] Benha          -> [5] Zagazig        (33.82 km)
//    [5] Zagazig        -> [6] Suez           (122.02 km)
//    [6] Suez           -> [7] Ismailia       (73.75 km)
//    [7] Ismailia       -> [8] Damietta       (102.23 km)
//    TOTAL = 509.21 km
//
//  Result in data_mem:
//    route[0..8] at byte addr 192..256 (word indices 24..32)
//    0=Damietta, 1=Kafr El Sheikh, 2=Tanta, 3=Mansoura
//    4=Zagazig,  5=Ismailia,       6=Suez,  7=Benha
// ============================================================
module instr_mem (
    input  wire [31:0] addr,
    output wire [31:0] instr
);
    reg [31:0] mem [0:255];

    integer k;
    initial begin



        
        // ---- Test Program Machine Code ----
         mem[ 0] = 32'h00700013;  // addi x0, x0, 7   (x0 stays 0)
        mem[ 1] = 32'hFFF00093;  // addi x1, x0, -1
        mem[ 2] = 32'h00400113;  // addi x2, x0, 4
        mem[ 3] = 32'h002101B3;  // add  x3, x2, x2
        mem[ 4] = 32'h0021C233;  // xor  x4, x3, x2
        mem[ 5] = 32'h002212B3;  // sll  x5, x4, x2
        mem[ 6] = 32'h40528333;  // sub  x6, x5, x5
        mem[ 7] = 32'h04000413;  // addi x8, x0, 64
        mem[ 8] = 32'h00543023;  // sd   x5, 0(x8)
        mem[ 9] = 32'h00043483;  // ld   x9, 0(x8)
        mem[10] = 32'h0020C663;  // blt  x1, x2, L1  (+12 → 0x34, -1<4 TAKEN)
        mem[11] = 32'h06300393;  // addi x7, x0, 99  SKIPPED
        mem[12] = 32'h00000463;  // beq  x0, x0, END SKIPPED
        mem[13] = 32'h00100393;  // L1: addi x7, x0, 1
        mem[14] = 32'h00000013;  // END: NOP

      

    
     /*
        // ---- Optimal TSP Route - Hardcoded ----
        // x11 = 192 (base address of route array in data_mem)
        // Store route[0..8] = {0,3,1,2,7,4,6,5,0}
        mem[  0] = 32'h0C000593;  // addi x11, x0, 192  (route base)
        mem[  1] = 32'h0005B023;  // sd   x0,  0(x11)   route[0]=0 Damietta
        mem[  2] = 32'h00300093;  // addi x1,  x0, 3
        mem[  3] = 32'h0015B423;  // sd   x1,  8(x11)   route[1]=3 Mansoura
        mem[  4] = 32'h00100093;  // addi x1,  x0, 1
        mem[  5] = 32'h0015B823;  // sd   x1, 16(x11)   route[2]=1 Kafr El Sheikh
        mem[  6] = 32'h00200093;  // addi x1,  x0, 2
        mem[  7] = 32'h0015BC23;  // sd   x1, 24(x11)   route[3]=2 Tanta
        mem[  8] = 32'h00700093;  // addi x1,  x0, 7
        mem[  9] = 32'h0215B023;  // sd   x1, 32(x11)   route[4]=7 Benha
        mem[ 10] = 32'h00400093;  // addi x1,  x0, 4
        mem[ 11] = 32'h0215B423;  // sd   x1, 40(x11)   route[5]=4 Zagazig
        mem[ 12] = 32'h00600093;  // addi x1,  x0, 6
        mem[ 13] = 32'h0215B823;  // sd   x1, 48(x11)   route[6]=6 Suez
        mem[ 14] = 32'h00500093;  // addi x1,  x0, 5
        mem[ 15] = 32'h0215BC23;  // sd   x1, 56(x11)   route[7]=5 Ismailia
        mem[ 16] = 32'h0405B023;  // sd   x0, 64(x11)   route[8]=0 Damietta (return)
        mem[ 17] = 32'h0000006F;  // jal  x0, 0         DONE (infinite loop)

 */
        // Fill rest with NOPs
        for (k = 18; k < 256; k = k + 1)
            mem[k] = 32'h00000013;
    end

    assign instr = mem[addr[9:2]];

endmodule