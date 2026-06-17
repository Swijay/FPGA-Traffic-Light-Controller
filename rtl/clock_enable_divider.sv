`timescale 1ns/1ps

module clock_enable_divider #(
    parameter integer DIVISOR = 100_000_000
)(
    input  logic clk,
    input  logic reset_n,
    output logic ce_tick
);

    localparam integer COUNT_WIDTH = $clog2(DIVISOR);

    logic [COUNT_WIDTH-1:0] counter;

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            counter <= 0;
            ce_tick <= 0;
        end else begin
            if (counter == DIVISOR - 1) begin
                counter <= 0;
                ce_tick <= 1;
            end else begin
                counter <= counter + 1;
                ce_tick <= 0;
            end
        end
    end

endmodule