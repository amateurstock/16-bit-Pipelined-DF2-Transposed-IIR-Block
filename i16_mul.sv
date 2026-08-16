import abc_structs_pkg::bit37_csa_out_t;
import abc_structs_pkg::bit295_reg_t;
import abc_structs_pkg::bit150_reg_t;

module i16_mul (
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
bit37_csa_out_t A_out;
bit37_csa u_csa_s0_A (
    .A({{5{_p00[31]}}, _p00}),
    .B({{5{_p01[31]}}, _p01}),
    .C({{5{_p02[31]}}, _p02}),
    .S(A_out.sum),
    .Cout(A_out.carry)
);

bit37_csa_out_t B_out;
bit37_csa u_csa_s0_B (
    .A({{5{_p03[31]}}, _p03}),
    .B({{5{_p04[31]}}, _p04}),
    .C({{5{_p05[31]}}, _p05}),
    .S(B_out.sum),
    .Cout(B_out.carry)
);

bit37_csa_out_t C_out;
bit37_csa u_csa_s0_C (
    .A({{5{_p06[31]}}, _p06}),
    .B({{5{_p07[31]}}, _p07}),
    .C({{5{_p08[31]}}, _p08}),
    .S(C_out.sum),
    .Cout(C_out.carry)
);

bit37_csa_out_t D_out;
bit37_csa u_csa_s0_D (
    .A({{5{_p09[31]}}, _p09}),
    .B({{5{_p10[31]}}, _p10}),
    .C({{5{_p11[31]}}, _p11}),
    .S(D_out.sum),
    .Cout(D_out.carry)
);

bit37_csa_out_t E_out;
bit37_csa u_csa_s0_E (
    .A({{5{_p12[31]}}, _p12}),
    .B({{5{_p13[31]}}, _p13}),
    .C({{5{_p14[31]}}, _p14}),
    .S(E_out.sum),
    .Cout(E_out.carry)
);

bit37_csa_out_t F_out;
bit37_csa u_csa_s0_F (
    .A(A_out.sum),
    .B(A_out.carry[36:0]),
    .C(B_out.sum),
    .S(F_out.sum),
    .Cout(F_out.carry)
);

bit37_csa_out_t G_out;
bit37_csa u_csa_s0_G (
    .A(B_out.carry[36:0]),
    .B(C_out.sum),
    .C(C_out.carry[36:0]),
    .S(G_out.sum),
    .Cout(G_out.carry)
);

bit37_csa_out_t H_out;
bit37_csa u_csa_s0_H (
    .A(D_out.sum),
    .B(D_out.carry[36:0]),
    .C(E_out.sum),
    .S(H_out.sum),
    .Cout(H_out.carry)
);

bit295_reg_t reg_s0_d;
bit295_reg_t reg_s0_q;
bit295_reg u_reg_s0 (
    .CLK,
    .RST_N,
    .D(reg_s0_d),
    .Q(reg_s0_q)
);

bit37_csa_out_t I_out;
bit37_csa u_csa_s1_I (
    .A(reg_s0_q.f_out.sum[36:0]),
    .B(reg_s0_q.f_out.carry[36:0]),
    .C(reg_s0_q.g_out.sum[36:0]),
    .S(I_out.sum),
    .Cout(I_out.carry)
);

bit37_csa_out_t J_out;
bit37_csa u_csa_s1_J (
    .A(reg_s0_q.g_out.carry[36:0]),
    .B(reg_s0_q.h_out.sum[36:0]),
    .C(reg_s0_q.h_out.carry[36:0]),
    .S(J_out.sum),
    .Cout(J_out.carry)
);

bit37_csa_out_t K_out;
bit37_csa u_csa_s1_K (
    .A(I_out.sum),
    .B(I_out.carry[36:0]),
    .C(J_out.sum),
    .S(K_out.sum),
    .Cout(K_out.carry)
);

bit37_csa_out_t L_out;
bit37_csa u_csa_s1_L (
    .A(J_out.carry[36:0]),
    .B(reg_s0_q.e_carry[36:0]),
    .C({{5{reg_s0_q._p15[31]}}, reg_s0_q._p15}),
    .S(L_out.sum),
    .Cout(L_out.carry)
);

bit150_reg_t reg_s1_d;
bit150_reg_t reg_s1_q;
bit150_reg u_reg_s1 (
    .CLK,
    .RST_N,
    .D(reg_s1_d),
    .Q(reg_s1_q)
);

bit37_csa_out_t M_out;
bit37_csa u_csa_s2_M (
    .A(reg_s1_q.k_out.sum[36:0]),
    .B(reg_s1_q.k_out.carry[36:0]),
    .C(reg_s1_q.l_out.sum[36:0]),
    .S(M_out.sum),
    .Cout(M_out.carry)
);

bit37_csa_out_t N_out;
bit37_csa u_csa_s2_N (
    .A(M_out.sum),
    .B(M_out.carry[36:0]),
    .C(reg_s1_q.l_out.carry[36:0]),
    .S(N_out.sum),
    .Cout(N_out.carry)
);

logic signed [38:0] cla_final_sum;
bit38_cla u_cla_final (
    .A({{1{N_out.sum[36]}}, N_out.sum}),
    .B(N_out.carry),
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

    reg_s0_d.f_out = F_out;
    reg_s0_d.g_out = G_out;
    reg_s0_d.h_out = H_out;
    reg_s0_d.e_carry = E_out.carry;
    reg_s0_d._p15 = _p15;

    reg_s1_d.k_out = K_out;
    reg_s1_d.l_out = L_out;

    reg_final_d = cla_final_sum[31:0];
end

endmodule
