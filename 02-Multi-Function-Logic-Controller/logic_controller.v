
module logic_controller(
    input wire [4:0] sw,
    output reg led0
);

    wire A = sw[0];
    wire B = sw[1];

    wire [2:0] select_op = sw[4:2];

    always @(*) begin
        case (select_op)
            3'b000: led0 = A & B;
            3'b001: led0 = A | B;
            3'b010: led0 = A ^ B;
            3'b011: led0 = ~A;
            3'b100: led0 = ~(A & B);
            3'b101: led0 = ~(A | B);
            default: led0 = 1'b0;
        endcase
    end

endmodule
