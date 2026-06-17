`timescale 1ns/1ps

module tb_traffic_light_controller;

    logic clk;
    logic reset_n;
    logic ce_tick;

    logic sensor_ns;
    logic sensor_ew;
    logic ped_request;
    logic emergency;
    logic night_mode;

    logic ns_red;
    logic ns_yellow;
    logic ns_green;

    logic ew_red;
    logic ew_yellow;
    logic ew_green;

    logic ped_walk;
    logic ped_stop;

    logic [2:0] current_state;

    traffic_light_controller #(
        .GREEN_TIME(5),
        .YELLOW_TIME(2),
        .PED_TIME(4),
        .ALL_RED_TIME(2)
    ) dut (
        .clk(clk),
        .reset_n(reset_n),
        .ce_tick(ce_tick),

        .sensor_ns(sensor_ns),
        .sensor_ew(sensor_ew),
        .ped_request(ped_request),
        .emergency(emergency),
        .night_mode(night_mode),

        .ns_red(ns_red),
        .ns_yellow(ns_yellow),
        .ns_green(ns_green),

        .ew_red(ew_red),
        .ew_yellow(ew_yellow),
        .ew_green(ew_green),

        .ped_walk(ped_walk),
        .ped_stop(ped_stop),

        .current_state(current_state)
    );

    always #5 clk = ~clk;

    initial begin
        ce_tick = 0;
        forever begin
            @(posedge clk);
            ce_tick = 1;
            @(posedge clk);
            ce_tick = 0;
        end
    end

    initial begin
        $dumpfile("waveforms/traffic_light.vcd");
        $dumpvars;

        clk         = 0;
        reset_n     = 0;
        sensor_ns   = 0;
        sensor_ew   = 0;
        ped_request = 0;
        emergency   = 0;
        night_mode  = 0;

        #30;
        reset_n = 1;

        #200;

        ped_request = 1;
        #20;
        ped_request = 0;

        #200;

        emergency = 1;
        #80;
        emergency = 0;

        #150;

        night_mode = 1;
        #120;
        night_mode = 0;

        #150;

        $display("Simulation completed successfully.");
        $finish;
    end

    initial begin
        $monitor(
            "Time=%0t State=%0d NS={R=%b Y=%b G=%b} EW={R=%b Y=%b G=%b} PED={Walk=%b Stop=%b} Emergency=%b Night=%b",
            $time,
            current_state,
            ns_red, ns_yellow, ns_green,
            ew_red, ew_yellow, ew_green,
            ped_walk, ped_stop,
            emergency,
            night_mode
        );
    end

endmodule