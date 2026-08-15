module tb_mul;

logic CLK;
logic RST_N;
logic [15:0] A;
logic [15:0] B;
logic [31:0] P;

i16_mul u_test (
    .CLK,
    .RST_N,
    .A,
    .B,
    .P
);

always #10 CLK = ~CLK;

initial begin
    CLK = 0;
    RST_N = 1;
    A <= 16'sd0;
    B <= 16'sd0;

    #25 RST_N = 0;
    #15 RST_N = 1;

    #50 // P = 0
    A <= 16'sd0; B <= 16'sd0;

    #20 // P = 1
    A <= 16'sd1; B <= 16'sd1;

    #20 // P = -1
    A <= -16'sd1; B <= 16'sd1;

    #20 // P = 1
    A <= -16'sd1; B <= -16'sd1;

    #20 // P = -1
    A <= 16'sd1; B <= -16'sd1;

    #20 // P = 49
    A <= 16'sd7; B <= 16'sd7;

    #20 // P = -56
    A <= -16'sd8; B <= 16'sd7;

    #20 // P = 64
    A <= -16'sd8; B <= -16'sd8;

    #20 // P = -56
    A <= 16'sd7; B <= -16'sd8;

    #20 // P = 0
    A <= 16'sd0; B <= 16'sd7;

    #20 // P = 7
    A <= 16'sd1; B <= 16'sd7;

    #20 // P = 0
    A <= 16'sd7; B <= 16'sd0;

end

initial begin
    $dumpfile("waveform.vcd");
    $dumpvars(0, tb_mul);
    #1000 $finish;
end

endmodule
