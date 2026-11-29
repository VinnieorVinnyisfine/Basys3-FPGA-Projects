
`timescale 1ns / 1ps

module adder_subtractor_4bit_tb;

    reg [3:0] A, B;
    reg mode;

    wire [3:0] Result;
    wire Cout;

    reg [3:0] expected;
    integer a, b, m;
    integer tests, errors;

    adder_subtractor_4bit uut (
        .A(A),
        .B(B),
        .mode(mode),
        .Result(Result),
        .Cout(Cout)
    );

    initial begin
        tests = 0;
        errors = 0;

        for (m = 0; m < 2; m = m + 1) begin
            for (a = 0; a < 16; a = a + 1) begin
                for (b = 0; b < 16; b = b + 1) begin

                    mode = m;
                    A = a;
                    B = b;

                    #10;

                    if (mode == 0)
                        expected = A + B;
                    else
                        expected = A - B;

                    tests = tests + 1;

                    if (Result !== expected) begin
                        errors = errors + 1;
                        $display(
                            "FAIL: mode=%b A=%d B=%d Result=%h Expected=%h",
                            mode, A, B, Result, expected
                        );
                    end
                end
            end
        end

        $display("TOTAL TESTS: %0d", tests);
        $display("ERRORS: %0d", errors);

        if (errors == 0)
            $display("ALL 512 TESTS PASSED!");
        else
            $display("SOME TESTS FAILED!");

        $finish;
    end

endmodule
