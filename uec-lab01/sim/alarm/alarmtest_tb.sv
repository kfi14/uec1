module alarmtest_tb;

logic alarm;

bit door1, door2, door3, door4, door5;


alarm_detection dut (
    .alarm,
    .door1,
    .door2,
    .door3,
    .door4,
    .door5
);


initial begin
    door1 = 1'b0;
    door2 = 1'b0;
    door3 = 1'b0;
    door4 = 1'b0;
    door5 = 1'b0;

    for (int i = 0; i < 32; i++) begin
        {door1,door2,door3,door4,door5} = 5'(i);
        #10;
        $display("[%0t] Drzwi: door1=%b door2=%b door3=%b door4=%b door5=%b Alarm: alarm=%b",
        $time, door1, door2, door3, door4, door5, alarm);
    end
end

endmodule
    


