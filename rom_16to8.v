`timescale 1ns / 1ps
module rom_16to8 (
    input  wire        clk,
    input  wire        rst,
    output reg  [7:0]  data_out
);

    // 16-bit ROM
    reg [15:0] mem [0:65535];

    // Address for 16-bit words
    reg [15:0] addr;

    // Toggle to select MSB / LSB
    reg byte_sel;   // 0 = MSB, 1 = LSB

    initial begin
        $readmemh("test_audio.mem", mem);
    end

    always @(posedge clk) begin
        if (rst) begin
            addr     <= 0;
            byte_sel<= 0;
            data_out<= 8'd0;
        end else begin
            if (byte_sel == 0) begin
                // Output MSB first
                data_out <= mem[addr][15:8];
                byte_sel <= 1;
            end else begin
                // Output LSB next
                data_out <= mem[addr][7:0];
                byte_sel <= 0;
                addr     <= addr + 1;   // move to next 16-bit word
            end
        end
    end
endmodule