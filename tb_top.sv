`timescale 1ns/1ps
`include "top.sv"

module tb_top;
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
        #1 reset_n = 1'b0;
        repeat (2) @(posedge clk);
        @(negedge clk);
        reset_n = 1'b1;
        #100000;
        $finish;
    end
endmodule
