`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/02/2026 11:34:24 AM
// Design Name: 
// Module Name: div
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


module div (
    input  wire clk_y2,
    input  wire clk_y3,
    output wire led_d5,
    output wire led_d6,
    output wire led_d7,
    output wire led_d8
);

    // Both oscillators are 40 MHz. Bit N toggles at f/2^(N+1):
    // [24] = 1.19 Hz, [23] = 2.38 Hz. LEDs are active low.
    reg [24:0] div_y2 = 25'd0;
    reg [24:0] div_y3 = 25'd0;

    always @(posedge clk_y2)
        div_y2 <= div_y2 + 25'd1;

    always @(posedge clk_y3)
        div_y3 <= div_y3 + 25'd1;

    assign led_d5 = div_y2[24];
    assign led_d6 = div_y2[23];
    assign led_d7 = div_y3[24];
    assign led_d8 = div_y3[23];

endmodule
