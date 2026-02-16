`timescale 1ns / 1ps
module baseband_mapper_top (
    input  wire clk,
    input  wire rst,
    output wire signed [4:0] I_level,
    output wire signed [4:0] Q_level
);

    wire [7:0] rom_byte;
    wire [3:0] I_bin, Q_bin;
    wire [3:0] I_gray, Q_gray;

    // ROM: 16-bit MEM → 8-bit stream
    rom_16to8 ROM (
        .clk(clk),
        .rst(rst),
        .data_out(rom_byte)
    );

    // Split into I/Q
    iq_splitter SPLIT (
        .clk(clk),
        .rst(rst),
        .data_in(rom_byte),
        .I_out(I_bin),
        .Q_out(Q_bin)
    );

    // Binary → Gray
    gray_encoder_4bit GI (
        .bin_in(I_bin),
        .gray_out(I_gray)
    );

    gray_encoder_4bit GQ (
        .bin_in(Q_bin),
        .gray_out(Q_gray)
    );

    // Gray → Amplitude Mapping
    qam256_mapper MI (
        .gray_in(I_gray),
        .level_out(I_level)
    );

    qam256_mapper MQ (
        .gray_in(Q_gray),
        .level_out(Q_level)
    );

endmodule