module bit39_csa (
    input logic [38:0] A,
    input logic [38:0] B,
    input logic [38:0] C,
    output logic [38:0] S,
    output logic [39:0] Cout
);

assign S = A ^ B ^ C;
assign Cout = {(A & B) | (B & C) | (C & A), 1'b0};

endmodule
