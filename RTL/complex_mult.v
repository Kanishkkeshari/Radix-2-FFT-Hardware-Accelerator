`timescale 1ns / 1ps

module complex_mult #(
    parameter DATA_WIDTH = 16
)(
    input  wire clk,
    input  wire rst,

    input  wire signed [DATA_WIDTH-1:0] a_real,
    input  wire signed [DATA_WIDTH-1:0] a_imag,
    input  wire signed [DATA_WIDTH-1:0] b_real,
    input  wire signed [DATA_WIDTH-1:0] b_imag,

    output reg  signed [DATA_WIDTH-1:0] out_real,
    output reg  signed [DATA_WIDTH-1:0] out_imag
);

    // Intermediate multiplication results (Stage 1)
    reg signed [2*DATA_WIDTH-1:0] mult_ar_br;
    reg signed [2*DATA_WIDTH-1:0] mult_ai_bi;
    reg signed [2*DATA_WIDTH-1:0] mult_ar_bi;
    reg signed [2*DATA_WIDTH-1:0] mult_ai_br;

    // Stage 2 registers (after scaling)
    reg signed [2*DATA_WIDTH-1:0] real_temp;
    reg signed [2*DATA_WIDTH-1:0] imag_temp;

    // Stage 1: Multiply
    always @(posedge clk) begin
        if (rst) begin
            mult_ar_br <= 0;
            mult_ai_bi <= 0;
            mult_ar_bi <= 0;
            mult_ai_br <= 0;
        end else begin
            mult_ar_br <= a_real * b_real;
            mult_ai_bi <= a_imag * b_imag;
            mult_ar_bi <= a_real * b_imag;
            mult_ai_br <= a_imag * b_real;
        end
    end

    // Stage 2: Add/Sub + Scaling (Q1.15)
    always @(posedge clk) begin
        if (rst) begin
            real_temp <= 0;
            imag_temp <= 0;
            out_real  <= 0;
            out_imag  <= 0;
        end else begin
            real_temp <= mult_ar_br - mult_ai_bi;
            imag_temp <= mult_ar_bi + mult_ai_br;

            // Scale back to Q1.15
            out_real <= real_temp >>> 15;
            out_imag <= imag_temp >>> 15;
        end
    end

endmodule