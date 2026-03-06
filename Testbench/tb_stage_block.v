`timescale 1ns / 1ps

module tb_stage_block;

    parameter DATA_WIDTH = 16;

    reg clk;
    reg rst;

    reg signed [DATA_WIDTH-1:0] x0_real, x0_imag;
    reg signed [DATA_WIDTH-1:0] x1_real, x1_imag;
    reg signed [DATA_WIDTH-1:0] x2_real, x2_imag;
    reg signed [DATA_WIDTH-1:0] x3_real, x3_imag;
    reg signed [DATA_WIDTH-1:0] x4_real, x4_imag;
    reg signed [DATA_WIDTH-1:0] x5_real, x5_imag;
    reg signed [DATA_WIDTH-1:0] x6_real, x6_imag;
    reg signed [DATA_WIDTH-1:0] x7_real, x7_imag;

    wire signed [DATA_WIDTH-1:0] y0_real, y0_imag;
    wire signed [DATA_WIDTH-1:0] y1_real, y1_imag;
    wire signed [DATA_WIDTH-1:0] y2_real, y2_imag;
    wire signed [DATA_WIDTH-1:0] y3_real, y3_imag;
    wire signed [DATA_WIDTH-1:0] y4_real, y4_imag;
    wire signed [DATA_WIDTH-1:0] y5_real, y5_imag;
    wire signed [DATA_WIDTH-1:0] y6_real, y6_imag;
    wire signed [DATA_WIDTH-1:0] y7_real, y7_imag;

    stage_block #(DATA_WIDTH) uut (
        .clk(clk), .rst(rst),
        .x0_real(x0_real), .x0_imag(x0_imag),
        .x1_real(x1_real), .x1_imag(x1_imag),
        .x2_real(x2_real), .x2_imag(x2_imag),
        .x3_real(x3_real), .x3_imag(x3_imag),
        .x4_real(x4_real), .x4_imag(x4_imag),
        .x5_real(x5_real), .x5_imag(x5_imag),
        .x6_real(x6_real), .x6_imag(x6_imag),
        .x7_real(x7_real), .x7_imag(x7_imag),
        .y0_real(y0_real), .y0_imag(y0_imag),
        .y1_real(y1_real), .y1_imag(y1_imag),
        .y2_real(y2_real), .y2_imag(y2_imag),
        .y3_real(y3_real), .y3_imag(y3_imag),
        .y4_real(y4_real), .y4_imag(y4_imag),
        .y5_real(y5_real), .y5_imag(y5_imag),
        .y6_real(y6_real), .y6_imag(y6_imag),
        .y7_real(y7_real), .y7_imag(y7_imag)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;

        #20 rst = 0;

        // All inputs = 0.5
        x0_real = 16384; x0_imag = 0;
        x1_real = 16384; x1_imag = 0;
        x2_real = 16384; x2_imag = 0;
        x3_real = 16384; x3_imag = 0;
        x4_real = 16384; x4_imag = 0;
        x5_real = 16384; x5_imag = 0;
        x6_real = 16384; x6_imag = 0;
        x7_real = 16384; x7_imag = 0;

        #200;
        $stop;
    end

endmodule