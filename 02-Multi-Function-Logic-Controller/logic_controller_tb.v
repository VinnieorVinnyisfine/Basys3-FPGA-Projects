
`timescale 1ns / 1ps

module logic_controller_tb;

    reg [4:0] sw;
    wire led0;

    integer i;
    integer errors;
    reg expected;

    // Device Under Test
    logic_controller uut (
        .sw(sw),
        .led0(led0)
    );

    initial begin
        errors = 0;

        // Test all 32 combinations
        for (i = 0; i < 32; i = i + 1) begin

            sw = i;
            #10;

            case (sw[4:2])
                3'b000: expected = sw[0] & sw[1];
                3'b001: expected = sw[0] | sw[1];
                3'b010: expected = sw[0] ^ sw[1];
                3'b011: expected = ~sw[0];
                3'b100: expected = ~(sw[0] & sw[1]);
                3'b101: expected = ~(sw[0] | sw[1]);
                default: expected = 1'b0;
            endcase

            if (led0 !== expected) begin
                $display("FAIL: sw=%b expected=%b actual=%b",
                          sw, expected, led0);
                errors = errors + 1;
            end
            else begin
                $display("PASS: sw=%b led0=%b", sw, led0);
            end

        end

        if (errors == 0)
            $display("ALL 32 TESTS PASSED!");
        else
            $display("FAILED TESTS: %0d", errors);

        $finish;
    end

endmodule
