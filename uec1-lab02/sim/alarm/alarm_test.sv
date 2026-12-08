module alarm_test;

    logic alarm;
    logic alarm_expected;
    bit door1, door2, door3, door4, door5;


    alarm dut (
        .alarm(alarm),
        .door1(door1),
        .door2(door2),
        .door3(door3),
        .door4(door4),
        .door5(door5)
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
            alarm_expected = ~(door1 & door2 & door3 & door4 & door5);
            assert (alarm == alarm_expected) else
                $error("[%0t] Drzwi: door1=%b door2=%b door3=%b door4=%b door5=%b Alarm: %b, should be %b",
                    $time, door1, door2, door3, door4, door5, alarm, alarm_expected);
        end
    end

endmodule



