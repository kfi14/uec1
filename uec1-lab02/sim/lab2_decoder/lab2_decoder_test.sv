module lab2_decoder_test;

    logic [3:0] dec;
    logic [6:0] result;
    logic [6:0] expected;
 
    lab2_decoder dut (
        .dec    (dec),
        .result (result)
    );
    
    initial begin
        $display("--- Rozpoczecie symulacji lab2_decoder ---");
        for (int i = 0; i < 16; i++) begin
            dec = i[3:0];
            #10;

            case (dec)
                4'd0:    expected = 7'b1000000;
                4'd1:    expected = 7'b1111001;
                4'd2:    expected = 7'b0100100;
                4'd3:    expected = 7'b0110000;
                4'd4:    expected = 7'b0011001;
                4'd5:    expected = 7'b0010010;
                4'd6:    expected = 7'b0000010;
                4'd7:    expected = 7'b1111000;
                4'd8:    expected = 7'b0000000;
                4'd9:    expected = 7'b0000000;  
                default: expected = 7'bxxxxxxx;  // inne
            endcase

            assert (result === expected)
                else $error("[%0t] ERROR: for dec = %0d | expected = %b | recieved = %b",
                $time, dec, expected, result);  
        end
        $display ("All test finished");
        $finish;    
    end 

    
endmodule
