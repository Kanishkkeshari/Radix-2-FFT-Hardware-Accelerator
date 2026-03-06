`timescale 1ns / 1ps

module tb_complex_mult;

    parameter DATA_WIDTH = 16;

    reg clk;
    reg rst;

    reg  signed [DATA_WIDTH-1:0] a_real;
    reg  signed [DATA_WIDTH-1:0] a_imag;
    reg  signed [DATA_WIDTH-1:0] b_real;
    reg  signed [DATA_WIDTH-1:0] b_imag;

    wire signed [DATA_WIDTH-1:0] out_real;
    wire signed [DATA_WIDTH-1:0] out_imag;

    // Instantiate DUT
    complex_mult #(DATA_WIDTH) uut (
        .clk(clk),
        .rst(rst),
        .a_real(a_real),
        .a_imag(a_imag),
        .b_real(b_real),
        .b_imag(b_imag),
        .out_real(out_real),
        .out_imag(out_imag)
    );

    // Clock generation (100 MHz)
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;

        a_real = 0;
        a_imag = 0;
        b_real = 0;
        b_imag = 0;

        #20;
        rst = 0;

        // Test Case 1:
        // (0.5 + j0.25) × (0.5 - j0.25)
        // Expected ≈ (0.3125 + j0)

        a_real = 16'sd16384;  // 0.5 in Q1.15
        a_imag = 16'sd8192;   // 0.25
        b_real = 16'sd16384;  // 0.5
        b_imag = -16'sd8192;  // -0.25

        #50;

        // Test Case 2:
        // (1 + j0) × (0 + j1) = (0 + j1)

        a_real = 16'sd32767;  // approx 1
        a_imag = 0;
        b_real = 0;
        b_imag = 16'sd32767;

        #50;

        $stop;
    end

endmodule