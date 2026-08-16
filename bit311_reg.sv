module bit311_reg (
    input logic CLK,
    input logic RST_N,
    input logic [310:0] D,
    output logic [310:0] Q
);

always_ff @(posedge CLK, negedge RST_N) begin
    if (!RST_N) begin
        Q <= 311'b0;
    end else begin
        Q <= D;
    end
end

endmodule
