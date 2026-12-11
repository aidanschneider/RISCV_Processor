`timescale 1ns/1ps

`include "top.sv"

module testbench;
    logic clk = 1'b0;
    logic reset_n = 1'b1;
    logic LED, RGB_R, RGB_G, RGB_B;

    top dut (
        .clk(clk),
        .reset_n(reset_n),
        .LED(LED),
        .RGB_R(RGB_R),
        .RGB_G(RGB_G),
        .RGB_B(RGB_B)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("riscvtest.vcd");
        $dumpvars(0, testbench);

        #1 reset_n = 1'b0;
        repeat (2) @(posedge clk);
        @(negedge clk);
        reset_n = 1'b1;

        repeat (10000) @(posedge clk);
        $fatal(1, "Simulation timed out");
    end

    always @(posedge clk) begin
        if (reset_n && dut.memwrite === 1'b1) begin
            if (dut.adr === 32'd104)
                $fatal(1, "Program reported failure at PC=%h instruction=%h",
                       dut.pc, dut.instruction);

            if (dut.adr === 32'd100) begin
                if (dut.B !== 32'd25)
                    $fatal(1, "Expected 25 at address 100, got %h", dut.B);

                $display("RISC-V test passed");
                #1 $finish;
            end
        end
    end
endmodule
