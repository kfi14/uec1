`timescale 1ns / 1ps

module mux4_4_test;

    
    logic [3:0] input0;
    logic [3:0] input1;
    logic [3:0] input2;
    logic [3:0] input3;
    logic [3:0] sel;
    logic [3:0] input_selected;
    
    logic [3:0] input_expected;


    
    mux4_4 dut (
        .input0(input0),
        .input1(input1),
        .input2(input2),
        .input3(input3),
        .sel(sel),
        .input_selected(input_selected)
    );



    initial begin
        $display("--- Rozpoczecie symulacji mux4_4 ---");

        input0 = 4'b1010;
        input1 = 4'b1011; 
        input2 = 4'b1100; 
        input3 = 4'b1101; 
    
        sel = 4'b1110;
        input_expected = input0;
        #10;
        assert (input_selected === input_expected) else
            $error("[%0t] Error for sel=%b! input_selected = %b, should be %b",
            $time, sel, input_selected, input_expected);

        sel = 4'b1101;
        input_expected = input1;
        #10;
        assert (input_selected === input_expected) else
            $error("[%0t] Error for sel=%b! input_selected = %b, should be %b",
            $time, sel, input_selected, input_expected);

        sel = 4'b1011;
        input_expected = input2;
        #10;
        assert (input_selected === input_expected) else
            $error("[%0t] Error for sel=%b! input_selected = %b, should be %b",
            $time, sel, input_selected, input_expected);

        sel = 4'b0111;
        input_expected = input3;
        #10;
        assert (input_selected === input_expected) else
            $error("[%0t] Error for sel=%b! input_selected = %b, should be %b",
            $time, sel, input_selected, input_expected);

        //more zeros
        sel = 4'b1100;
        input_expected = 4'bxxxx;
        #10;
        assert (input_selected === input_expected) else
            $error("[%0t] Error for sel=%b! input_selected = %b, should be %b",
            $time, sel, input_selected, input_expected);

        //all ones
        sel = 4'b1111;
        input_expected = 4'bxxxx;
        #10;
        assert (input_selected === input_expected) else
            $error("[%0t] Error for sel=%b! input_selected = %b, should be %b",
            $time, sel, input_selected, input_expected);

        $finish;
    end

endmodule