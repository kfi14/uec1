/* Copyright (C) 2025  AGH University of Krakow */

module counter #(
    parameter int WIDTH = 4,
    parameter logic [WIDTH-1:0] MAX_COUNT = 7
)(
    input logic clk,
    input logic rst_n,
    input logic enabled,
    output logic [WIDTH-1:0] value,
    output logic overflow
);

/* Local variables and signals */

logic [WIDTH-1:0] value_nxt;
logic overflow_nxt;

/* Module internal logic */

always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        value    <= '0;
        overflow <= 1'b0;
    end else begin
        value    <= value_nxt;
        overflow <= overflow_nxt;
    end
end

always_comb begin
    value_nxt    = value;
    overflow_nxt = 1'b0;

    if (enabled) begin
        if (value == MAX_COUNT) begin
            value_nxt    = '0;
            overflow_nxt = 1'b1;
        end else begin
            value_nxt = value + 1'b1;
        end
    end
end

endmodule
