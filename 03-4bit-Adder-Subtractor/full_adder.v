
module full_adder(
    input wire A,
    input wire B,
    input wire Cin,
    output wire sum,
    output wire Cout
);

    wire sum1;
    wire carry1;
    wire carry2;

    half_adder HA1 (
        .A(A),
        .B(B),
        .sum(sum1),
        .carry(carry1)
    );

    half_adder HA2 (
        .A(sum1),
        .B(Cin),
        .sum(sum),
        .carry(carry2)
    );

    assign Cout = carry1 | carry2;

endmodule
