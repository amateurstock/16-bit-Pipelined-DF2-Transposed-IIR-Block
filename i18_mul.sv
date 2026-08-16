import abc_structs_pkg::bit39_csa_out_t;
import abc_structs_pkg::bit311_reg_t;
import abc_structs_pkg::bit158_reg_t;

module i18_mul (
    input logic CLK,
    input logic RST_N,
    input logic [17:0] A,
    input logic [15:0] B,
    output logic [33:0] P
);

logic [17:0] __p00;
logic [17:0] __p01;
logic [17:0] __p02;
logic [17:0] __p03;
logic [17:0] __p04;
logic [17:0] __p05;
logic [17:0] __p06;
logic [17:0] __p07;
logic [17:0] __p08;
logic [17:0] __p09;
logic [17:0] __p10;
logic [17:0] __p11;
logic [17:0] __p12;
logic [17:0] __p13;
logic [17:0] __p14;
logic [18:0] __p15;

logic [33:0] _p00;
logic [33:0] _p01;
logic [33:0] _p02;
logic [33:0] _p03;
logic [33:0] _p04;
logic [33:0] _p05;
logic [33:0] _p06;
logic [33:0] _p07;
logic [33:0] _p08;
logic [33:0] _p09;
logic [33:0] _p10;
logic [33:0] _p11;
logic [33:0] _p12;
logic [33:0] _p13;
logic [33:0] _p14;
logic [33:0] _p15;

bit39_csa_out_t A_out;
bit39_csa u_csa_s0_A (
    .A({{5{_p00[33]}}, _p00}),
    .B({{5{_p01[33]}}, _p01}),
    .C({{5{_p02[33]}}, _p02}),
    .S(A_out.sum),
    .Cout(A_out.carry)
);

bit39_csa_out_t B_out;
bit39_csa u_csa_s0_B (
    .A({{5{_p03[33]}}, _p03}),
    .B({{5{_p04[33]}}, _p04}),
    .C({{5{_p05[33]}}, _p05}),
    .S(B_out.sum),
    .Cout(B_out.carry)
);

bit39_csa_out_t C_out;
bit39_csa u_csa_s0_C (
    .A({{5{_p06[33]}}, _p06}),
    .B({{5{_p07[33]}}, _p07}),
    .C({{5{_p08[33]}}, _p08}),
    .S(C_out.sum),
    .Cout(C_out.carry)
);

bit39_csa_out_t D_out;
bit39_csa u_csa_s0_D (
    .A({{5{_p09[33]}}, _p09}),
    .B({{5{_p10[33]}}, _p10}),
    .C({{5{_p11[33]}}, _p11}),
    .S(D_out.sum),
    .Cout(D_out.carry)
);

bit39_csa_out_t E_out;
bit39_csa u_csa_s0_E (
    .A({{5{_p12[33]}}, _p12}),
    .B({{5{_p13[33]}}, _p13}),
    .C({{5{_p14[33]}}, _p14}),
    .S(E_out.sum),
    .Cout(E_out.carry)
);

bit39_csa_out_t F_out;
bit39_csa u_csa_s0_F (
    .A(A_out.sum),
    .B(A_out.carry[38:0]),
    .C(B_out.sum),
    .S(F_out.sum),
    .Cout(F_out.carry)
);

bit39_csa_out_t G_out;
bit39_csa u_csa_s0_G (
    .A(B_out.carry[38:0]),
    .B(C_out.sum),
    .C(C_out.carry[38:0]),
    .S(G_out.sum),
    .Cout(G_out.carry)
);

bit39_csa_out_t H_out;
bit39_csa u_csa_s0_H (
    .A(D_out.sum),
    .B(D_out.carry[38:0]),
    .C(E_out.sum),
    .S(H_out.sum),
    .Cout(H_out.carry)
);

bit311_reg_t reg_s0_d;
bit311_reg_t reg_s0_q;
bit311_reg u_reg_s0 (
    .CLK,
    .RST_N,
    .D(reg_s0_d),
    .Q(reg_s0_q)
);

bit39_csa_out_t I_out;
bit39_csa u_csa_s1_I (
    .A(reg_s0_q.f_out.sum[38:0]),
    .B(reg_s0_q.f_out.carry[38:0]),
    .C(reg_s0_q.g_out.sum[38:0]),
    .S(I_out.sum),
    .Cout(I_out.carry)
);

bit39_csa_out_t J_out;
bit39_csa u_csa_s1_J (
    .A(reg_s0_q.g_out.carry[38:0]),
    .B(reg_s0_q.h_out.sum[38:0]),
    .C(reg_s0_q.h_out.carry[38:0]),
    .S(J_out.sum),
    .Cout(J_out.carry)
);

bit39_csa_out_t K_out;
bit39_csa u_csa_s1_K (
    .A(I_out.sum),
    .B(I_out.carry[38:0]),
    .C(J_out.sum),
    .S(K_out.sum),
    .Cout(K_out.carry)
);

bit39_csa_out_t L_out;
bit39_csa u_csa_s1_L (
    .A(J_out.carry[38:0]),
    .B(reg_s0_q.e_carry[38:0]),
    .C({{5{reg_s0_q._p15[33]}}, reg_s0_q._p15}),
    .S(L_out.sum),
    .Cout(L_out.carry)
);

bit158_reg_t reg_s1_d;
bit158_reg_t reg_s1_q;
bit158_reg u_reg_s1 (
    .CLK,
    .RST_N,
    .D(reg_s1_d),
    .Q(reg_s1_q)
);

bit39_csa_out_t M_out;
bit39_csa u_csa_s1_M (
    .A(reg_s1_q.k_out.sum[38:0]),
    .B(reg_s1_q.k_out.carry[38:0]),
    .C(reg_s1_q.l_out.sum[38:0]),
    .S(M_out.sum),
    .Cout(M_out.carry)
);

bit39_csa_out_t N_out;
bit39_csa u_csa_s1_N (
    .A(M_out.sum),
    .B(M_out.carry[38:0]),
    .C(reg_s1_q.l_out.carry[38:0]),
    .S(N_out.sum),
    .Cout(N_out.carry)
);

logic signed [40:0] cla_final_sum;
bit40_cla u_cla_final (
    .A({{1{N_out.sum[38]}}, N_out.sum}),
    .B(N_out.carry),
    .C(40'b0),
    .S(cla_final_sum)
);

logic [33:0] reg_final_d;
bit34_reg u_reg_final (
    .CLK,
    .RST_N,
    .D(reg_final_d),
    .Q(P)
);

always @(*) begin
    __p00 = (B[00]) ? A : 18'b0;
    __p01 = (B[01]) ? A : 18'b0;
    __p02 = (B[02]) ? A : 18'b0;
    __p03 = (B[03]) ? A : 18'b0;
    __p04 = (B[04]) ? A : 18'b0;
    __p05 = (B[05]) ? A : 18'b0;
    __p06 = (B[06]) ? A : 18'b0;
    __p07 = (B[07]) ? A : 18'b0;
    __p08 = (B[08]) ? A : 18'b0;
    __p09 = (B[09]) ? A : 18'b0;
    __p10 = (B[10]) ? A : 18'b0;
    __p11 = (B[11]) ? A : 18'b0;
    __p12 = (B[12]) ? A : 18'b0;
    __p13 = (B[13]) ? A : 18'b0;
    __p14 = (B[14]) ? A : 18'b0;
    __p15 = (B[15]) ? 0 - {A[17], A} : 19'b0;

    _p00 = {{16{__p00[17]}}, __p00};
    _p01 = {{15{__p01[17]}}, __p01, 01'b0};
    _p02 = {{14{__p02[17]}}, __p02, 02'b0};
    _p03 = {{13{__p03[17]}}, __p03, 03'b0};
    _p04 = {{12{__p04[17]}}, __p04, 04'b0};
    _p05 = {{11{__p05[17]}}, __p05, 05'b0};
    _p06 = {{10{__p06[17]}}, __p06, 06'b0};
    _p07 = {{09{__p07[17]}}, __p07, 07'b0};
    _p08 = {{08{__p08[17]}}, __p08, 08'b0};
    _p09 = {{07{__p09[17]}}, __p09, 09'b0};
    _p10 = {{06{__p10[17]}}, __p10, 10'b0};
    _p11 = {{05{__p11[17]}}, __p11, 11'b0};
    _p12 = {{04{__p12[17]}}, __p12, 12'b0};
    _p13 = {{03{__p13[17]}}, __p13, 13'b0};
    _p14 = {{02{__p14[17]}}, __p14, 14'b0};
    _p15 = {__p15, 15'b0};

    reg_s0_d.e_carry = E_out.carry;
    reg_s0_d.f_out = F_out;
    reg_s0_d.g_out = G_out;
    reg_s0_d.h_out = H_out;
    reg_s0_d._p15 = _p15;

    reg_s1_d.k_out = K_out;
    reg_s1_d.l_out = L_out;

    reg_final_d = cla_final_sum[33:0];
end

endmodule
