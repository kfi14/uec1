module counters #(
    parameter int WIDTH = 4,
    parameter logic [WIDTH-1:0] MAX_COUNT_0 = 5,
    parameter logic [WIDTH-1:0] MAX_COUNT_1 = 3
)(
    input  logic             clk,
    input  logic             rst_n,
    input  logic             enabled,
    output logic [WIDTH-1:0] value_0,
    output logic [WIDTH-1:0] value_1,
    output logic             overflow
);

/* Local variables and signals */

logic overflow_0;

/* Submodules placement */

counter #(
    .WIDTH(WIDTH),
    .MAX_COUNT(MAX_COUNT_0)
) u_counter_0 (
    .clk(clk),
    .rst_n(rst_n),
    .enabled(enabled),
    .value(value_0),
    .overflow(overflow_0)
);

counter #(
    .WIDTH(WIDTH),
    .MAX_COUNT(MAX_COUNT_1)
) u_counter_1 (
    .clk(clk),
    .rst_n(rst_n),
    .enabled(overflow_0),
    .value(value_1),
    .overflow(overflow)
);

endmodule