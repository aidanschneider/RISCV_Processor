`timescale 10ns/10ns
`include "top.sv"

module led_tb;

    logic clk = 0;
    logic SW = 1;
    logic LED, RGB_R, RGB_G, RGB_B;


    top u0 (
        .clk            (clk), 
        .LED            (LED), 
        .RGB_R          (RGB_R), 
        .RGB_G          (RGB_G), 
        .RGB_B          (RGB_B)
    );
    logic [7:0] duty_r, duty_g, duty_b;
    logic [31:0] millis;
    assign duty_r = u0.u1.leds[23:16];
    assign duty_g = u0.u1.leds[15:8];
    assign duty_b = u0.u1.leds[7:0];
    assign millis = u0.u1.millis;

    initial begin
        $dumpfile("led_wheel.vcd");
        $dumpvars(0, duty_r, duty_g, duty_b, millis);
        #250000000 
        $finish;
    end

    always begin
        #4
        clk = ~clk;
    end

endmodule
