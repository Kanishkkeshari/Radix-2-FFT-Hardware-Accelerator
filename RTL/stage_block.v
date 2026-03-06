`timescale 1ns / 1ps

module stage_block #(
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

    // Twiddle = 1
    wire signed [DATA_WIDTH-1:0] w_real = 16'sd32767;
    wire signed [DATA_WIDTH-1:0] w_imag = 16'sd0;

    // (0,1)
    butterfly #(DATA_WIDTH) bf0 (
        .clk(clk), .rst(rst),
        .a_real(x0_real), .a_imag(x0_imag),
        .b_real(x1_real), .b_imag(x1_imag),
        .w_real(w_real), .w_imag(w_imag),
        .x0_real(y0_real), .x0_imag(y0_imag),
        .x1_real(y1_real), .x1_imag(y1_imag)
    );

    // (2,3)
    butterfly #(DATA_WIDTH) bf1 (
        .clk(clk), .rst(rst),
        .a_real(x2_real), .a_imag(x2_imag),
        .b_real(x3_real), .b_imag(x3_imag),
        .w_real(w_real), .w_imag(w_imag),
        .x0_real(y2_real), .x0_imag(y2_imag),
        .x1_real(y3_real), .x1_imag(y3_imag)
    );

    // (4,5)
    butterfly #(DATA_WIDTH) bf2 (
        .clk(clk), .rst(rst),
        .a_real(x4_real), .a_imag(x4_imag),
        .b_real(x5_real), .b_imag(x5_imag),
        .w_real(w_real), .w_imag(w_imag),
        .x0_real(y4_real), .x0_imag(y4_imag),
        .x1_real(y5_real), .x1_imag(y5_imag)
    );

    // (6,7)
    butterfly #(DATA_WIDTH) bf3 (
        .clk(clk), .rst(rst),
        .a_real(x6_real), .a_imag(x6_imag),
        .b_real(x7_real), .b_imag(x7_imag),
        .w_real(w_real), .w_imag(w_imag),
        .x0_real(y6_real), .x0_imag(y6_imag),
        .x1_real(y7_real), .x1_imag(y7_imag)
    );

endmodule