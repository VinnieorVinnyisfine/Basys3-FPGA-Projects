
`timescale 1ns / 1ps

module ripple_carry_adder_4bit_tb;

    reg [3:0] A, B;
    reg Cin;

    wire [3:0] Sum;
    wire Cout;

    reg [4:0] expected;
    integer a, b, cin;
    integer errors;
    integer tests;

    ripple_carry_adder_4bit uut (
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    initial begin
        errors = 0;
        tests = 0;

        for (a = 0; a < 16; a = a + 1) begin
            for (b = 0; b < 16; b = b + 1) begin
                for (cin = 0; cin < 2; cin = cin + 1) begin

                    A = a;
                    B = b;
                    Cin = cin;

                    #10;

                    expected = {1'b0, A}
                             + {1'b0, B}
                             + {4'b0000, Cin};

                    tests = tests + 1;

                    if ({Cout, Sum} !== expected) begin
                        errors = errors + 1;

                        $display(
                            "FAIL: A=%d B=%d Cin=%b Result=%d Expected=%d",
                            A, B, Cin, {Cout, Sum}, expected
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
