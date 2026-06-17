`timescale 1ns/1ps

module traffic_light_controller #(
    parameter integer GREEN_TIME   = 5,
    parameter integer YELLOW_TIME  = 2,
    parameter integer PED_TIME     = 4,
    parameter integer ALL_RED_TIME = 2
)(
    input  logic clk,
    input  logic reset_n,
    input  logic ce_tick,

    input  logic sensor_ns,
    input  logic sensor_ew,
    input  logic ped_request,
    input  logic emergency,
    input  logic night_mode,

    output logic ns_red,
    output logic ns_yellow,
    output logic ns_green,

    output logic ew_red,
    output logic ew_yellow,
    output logic ew_green,

    output logic ped_walk,
    output logic ped_stop,

    output logic [2:0] current_state
);

    typedef enum logic [2:0] {
        S_NS_GREEN    = 3'd0,
        S_NS_YELLOW   = 3'd1,
        S_EW_GREEN    = 3'd2,
        S_EW_YELLOW   = 3'd3,
        S_PED_WALK    = 3'd4,
        S_ALL_RED     = 3'd5,
        S_NIGHT_BLINK = 3'd6
    } state_t;

    state_t state, next_state;

    logic [7:0] timer;
    logic [7:0] state_duration;
    logic timer_done;
    logic ped_latched;
    logic blink;

    assign current_state = state;

    always_comb begin
        case (state)
            S_NS_GREEN:    state_duration = GREEN_TIME;
            S_NS_YELLOW:   state_duration = YELLOW_TIME;
            S_EW_GREEN:    state_duration = GREEN_TIME;
            S_EW_YELLOW:   state_duration = YELLOW_TIME;
            S_PED_WALK:    state_duration = PED_TIME;
            S_ALL_RED:     state_duration = ALL_RED_TIME;
            S_NIGHT_BLINK: state_duration = 1;
            default:       state_duration = GREEN_TIME;
        endcase
    end

    assign timer_done = (timer >= state_duration - 1);

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            state       <= S_NS_GREEN;
            timer       <= 0;
            ped_latched <= 0;
            blink       <= 0;
        end else if (ce_tick) begin

            if (ped_request) begin
                ped_latched <= 1;
            end

            if (state != next_state) begin
                state <= next_state;
                timer <= 0;
            end else begin
                if (timer_done) begin
                    timer <= 0;
                end else begin
                    timer <= timer + 1;
                end
            end

            if (state == S_PED_WALK && timer_done) begin
                ped_latched <= 0;
            end

            if (state == S_NIGHT_BLINK) begin
                blink <= ~blink;
            end else begin
                blink <= 0;
            end
        end
    end

    always_comb begin
        next_state = state;

        if (night_mode) begin
            next_state = S_NIGHT_BLINK;
        end else if (emergency) begin
            next_state = S_ALL_RED;
        end else begin
            case (state)

                S_NS_GREEN: begin
                    if (timer_done) next_state = S_NS_YELLOW;
                end

                S_NS_YELLOW: begin
                    if (timer_done) next_state = S_EW_GREEN;
                end

                S_EW_GREEN: begin
                    if (timer_done) next_state = S_EW_YELLOW;
                end

                S_EW_YELLOW: begin
                    if (timer_done) begin
                        if (ped_latched) next_state = S_PED_WALK;
                        else next_state = S_NS_GREEN;
                    end
                end

                S_PED_WALK: begin
                    if (timer_done) next_state = S_NS_GREEN;
                end

                S_ALL_RED: begin
                    if (!emergency && timer_done) next_state = S_NS_GREEN;
                end

                S_NIGHT_BLINK: begin
                    if (!night_mode) next_state = S_NS_GREEN;
                end

                default: next_state = S_NS_GREEN;
            endcase
        end
    end

    always_comb begin
        ns_red    = 0;
        ns_yellow = 0;
        ns_green  = 0;

        ew_red    = 0;
        ew_yellow = 0;
        ew_green  = 0;

        ped_walk  = 0;
        ped_stop  = 1;

        case (state)

            S_NS_GREEN: begin
                ns_green = 1;
                ew_red   = 1;
            end

            S_NS_YELLOW: begin
                ns_yellow = 1;
                ew_red    = 1;
            end

            S_EW_GREEN: begin
                ns_red   = 1;
                ew_green = 1;
            end

            S_EW_YELLOW: begin
                ns_red    = 1;
                ew_yellow = 1;
            end

            S_PED_WALK: begin
                ns_red   = 1;
                ew_red   = 1;
                ped_walk = 1;
                ped_stop = 0;
            end

            S_ALL_RED: begin
                ns_red   = 1;
                ew_red   = 1;
            end

            S_NIGHT_BLINK: begin
                ns_yellow = blink;
                ew_yellow = blink;
            end

            default: begin
                ns_red = 1;
                ew_red = 1;
            end
        endcase
    end

endmodule