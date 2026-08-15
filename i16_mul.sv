module i16_mul(
    input logic CLK,
    input logic RST_N,
    input logic [15:0] A,
    input logic [15:0] B,
    output logic [31:0] P
);

logic [15:0] __p00;
logic [15:0] __p01;
logic [15:0] __p02;
logic [15:0] __p03;
logic [15:0] __p04;
logic [15:0] __p05;
logic [15:0] __p06;
logic [15:0] __p07;
logic [15:0] __p08;
logic [15:0] __p09;
logic [15:0] __p10;
logic [15:0] __p11;
logic [15:0] __p12;
logic [15:0] __p13;
logic [15:0] __p14;
logic [16:0] __p15;

logic [31:0] _p00;
logic [31:0] _p01;
logic [31:0] _p02;
logic [31:0] _p03;
logic [31:0] _p04;
logic [31:0] _p05;
logic [31:0] _p06;
logic [31:0] _p07;
logic [31:0] _p08;
logic [31:0] _p09;
logic [31:0] _p10;
logic [31:0] _p11;
logic [31:0] _p12;
logic [31:0] _p13;
logic [31:0] _p14;
logic [31:0] _p15;

// This is so unreadable, too bad; this is verilog
logic [36:0] csa_s0_A_sum;
logic [37:0] csa_s0_A_carry;
bit37_csa u_csa_s0_A (
    .A({{5{_p00[31]}}, _p00}),
    .B({{5{_p01[31]}}, _p01}),
    .C({{5{_p02[31]}}, _p02}),
    .S(csa_s0_A_sum),
    .Cout(csa_s0_A_carry)
);

logic [36:0] csa_s0_B_sum;
logic [37:0] csa_s0_B_carry;
bit37_csa u_csa_s0_B (
    .A({{5{_p03[31]}}, _p03}),
    .B({{5{_p04[31]}}, _p04}),
    .C({{5{_p05[31]}}, _p05}),
    .S(csa_s0_B_sum),
    .Cout(csa_s0_B_carry)
);

logic [36:0] csa_s0_C_sum;
logic [37:0] csa_s0_C_carry;
bit37_csa u_csa_s0_C (
    .A({{5{_p06[31]}}, _p06}),
    .B({{5{_p07[31]}}, _p07}),
    .C({{5{_p08[31]}}, _p08}),
    .S(csa_s0_C_sum),
    .Cout(csa_s0_C_carry)
);

logic [36:0] csa_s0_D_sum;
logic [37:0] csa_s0_D_carry;
bit37_csa u_csa_s0_D (
    .A({{5{_p09[31]}}, _p09}),
    .B({{5{_p10[31]}}, _p10}),
    .C({{5{_p11[31]}}, _p11}),
    .S(csa_s0_D_sum),
    .Cout(csa_s0_D_carry)
);

logic [36:0] csa_s0_E_sum;
logic [37:0] csa_s0_E_carry;
bit37_csa u_csa_s0_E (
    .A({{5{_p12[31]}}, _p12}),
    .B({{5{_p13[31]}}, _p13}),
    .C({{5{_p14[31]}}, _p14}),
    .S(csa_s0_E_sum),
    .Cout(csa_s0_E_carry)
);

logic [36:0] csa_s0_F_sum;
logic [37:0] csa_s0_F_carry;
bit37_csa u_csa_s0_F (
    .A(csa_s0_A_sum),
    .B({csa_s0_A_carry[35:0], 1'b0}),
    .C(csa_s0_B_sum),
    .S(csa_s0_F_sum),
    .Cout(csa_s0_F_carry)
);

logic [36:0] csa_s0_G_sum;
logic [37:0] csa_s0_G_carry;
bit37_csa u_csa_s0_G (
    .A({csa_s0_B_carry[35:0], 1'b0}),
    .B(csa_s0_C_sum),
    .C({csa_s0_C_carry[35:0], 1'b0}),
    .S(csa_s0_G_sum),
    .Cout(csa_s0_G_carry)
);

logic [36:0] csa_s0_H_sum;
logic [37:0] csa_s0_H_carry;
bit37_csa u_csa_s0_H (
    .A(csa_s0_D_sum),
    .B({csa_s0_D_carry[35:0], 1'b0}),
    .C(csa_s0_E_sum),
    .S(csa_s0_H_sum),
    .Cout(csa_s0_H_carry)
);

logic [265:0] reg_s0_d;
logic [265:0] reg_s0_q;
bit266_reg u_reg_s0 (
    .CLK,
    .RST_N,
    .D(reg_s0_d),
    .Q(reg_s0_q)
);


logic [36:0] csa_s0_I_sum;
logic [37:0] csa_s0_I_carry;
bit37_csa u_csa_s0_I (
    .A({{4{reg_s0_q[265]}}, reg_s0_q[265:233]}),
    .B({{2{reg_s0_q[232]}}, reg_s0_q[232:199], 1'b0}),
    .C({{4{reg_s0_q[198]}}, reg_s0_q[198:166]}),
    .S(csa_s0_I_sum),
    .Cout(csa_s0_I_carry)
);

logic [36:0] csa_s0_J_sum;
logic [37:0] csa_s0_J_carry;
bit37_csa u_csa_s0_J (
    .A({{2{reg_s0_q[165]}}, reg_s0_q[165:132], 1'b0}),
    .B({{4{reg_s0_q[131]}}, reg_s0_q[131:99]}),
    .C({{2{reg_s0_q[98]}}, reg_s0_q[98:65], 1'b0}),
    .S(csa_s0_J_sum),
    .Cout(csa_s0_J_carry)
);

logic [36:0] csa_s0_K_sum;
logic [37:0] csa_s0_K_carry;
bit37_csa u_csa_s0_K (
    .A(csa_s0_I_sum),
    .B(csa_s0_I_carry[36:0]),
    .C(csa_s0_J_sum),
    .S(csa_s0_K_sum),
    .Cout(csa_s0_K_carry)
);

logic [36:0] csa_s0_L_sum;
logic [37:0] csa_s0_L_carry;
bit37_csa u_csa_s0_L (
    .A(csa_s0_J_carry[36:0]),
    .B({{3{reg_s0_q[64]}}, reg_s0_q[64:32], 1'b0}),
    .C({{5{reg_s0_q[31]}}, reg_s0_q[31:0]}),
    .S(csa_s0_L_sum),
    .Cout(csa_s0_L_carry)
);

logic [141:0] reg_s1_d;
logic [141:0] reg_s1_q;
bit142_reg u_reg_s1 (
    .CLK,
    .RST_N,
    .D(reg_s1_d),
    .Q(reg_s1_q)
);

logic [36:0] csa_s0_M_sum;
logic [37:0] csa_s0_M_carry;
bit37_csa u_csa_s0_M (
    .A({{2{reg_s1_q[141]}}, reg_s1_q[141:107]}),
    .B({reg_s1_q[106:71], 1'b0}),
    .C({{2{reg_s1_q[70]}}, reg_s1_q[70:36]}),
    .S(csa_s0_M_sum),
    .Cout(csa_s0_M_carry)
);

logic [36:0] csa_s0_N_sum;
logic [37:0] csa_s0_N_carry;
bit37_csa u_csa_s0_N (
    .A(csa_s0_M_sum),
    .B(csa_s0_M_carry[36:0]),
    .C({reg_s1_q[35:0], 1'b0}),
    .S(csa_s0_N_sum),
    .Cout(csa_s0_N_carry)
);

logic [38:0] cla_final_sum;
bit38_cla u_cla_final (
    .A({csa_s0_N_sum[36], csa_s0_N_sum}),
    .B(csa_s0_N_carry),
    .C(38'b0),
    .S(cla_final_sum)
);

logic [31:0] reg_final_d;
bit32_reg u_reg_final (
    .CLK,
    .RST_N,
    .D(reg_final_d),
    .Q(P)
);

always @(*) begin
    __p00 = (B[00]) ? A : 16'b0;
    __p01 = (B[01]) ? A : 16'b0;
    __p02 = (B[02]) ? A : 16'b0;
    __p03 = (B[03]) ? A : 16'b0;
    __p04 = (B[04]) ? A : 16'b0;
    __p05 = (B[05]) ? A : 16'b0;
    __p06 = (B[06]) ? A : 16'b0;
    __p07 = (B[07]) ? A : 16'b0;
    __p08 = (B[08]) ? A : 16'b0;
    __p09 = (B[09]) ? A : 16'b0;
    __p10 = (B[10]) ? A : 16'b0;
    __p11 = (B[11]) ? A : 16'b0;
    __p12 = (B[12]) ? A : 16'b0;
    __p13 = (B[13]) ? A : 16'b0;
    __p14 = (B[14]) ? A : 16'b0;
    __p15 = (B[15]) ? 0 - {A[15], A} : 17'b0;

    _p00 = {{16{__p00[15]}}, __p00};
    _p01 = {{15{__p01[15]}}, __p01, 01'b0};
    _p02 = {{14{__p02[15]}}, __p02, 02'b0};
    _p03 = {{13{__p03[15]}}, __p03, 03'b0};
    _p04 = {{12{__p04[15]}}, __p04, 04'b0};
    _p05 = {{11{__p05[15]}}, __p05, 05'b0};
    _p06 = {{10{__p06[15]}}, __p06, 06'b0};
    _p07 = {{09{__p07[15]}}, __p07, 07'b0};
    _p08 = {{08{__p08[15]}}, __p08, 08'b0};
    _p09 = {{07{__p09[15]}}, __p09, 09'b0};
    _p10 = {{06{__p10[15]}}, __p10, 10'b0};
    _p11 = {{05{__p11[15]}}, __p11, 11'b0};
    _p12 = {{04{__p12[15]}}, __p12, 12'b0};
    _p13 = {{03{__p13[15]}}, __p13, 13'b0};
    _p14 = {{02{__p14[15]}}, __p14, 14'b0};
    _p15 = {__p15, 15'b0};

    reg_s0_d = {
        csa_s0_F_sum[32:0], csa_s0_F_carry[33:0],
        csa_s0_G_sum[32:0], csa_s0_G_carry[33:0],
        csa_s0_H_sum[32:0], csa_s0_H_carry[33:0],
        csa_s0_E_carry[32:0],
        _p15
    };

    reg_s1_d = {
        csa_s0_K_sum[34:0],
        csa_s0_K_carry[35:0],
        csa_s0_L_sum[34:0],
        csa_s0_L_carry[35:0]
    };

    reg_final_d = {cla_final_sum[31:0]};
end

endmodule
