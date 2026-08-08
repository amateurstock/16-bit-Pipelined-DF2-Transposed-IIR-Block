module bit38_cla (
    input logic [37:0] A,
    input logic [37:0] B,
    input logic [37:0] C,
    output logic [38:0] S
);

assign S = A + B + C;

endmodule
