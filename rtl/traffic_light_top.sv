`timescale 1ns/1ps

module traffic_light_top #(
    parameter integer CLK_DIVISOR = 100_000_000
)(
    input  logic clk,
    input  logic reset_n,

    input  logic sensor_ns_btn,
    input  logic sensor_ew_btn,
    input  logic ped_btn,
    input  logic emergency_btn,
    input  logic night_mode_sw,

    output logic ns_red,
    output logic ns_yellow,
    output logic ns_green,

    output logic ew_red,
    output logic ew_yellow,
    output logic ew_green,

    output logic ped_walk,
    output logic ped_stop
);

    logic ce_tick;

    logic sensor_ns_clean;
    logic sensor_ew_clean;
    logic ped_clean;
    logic emergency_clean;

    logic [2:0] state_unused;

    clock_enable_divider #(
        .DIVISOR(CLK_DIVISOR)
    ) u_clk_divider (
        .clk(clk),
        .reset_n(reset_n),
        .ce_tick(ce_tick)
    );

    debounce u_db_sensor_ns (
        .clk(clk),
        .reset_n(reset_n),
        .noisy_in(sensor_ns_btn),
        .clean_out(sensor_ns_clean)
    );

    debounce u_db_sensor_ew (
        .clk(clk),
        .reset_n(reset_n),
        .noisy_in(sensor_ew_btn),
        .clean_out(sensor_ew_clean)
    );

    debounce u_db_ped (
        .clk(clk),
        .reset_n(reset_n),
        .noisy_in(ped_btn),
        .clean_out(ped_clean)
    );

    debounce u_db_emergency (
        .clk(clk),
        .reset_n(reset_n),
        .noisy_in(emergency_btn),
        .clean_out(emergency_clean)
    );

    traffic_light_controller #(
        .GREEN_TIME(10),
        .YELLOW_TIME(3),
        .PED_TIME(7),
        .ALL_RED_TIME(2)
    ) u_controller (
        .clk(clk),
        .reset_n(reset_n),
        .ce_tick(ce_tick),

        .sensor_ns(sensor_ns_clean),
        .sensor_ew(sensor_ew_clean),
        .ped_request(ped_clean),
        .emergency(emergency_clean),
        .night_mode(night_mode_sw),

        .ns_red(ns_red),
        .ns_yellow(ns_yellow),
        .ns_green(ns_green),

        .ew_red(ew_red),
        .ew_yellow(ew_yellow),
        .ew_green(ew_green),

        .ped_walk(ped_walk),
        .ped_stop(ped_stop),

        .current_state(state_unused)
    );

endmodule