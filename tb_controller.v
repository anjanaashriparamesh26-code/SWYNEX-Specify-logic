`timescale 1ns/1ns
module tb_controller;
    reg clk = 0, reset = 0, enable = 0, input_a = 0, input_b = 0;
    wire y;
    integer i, errors = 0;

    controller dut (.clk(clk), .reset(reset), .enable(enable),
                    .input_a(input_a), .input_b(input_b), .y(y));

    always #5 clk = ~clk;                     // 10 ns period

    // Drive on the falling edge, check just after the next rising edge
    task check(input [3:0] in, input expected, input [8*24:1] name);
        begin
            @(negedge clk);
            {reset, enable, input_a, input_b} = in;
            @(posedge clk); #1;
            if (y !== expected) errors = errors + 1;
            $display("%0s in=%b expected=%b observed=%b %0s",
                     name, in, expected, y, (y === expected) ? "PASS" : "FAIL");
        end
    endtask

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_controller);
        // T01-T16: same order as practice-data.csv
        for (i = 0; i < 16; i = i + 1) begin
            $write("T%0d ", i + 1);
            check(i[3:0], (i == 7), "truth-table");
        end
        // Synthetic cases (not part of the supplied data)
        check(4'b0111, 1'b1, "S01 normal");
        check(4'b1111, 1'b0, "S02 reset-priority");
        check(4'b01x1, 1'bx, "S03 missing-input_a");
        $display("errors=%0d", errors);
        $finish;
    end
endmodule
