`timescale 1ns / 1ps
// ============================================================
//  Testbench: TSP Optimal Solution - Team 3
//  North Egypt | Starting: Damietta
//  Optimal Route = 509.21 km (Brute Force verified)
//
//  Route: Damietta -> Mansoura -> Kafr El Sheikh -> Tanta
//      -> Benha -> Zagazig -> Suez -> Ismailia -> Damietta
// ============================================================
module tb_tsp_cpu;

    reg clk;
    reg reset;

    riscv_cpu dut (
        .clk   (clk),
        .reset (reset)
    );

    always #5 clk = ~clk;

    integer pass_count, fail_count;

    task check_route;
        input [4:0]   step;
        input [63:0]  expected_city;
        input [8*25:1] city_name;
        reg   [63:0]  got;
        begin
            // route[step] at data_mem word index = 24 + step
            got = dut.u_dmem.mem[24 + step];
            if (got !== expected_city) begin
                $display("  FAIL route[%0d] = %0d   Expected: %0d  (%s)",
                          step, got, expected_city, city_name);
                fail_count = fail_count + 1;
            end else begin
                $display("  PASS route[%0d] = %0d  (%s)", step, got, city_name);
                pass_count = pass_count + 1;
            end
        end
    endtask

    initial begin
        clk        = 0;
        reset      = 1;
        pass_count = 0;
        fail_count = 0;

        $display("=================================================================");
        $display("  RISC-V TSP - Team 3 | North Egypt | Damietta Start");
        $display("  Brute Force Optimal Solution = 509.21 km");
        $display("=================================================================");

        repeat (2) @(posedge clk);
        @(negedge clk); reset = 0;

        // 50 cycles is more than enough for 18 instructions
        repeat (50) @(posedge clk);

        $display("  Route Verification:");
        $display("  City map: 0=Damietta  1=Kafr El Sheikh  2=Tanta  3=Mansoura");
        $display("            4=Zagazig   5=Ismailia         6=Suez   7=Benha");
        $display("-----------------------------------------------------------------");

        check_route(5'd0, 64'd0, "Damietta        start   ");
        check_route(5'd1, 64'd3, "Mansoura        58.77km ");
        check_route(5'd2, 64'd1, "Kafr El Sheikh  42.59km ");
        check_route(5'd3, 64'd2, "Tanta           36.52km ");
        check_route(5'd4, 64'd7, "Benha           39.52km ");
        check_route(5'd5, 64'd4, "Zagazig         33.82km ");
        check_route(5'd6, 64'd6, "Suez           122.02km ");
        check_route(5'd7, 64'd5, "Ismailia        73.75km ");
        check_route(5'd8, 64'd0, "Damietta        return  ");

        $display("=================================================================");
        $display("  Full Route:");
        $display("  Damietta -> Mansoura -> Kafr El Sheikh -> Tanta ->");
        $display("  Benha -> Zagazig -> Suez -> Ismailia -> Damietta");
        $display("  Total Distance = 509.21 km");
        $display("=================================================================");
        $display("  RESULTS: %0d PASS  |  %0d FAIL",
                  pass_count, fail_count);
        if (fail_count == 0)
            $display("  *** OPTIMAL TSP SOLUTION VERIFIED - 509.21 km ***");
        else
            $display("  *** %0d FAIL(S) - CHECK SIGNALS ***", fail_count);
        $display("=================================================================");
        $finish;
    end

    initial begin
        #10000;
        $display("TIMEOUT");
        $finish;
    end

endmodule