module alarm_detection(
    output logic alarm,
    input bit door1,
    input bit door2,
    input bit door3,
    input bit door4,
    input bit door5
);

assign y = ~(door1 & door2 & door3 & door4 & door5);
endmodule

