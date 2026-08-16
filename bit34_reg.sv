module bit34_reg (
    input logic CLK,
    input logic RST_N,
    input logic [33:0] D,
    output logic [33:0] Q
);

always_ff @(posedge CLK, negedge RST_N) begin
    if (!RST_N) begin
        Q <= 34'b0;
    end else begin
        Q <= D;
    end
end

endmodule
