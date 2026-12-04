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
    output wire led_d8,
    output wire fan_pwm,
    input  wire fan1_tach,
    input  wire fan2_tach,
    input  wire fan3_tach,
    input  wire fan4_tach,
    input  wire fan5_tach,
    input  wire fan6_tach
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

    // Hold the shared fan PWM low so the pins stay in the design.
    assign fan_pwm = 1'b0;

    (* dont_touch = "true" *) reg [5:0] fan_tach = 6'd0;
    always @(posedge clk_y2)
        fan_tach <= {fan6_tach, fan5_tach, fan4_tach, fan3_tach, fan2_tach, fan1_tach};

endmodule
