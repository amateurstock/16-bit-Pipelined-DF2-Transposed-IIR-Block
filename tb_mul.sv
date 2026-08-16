`timescale 1ns/1ns

module tb_mul;

logic CLK;
logic RST_N;
logic [17:0] A;
logic [15:0] B;
logic [33:0] P;

i18_mul u_test (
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
    A <= 18'sd0;
    B <= 16'sd0;

    #25 RST_N = 0;
    #15 RST_N = 1;
end

initial begin
    logic signed [17:0] test_a;
    logic signed [15:0] test_b;
    logic signed [33:0] expected_p;
    int errors = 0;

    // Wait for reset release
    @(posedge RST_N);
    @(posedge CLK);

    for (int i = 0; i < 10000; i++) begin
        // Generate random signed 16-bit numbers
        test_a = $urandom();
        test_b = $urandom();
        
        A <= test_a;
        B <= test_b;

        // Account for pipeline latency (3 clock cycles for your 3 pipeline stages)
        repeat (3) @(posedge CLK);
        #1
        expected_p = $signed(test_a) * $signed(test_b);
        if ($signed(P) !== expected_p) begin
            $display("ERROR at cycle %0t: A=%d B=%d | Got P=%d, Expected P=%d", 
                      $time, test_a, test_b, $signed(P), expected_p);
            errors++;
        end
    end

    if (errors == 0) $display(">>> ALL 10,000 TEST VECTORS PASSED PERFECTLY! <<<");
    else             $display(">>> FAILED WITH %0d ERRORS <<<", errors);
    $finish;
end

endmodule
