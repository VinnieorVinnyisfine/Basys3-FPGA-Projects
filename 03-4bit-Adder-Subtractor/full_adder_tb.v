
`timescale 1ns / 1ps

module full_adder_tb;

    reg A, B, Cin;
    wire sum, Cout;

    integer i;
    integer errors;
    reg [1:0] expected;

    full_adder uut (
        .A(A),
        .B(B),
        .Cin(Cin),
        .sum(sum),
        .Cout(Cout)
    );

    initial begin
        errors = 0;

        for (i = 0; i < 8; i = i + 1) begin
            {A, B, Cin} = i;
            #10;

            expected = {1'b0, A} + {1'b0, B}
                     + {1'b0, Cin};

            if ({Cout, sum} !== expected) begin
                $display("FAIL: A=%b B=%b Cin=%b",
                          A, B, Cin);
                errors = errors + 1;
            end
            else begin
                $display("PASS: A=%b B=%b Cin=%b Sum=%b Cout=%b",
                          A, B, Cin, sum, Cout);
            end
        end

        if (errors == 0)
            $display("ALL 8 TESTS PASSED!");
        else
            $display("FAILED TESTS: %0d", errors);

        $finish;
    end

endmodule
