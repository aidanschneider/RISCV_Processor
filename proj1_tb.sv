`timescale 10ns/10ns
`include "top.sv"

module proj1_tb;

    logic clk = 0;
    logic SW = 1;
    logic reset_n;
    logic LED, RGB_R, RGB_G, RGB_B;


    top u0 (
        .clk            (clk), 
        .reset_n        (reset_n),
        .LED            (LED), 
        .RGB_R          (RGB_R), 
        .RGB_G          (RGB_G), 
        .RGB_B          (RGB_B)
    );

    initial begin
        $dumpfile("proj1.vcd");
        $dumpvars(0, proj1_tb);
        #1 reset_n = 0;
        repeat (2) @(posedge clk);
        @(negedge clk);
        reset_n = 1;
        #100000
        $finish;
    end

    always begin
        #4
        clk = ~clk;
    end

endmodule
