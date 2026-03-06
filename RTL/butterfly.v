`timescale 1ns / 1ps

module butterfly #(
    parameter DATA_WIDTH = 16
)(
    input wire clk,
    input wire rst,

    // Input A
    input wire signed [DATA_WIDTH-1:0] a_real,
    input wire signed [DATA_WIDTH-1:0] a_imag,

    // Input B
    input wire signed [DATA_WIDTH-1:0] b_real,
    input wire signed [DATA_WIDTH-1:0] b_imag,

    // Twiddle factor W
    input wire signed [DATA_WIDTH-1:0] w_real,
    input wire signed [DATA_WIDTH-1:0] w_imag,

    // Outputs
    output reg signed [DATA_WIDTH-1:0] x0_real,
    output reg signed [DATA_WIDTH-1:0] x0_imag,
    output reg signed [DATA_WIDTH-1:0] x1_real,
    output reg signed [DATA_WIDTH-1:0] x1_imag
);

    // Multiplier outputs
    wire signed [DATA_WIDTH-1:0] bw_real;
    wire signed [DATA_WIDTH-1:0] bw_imag;

    // Instantiate complex multiplier
    complex_mult #(DATA_WIDTH) mult_inst (
        .clk(clk),
        .rst(rst),
        .a_real(b_real),
        .a_imag(b_imag),
        .b_real(w_real),
        .b_imag(w_imag),
        .out_real(bw_real),
        .out_imag(bw_imag)
    );

    // Stage 2 registers (add/sub)
    reg signed [DATA_WIDTH:0] add_real;
    reg signed [DATA_WIDTH:0] add_imag;
    reg signed [DATA_WIDTH:0] sub_real;
    reg signed [DATA_WIDTH:0] sub_imag;

    always @(posedge clk) begin
        if (rst) begin
            add_real <= 0;
            add_imag <= 0;
            sub_real <= 0;
            sub_imag <= 0;
        end else begin
            add_real <= a_real + bw_real;
            add_imag <= a_imag + bw_imag;
            sub_real <= a_real - bw_real;
            sub_imag <= a_imag - bw_imag;
        end
    end

    // Stage 3: Register final outputs
    always @(posedge clk) begin
        if (rst) begin
            x0_real <= 0;
            x0_imag <= 0;
            x1_real <= 0;
            x1_imag <= 0;
        end else begin
            x0_real <= add_real[DATA_WIDTH-1:0];
            x0_imag <= add_imag[DATA_WIDTH-1:0];
            x1_real <= sub_real[DATA_WIDTH-1:0];
            x1_imag <= sub_imag[DATA_WIDTH-1:0];
        end
    end

endmodule