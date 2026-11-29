
module adder_subtractor_4bit(
    input wire [3:0] A,
    input wire [3:0] B,
    input wire mode,
    output wire [3:0] Result,
    output wire Cout
);

    wire [3:0] B_modified;

    assign B_modified = B ^ {4{mode}};

    ripple_carry_adder_4bit RCA (
        .A(A),
        .B(B_modified),
        .Cin(mode),
        .Sum(Result),
        .Cout(Cout)
    );

endmodule
