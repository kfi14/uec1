/* Copyright (C) 2025  AGH University of Krakow */

module counter_test;

localparam int WIDTH = 4;
localparam logic [WIDTH-1:0] MAX_COUNT = 7;

//5
localparam logic [WIDTH-1:0] MAX_COUNT_0 = 5;
localparam logic [WIDTH-1:0] MAX_COUNT_1 = 3;
localparam int COUNTERS_SIM_CYCLES = 30;

/* Local variables and signals */

logic clk, rst_n;

logic [WIDTH-1:0] value;
logic enabled;

//5
logic [WIDTH-1:0] value_0;
logic [WIDTH-1:0] value_1;
logic overflow_counters;

/* Submodules placement */

counter #(
    .MAX_COUNT(MAX_COUNT),
    .WIDTH(WIDTH)
)dut (
    .clk,
    .rst_n,
    .enabled,
    .value
);

//5
counters #(
    .WIDTH(WIDTH),
    .MAX_COUNT_0(MAX_COUNT_0),
    .MAX_COUNT_1(MAX_COUNT_1)
) dut_counters (
    .clk(clk),
    .rst_n(rst_n),
    .enabled(enabled),
    .value_0(value_0),
    .value_1(value_1),
    .overflow(overflow_counters)
);

/* Tasks and functions definitions */

task reset();
    for (int i = 0; i < 2; ++i) begin
        @(negedge clk);
        rst_n = i[0];
    end
endtask

task test_disabled_counter();
    enabled = 1'b0;

    reset();

    for (int i = 0; i < 17; ++i) begin
        assert (value == 4'b0) else begin
            $error("value: exp: %1d, rcv: %1d", 4'b0, value);
        end
        @(negedge clk);
    end
endtask

task test_enabled_counter();
    int expected;

    enabled = 1'b1;

    reset();

    for (int i = 0; i < 17; ++i) begin
        expected = i % (MAX_COUNT + 1);
        assert (value == expected) else begin
            $error("value: exp: %1d, rcv: %1d", i, value);
        end
        @(negedge clk);
    end
endtask

//5
task test_counters();
    enabled = 1'b1;

    reset();

    for (int i = 0; i < COUNTERS_SIM_CYCLES; ++i) begin
        @(negedge clk);
    end
endtask

/* Clock generation */

initial begin
    clk = 1'b0;

    forever begin
        clk = #5ns ~clk;
    end
end



/* Test */

initial begin
    rst_n = 1'b1;
    enabled = 1'b0;

    test_disabled_counter();
    test_enabled_counter();
    test_counters();

    $finish;
end

endmodule
