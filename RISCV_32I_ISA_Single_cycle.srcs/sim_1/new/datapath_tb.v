`timescale 1ns / 1ps;

module datapath_tb;

    reg clk;
    reg reset;

    datapath_final_code DUT (
        .clk(clk),
        .reset(reset)
    );

    // Clock period = 10 ns
    initial clk = 1'b0;
    always #5 clk = ~clk;

    initial begin
        reset = 1'b1;

        // Reset the PC to 0
        @(posedge clk);
        #1;
        $display("After reset: PC=%d", DUT.pc);

        // Release reset before the next rising edge
        @(negedge clk);
        reset = 1'b0;

        // Execute instruction at PC 0: addi x1, x0, 4
        @(posedge clk);
        #1;
        $display("After first instruction:  x1=%d", DUT.rf.register[1]);

        // Execute instruction at PC 4: addi x2, x0, 3
        @(posedge clk);
        #1;
        $display("After second instruction: x2=%d", DUT.rf.register[2]);

        // Execute instruction at PC 8: add x3, x1, x2
        @(posedge clk);
        #1;
        $display("After third instruction:  x3=%d", DUT.rf.register[3]);

        if (DUT.rf.register[3] !== 32'd7)
            $display("FAIL: Expected x3 = 7");
        else
            $display("PASS: 4 + 3 = 7");

        $finish;
    end

endmodule