package abc_structs_pkg;

typedef struct packed {
    logic [36:0] sum;
    logic [37:0] carry;
} csa_out_t;

typedef struct packed {
    csa_out_t f_out;
    csa_out_t g_out;
    csa_out_t h_out;
    logic [37:0] e_carry;
    logic [31:0] _p15;
} bit295_reg_t;

typedef struct packed {
    csa_out_t k_out;
    csa_out_t l_out;
} bit150_reg_t;

endpackage : abc_structs_pkg
