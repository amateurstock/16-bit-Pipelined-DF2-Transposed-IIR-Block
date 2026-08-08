module bit142_reg (
    input logic CLK,
    input logic RST_N,
    input logic [141:0] D,
    output logic [141:0] Q
);

always_ff @(posedge CLK, negedge RST_N) begin
    if (!RST_N) begin
        Q <= 142'b0;
    end else begin
        Q <= D;
    end
end

endmodule
