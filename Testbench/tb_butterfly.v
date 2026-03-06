`timescale 1ns / 1ps

module tb_butterfly;

    parameter DATA_WIDTH = 16;

    reg clk;
    reg rst;

    reg  signed [DATA_WIDTH-1:0] a_real;
    reg  signed [DATA_WIDTH-1:0] a_imag;
    reg  signed [DATA_WIDTH-1:0] b_real;
    reg  signed [DATA_WIDTH-1:0] b_imag;

    reg  signed [DATA_WIDTH-1:0] w_real;
    reg  signed [DATA_WIDTH-1:0] w_imag;

    wire signed [DATA_WIDTH-1:0] x0_real;
    wire signed [DATA_WIDTH-1:0] x0_imag;
    wire signed [DATA_WIDTH-1:0] x1_real;
    wire signed [DATA_WIDTH-1:0] x1_imag;

    // Instantiate DUT
    butterfly #(DATA_WIDTH) uut (
        .clk(clk),
        .rst(rst),
        .a_real(a_real),
        .a_imag(a_imag),
        .b_real(b_real),
        .b_imag(b_imag),
        .w_real(w_real),
        .w_imag(w_imag),
        .x0_real(x0_real),
        .x0_imag(x0_imag),
        .x1_real(x1_real),
        .x1_imag(x1_imag)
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
        w_real = 0;
        w_imag = 0;

        #20;
        rst = 0;

        // Test case:
        // A = (0.5 + j0)
        // B = (0.5 + j0)
        // W = (1 + j0)
        //
        // Expected:
        // BW = 0.5
        // X0 = 0.5 + 0.5 = 1.0
        // X1 = 0.5 - 0.5 = 0

        a_real = 16'sd16384;  // 0.5
        a_imag = 0;

        b_real = 16'sd16384;  // 0.5
        b_imag = 0;

        w_real = 16'sd32767;  // 1
        w_imag = 0;

        #100;

        $stop;
    end

endmodule