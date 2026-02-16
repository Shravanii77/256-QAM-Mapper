`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.02.2026 17:28:23
// Design Name: 
// Module Name: gray_encoder_4bit
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module gray_encoder_4bit (
    input  wire [3:0] bin_in,
    output wire [3:0] gray_out
);
    assign gray_out = bin_in ^ (bin_in >> 1);
endmodule
