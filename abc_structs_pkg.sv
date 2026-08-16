package abc_structs_pkg;

typedef struct packed {
    logic [36:0] sum;
    logic [37:0] carry;
} bit37_csa_out_t;

typedef struct packed {
    logic [38:0] sum;
    logic [39:0] carry;
} bit39_csa_out_t;

typedef struct packed {
    bit37_csa_out_t f_out;
    bit37_csa_out_t g_out;
    bit37_csa_out_t h_out;
    logic [37:0] e_carry;
    logic [31:0] _p15;
} bit295_reg_t;

typedef struct packed {
    bit37_csa_out_t k_out;
    bit37_csa_out_t l_out;
} bit150_reg_t;

typedef struct packed {
    bit39_csa_out_t f_out;
    bit39_csa_out_t g_out;
    bit39_csa_out_t h_out;
    logic [39:0] e_carry;
    logic [33:0] _p15;
} bit311_reg_t;

typedef struct packed {
    bit39_csa_out_t k_out;
    bit39_csa_out_t l_out;
} bit158_reg_t;

endpackage : abc_structs_pkg
