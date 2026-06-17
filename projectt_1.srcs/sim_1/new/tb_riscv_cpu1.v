module tb_riscv_cpu1;
 
    // ---- Inputs ----
    reg clk;
    reg reset;
 
    // ---- Instantiate DUT ----
    riscv_cpu dut (
        .clk   (clk),
        .reset (reset)
    );
 
    // ---- Clock: 10 ns period ----
    always #5 clk = ~clk;
 
    // ---- Counters ----
    integer pass_count;
    integer fail_count;
    integer cycle;
 
    // ----------------------------------------------------------------
    //  check_reg: read register directly from DUT and compare
    // ----------------------------------------------------------------
    task check_reg;
        input [4:0]   rnum;
        input [63:0]  expected;
        input [127:0] name;
        reg   [63:0]  got;
        begin
            got = dut.u_rf.registers[rnum];
            if (got !== expected) begin
                $display("  FAIL [%s]  Got=0x%016h  Exp=0x%016h",
                          name, got, expected);
                fail_count = fail_count + 1;
            end else begin
                $display("  PASS [%s]  = 0x%h (%0d)",
                          name, got, got);
                pass_count = pass_count + 1;
            end
        end
    endtask
 
    // ----------------------------------------------------------------
    //  check_mem: read data memory directly from DUT and compare
    // ----------------------------------------------------------------
    task check_mem;
        input [7:0]   word_addr;
        input [63:0]  expected;
        input [127:0] name;
        reg   [63:0]  got;
        begin
            got = dut.u_dmem.mem[word_addr];
            if (got !== expected) begin
                $display("  FAIL [%s]  Got=0x%016h  Exp=0x%016h",
                          name, got, expected);
                fail_count = fail_count + 1;
            end else begin
                $display("  PASS [%s]  = 0x%h (%0d)",
                          name, got, got);
                pass_count = pass_count + 1;
            end
        end
    endtask
 
    // ================================================================
    //  MAIN TEST
    // ================================================================
    initial begin
        // Init
        clk        = 0;
        reset      = 1;
        pass_count = 0;
        fail_count = 0;
        cycle      = 0;
 
        $display("=================================================================");
        $display("  RISC-V Single-Cycle CPU - Full System Simulation");
        $display("  Nile University | CSC311 | SPR26");
        $display("=================================================================");
        $display("  Cycle |    PC    |   Instr   | RW | MemWR |   ALUResult");
        $display("-----------------------------------------------------------------");
 
        // Hold reset for 2 cycles
        repeat (2) @(posedge clk);
        @(negedge clk); reset = 0;
 
        // ---- Run 30 cycles - prints execution trace ----
        repeat (30) begin
            @(posedge clk);
            cycle = cycle + 1;
            #2; // let outputs settle
            $display("  %3d   |  %h  | %h  |  %b |   %b   |  %h",
                cycle,
                dut.pc_current,
                dut.instr,
                dut.RegWrite,
                dut.MemWrite,
                dut.ALUResult
            );
        end
 
      // ================================================================
//  REGISTER CHECKS
// ================================================================
$display("=================================================================");
$display("  Register File Verification");
$display("=================================================================");

check_reg(5'd0, 64'd0,                "x0 hardwired 0");
check_reg(5'd1, 64'hFFFFFFFFFFFFFFFF, "x1 addi -1 ");
check_reg(5'd2, 64'd4,                "x2 addi 4  ");
check_reg(5'd3, 64'd8,                "x3 add     ");
check_reg(5'd4, 64'd12,               "x4 xor     ");
check_reg(5'd5, 64'd192,              "x5 sll     ");
check_reg(5'd6, 64'd0,                "x6 sub     ");
check_reg(5'd7, 64'd1,                " final x7 branch");
check_reg(5'd8, 64'd64,               "x8 addi 64 ");
check_reg(5'd9, 64'd192,              "x9 ld      ");


// ================================================================
//  DATA MEMORY CHECKS
// ================================================================
$display("=================================================================");
$display("  Data Memory Verification");
$display("=================================================================");

// address = 64 → index = addr[10:3] = 8
check_mem(8'd8, 64'd192, "mem[64]");
 
        // ================================================================
        //  SUMMARY
        // ================================================================
        $display("=================================================================");
        $display("  RESULTS: %0d PASS  |  %0d FAIL  (Total %0d)",
                  pass_count, fail_count, pass_count + fail_count);
        $display("=================================================================");
        if (fail_count == 0)
            $display("  *** ALL TESTS PASSED - CPU WORKING CORRECTLY ***");
        else
            $display("  *** %0d TEST(S) FAILED - CHECK SIGNALS ABOVE ***",
                      fail_count);
 
        $finish;
    end
 
    // ---- Timeout watchdog ----
    initial begin
        #10000;
        $display("TIMEOUT - simulation did not finish in time");
        $finish;
    end
 
endmodule