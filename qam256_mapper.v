`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.02.2026 17:29:35
// Design Name: 
// Module Name: qam256_mapper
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

module qam256_mapper (
    input  wire [3:0] gray_in,
    output reg  signed [4:0] level_out
);

    always @(*) begin
        case (gray_in)
            4'h0: level_out = -15;
            4'h1: level_out = -13;
            4'h3: level_out = -11;
            4'h2: level_out = -9;
            4'h6: level_out = -7;
            4'h7: level_out = -5;
            4'h5: level_out = -3;
            4'h4: level_out = -1;
            4'hC: level_out =  1;
            4'hD: level_out =  3;
            4'hF: level_out =  5;
            4'hE: level_out =  7;
            4'hA: level_out =  9;
            4'hB: level_out = 11;
            4'h9: level_out = 13;
            4'h8: level_out = 15;
            default: level_out = 0;
        endcase
    end
endmodule
