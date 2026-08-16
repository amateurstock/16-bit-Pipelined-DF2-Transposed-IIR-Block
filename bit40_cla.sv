module bit40_cla (
    input logic signed [39:0] A,
    input logic signed [39:0] B,
    input logic signed [39:0] C,
    output logic signed [40:0] S
);

assign S = A + B + C;

endmodule
