`timescale 1ns / 1ps

// AntMiner ControlBoard XC7Z010, PL banks 34 and 35 at 3.3 V.
// div drives the LEDs and the fan header. The other ports are the
// remaining PL connectors, held idle so the pins stay in the design.
module top (
    input  wire clk_y2,
    input  wire clk_y3,
    output wire clock_out,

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
    input  wire fan6_tach,

    input  wire plug1,
    input  wire plug2,
    input  wire plug3,
    input  wire plug4,
    input  wire plug5,
    input  wire plug6,
    input  wire plug7,
    input  wire plug8,
    input  wire plug9,
    output wire rst1,
    output wire rst2,
    output wire rst3,
    output wire rst4,
    output wire rst5,
    output wire rst6,
    output wire rst7,
    output wire rst8,
    output wire rst9,
    output wire txd1,
    output wire txd2,
    output wire txd3,
    output wire txd4,
    output wire txd5,
    output wire txd6,
    output wire txd7,
    output wire txd8,
    output wire txd9,
    input  wire rxd1,
    input  wire rxd2,
    input  wire rxd3,
    input  wire rxd4,
    input  wire rxd5,
    input  wire rxd6,
    input  wire rxd7,
    input  wire rxd8,
    input  wire rxd9,

    inout  wire scl1,
    inout  wire sda1,
    inout  wire scl2,
    inout  wire sda2,

    input  wire board_id0,
    input  wire board_id1,
    input  wire board_id2,
    input  wire board_id3
);

    div blink (
        .clk_y2    (clk_y2),
        .clk_y3    (clk_y3),
        .led_d5    (led_d5),
        .led_d6    (led_d6),
        .led_d7    (led_d7),
        .led_d8    (led_d8),
        .fan_pwm   (fan_pwm),
        .fan1_tach (fan1_tach),
        .fan2_tach (fan2_tach),
        .fan3_tach (fan3_tach),
        .fan4_tach (fan4_tach),
        .fan5_tach (fan5_tach),
        .fan6_tach (fan6_tach)
    );

    // UART idle is high. Reset is held deasserted.
    assign {rst1, rst2, rst3, rst4, rst5, rst6, rst7, rst8, rst9} = 9'h1FF;
    assign {txd1, txd2, txd3, txd4, txd5, txd6, txd7, txd8, txd9} = 9'h1FF;
    assign clock_out = 1'b0;

    // I2C is released; the board has external pull-ups.
    assign scl1 = 1'bz;
    assign sda1 = 1'bz;
    assign scl2 = 1'bz;
    assign sda2 = 1'bz;

    (* dont_touch = "true" *) reg [25:0] pin_cap = 26'd0;
    always @(posedge clk_y2)
        pin_cap <= {
            plug1, plug2, plug3, plug4, plug5, plug6, plug7, plug8, plug9,
            rxd1, rxd2, rxd3, rxd4, rxd5, rxd6, rxd7, rxd8, rxd9,
            board_id3, board_id2, board_id1, board_id0,
            scl1, sda1, scl2, sda2
        };

endmodule
