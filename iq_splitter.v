`timescale 1ns / 1ps
module iq_splitter (
    input  wire        clk,
    input  wire        rst,
    input  wire [7:0]  data_in,
    output reg  [3:0]  I_out,
    output reg  [3:0]  Q_out
);

    always @(posedge clk) begin
        if (rst) begin
            I_out <= 4'd0;
            Q_out <= 4'd0;
        end else begin
            I_out <= data_in[7:4];  // MSB → I
            Q_out <= data_in[3:0];  // LSB → Q
        end
    end
endmodule