module bit38_cla (
    input logic signed [37:0] A,
    input logic signed [37:0] B,
    input logic signed [37:0] C,
    output logic signed [38:0] S
);

assign S = A + B + C;

endmodule
