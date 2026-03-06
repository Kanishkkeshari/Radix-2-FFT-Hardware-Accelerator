`timescale 1ns / 1ps

module stage2_block #(
    parameter DATA_WIDTH = 16
)(
    input clk,
    input rst,

    input signed [DATA_WIDTH-1:0] x0_real, x0_imag,
    input signed [DATA_WIDTH-1:0] x1_real, x1_imag,
    input signed [DATA_WIDTH-1:0] x2_real, x2_imag,
    input signed [DATA_WIDTH-1:0] x3_real, x3_imag,
    input signed [DATA_WIDTH-1:0] x4_real, x4_imag,
    input signed [DATA_WIDTH-1:0] x5_real, x5_imag,
    input signed [DATA_WIDTH-1:0] x6_real, x6_imag,
    input signed [DATA_WIDTH-1:0] x7_real, x7_imag,

    output signed [DATA_WIDTH-1:0] y0_real, y0_imag,
    output signed [DATA_WIDTH-1:0] y1_real, y1_imag,
    output signed [DATA_WIDTH-1:0] y2_real, y2_imag,
    output signed [DATA_WIDTH-1:0] y3_real, y3_imag,
    output signed [DATA_WIDTH-1:0] y4_real, y4_imag,
    output signed [DATA_WIDTH-1:0] y5_real, y5_imag,
    output signed [DATA_WIDTH-1:0] y6_real, y6_imag,
    output signed [DATA_WIDTH-1:0] y7_real, y7_imag
);

    // Twiddle constants
    wire signed [DATA_WIDTH-1:0] W0_real = 16'sd32767;
    wire signed [DATA_WIDTH-1:0] W0_imag = 16'sd0;

    wire signed [DATA_WIDTH-1:0] W2_real = 16'sd0;
    wire signed [DATA_WIDTH-1:0] W2_imag = -16'sd32768;

    // (0,2) W0
    butterfly #(DATA_WIDTH) bf0 (
        .clk(clk), .rst(rst),
        .a_real(x0_real), .a_imag(x0_imag),
        .b_real(x2_real), .b_imag(x2_imag),
        .w_real(W0_real), .w_imag(W0_imag),
        .x0_real(y0_real), .x0_imag(y0_imag),
        .x1_real(y2_real), .x1_imag(y2_imag)
    );

    // (1,3) W2
    butterfly #(DATA_WIDTH) bf1 (
        .clk(clk), .rst(rst),
        .a_real(x1_real), .a_imag(x1_imag),
        .b_real(x3_real), .b_imag(x3_imag),
        .w_real(W2_real), .w_imag(W2_imag),
        .x0_real(y1_real), .x0_imag(y1_imag),
        .x1_real(y3_real), .x1_imag(y3_imag)
    );

    // (4,6) W0
    butterfly #(DATA_WIDTH) bf2 (
        .clk(clk), .rst(rst),
        .a_real(x4_real), .a_imag(x4_imag),
        .b_real(x6_real), .b_imag(x6_imag),
        .w_real(W0_real), .w_imag(W0_imag),
        .x0_real(y4_real), .x0_imag(y4_imag),
        .x1_real(y6_real), .x1_imag(y6_imag)
    );

    // (5,7) W2
    butterfly #(DATA_WIDTH) bf3 (
        .clk(clk), .rst(rst),
        .a_real(x5_real), .a_imag(x5_imag),
        .b_real(x7_real), .b_imag(x7_imag),
        .w_real(W2_real), .w_imag(W2_imag),
        .x0_real(y5_real), .x0_imag(y5_imag),
        .x1_real(y7_real), .x1_imag(y7_imag)
    );

endmodule