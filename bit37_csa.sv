module bit37_csa (
    input logic [36:0] A,
    input logic [36:0] B,
    input logic [36:0] C,
    output logic [36:0] S,
    output logic [37:0] Cout
);

assign S = A ^ B ^ C;
assign Cout = {(A & B) | (B & C) | (C & A), 1'b0};

endmodule
