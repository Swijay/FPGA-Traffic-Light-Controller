`timescale 1ns/1ps

module debounce #(
    parameter integer STABLE_COUNT = 100_000
)(
    input  logic clk,
    input  logic reset_n,
    input  logic noisy_in,
    output logic clean_out
);

    localparam integer COUNT_WIDTH = $clog2(STABLE_COUNT);

    logic sync_0, sync_1;
    logic last_value;
    logic [COUNT_WIDTH-1:0] count;

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            sync_0     <= 0;
            sync_1     <= 0;
            last_value <= 0;
            clean_out  <= 0;
            count      <= 0;
        end else begin
            sync_0 <= noisy_in;
            sync_1 <= sync_0;

            if (sync_1 == last_value) begin
                if (count < STABLE_COUNT - 1) begin
                    count <= count + 1;
                end else begin
                    clean_out <= sync_1;
                end
            end else begin
                count      <= 0;
                last_value <= sync_1;
            end
        end
    end

endmodule