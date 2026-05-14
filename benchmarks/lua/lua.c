#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

#define N_ITERS     5000000
#define PROGRAM_LEN 128
#define N_REGS      8

typedef enum {
    OP_LOAD,  /* r[dst] = imm */
    OP_MOV,   /* r[dst] = r[src1] */
    OP_ADD,   /* r[dst] = r[src1] + r[src2] */
    OP_SUB,   /* r[dst] = r[src1] - r[src2] */
    OP_MUL,   /* r[dst] = r[src1] * r[src2] */
    OP_DIV,   /* r[dst] = r[src2] ? r[src1] / r[src2] : 0 */
    OP_MOD,   /* r[dst] = r[src2] ? r[src1] % r[src2] : 0 */
    OP_AND,   /* r[dst] = r[src1] & r[src2] */
    OP_OR,    /* r[dst] = r[src1] | r[src2] */
    OP_XOR,   /* r[dst] = r[src1] ^ r[src2] */
    OP_SHL,   /* r[dst] = r[src1] << (r[src2] & 31) */
    OP_SHR,   /* r[dst] = r[src1] >> (r[src2] & 31) */
    OP_LT,    /* r[dst] = r[src1] < r[src2] */
    OP_LE,    /* r[dst] = r[src1] <= r[src2] */
    OP_EQ,    /* r[dst] = r[src1] == r[src2] */
    OP_NE,    /* r[dst] = r[src1] != r[src2] */
    OP_NOT,   /* r[dst] = !r[src1] */
    OP_NEG,   /* r[dst] = -r[src1] */
    OP_ABS,   /* r[dst] = r[src1] < 0 ? -r[src1] : r[src1] */
    OP_MIN,   /* r[dst] = r[src1] < r[src2] ? r[src1] : r[src2] */
    OP_MAX,   /* r[dst] = r[src1] > r[src2] ? r[src1] : r[src2] */
    OP_INC,   /* r[dst] = r[src1] + 1 */
    OP_DEC,   /* r[dst] = r[src1] - 1 */
    OP_NOP,   /* no-op */
    OP_COUNT
} Opcode;

typedef struct {
    uint8_t op;
    uint8_t dst;
    uint8_t src1;
    uint8_t src2;
    int32_t imm;
} Instr;

static Instr program[PROGRAM_LEN];

static void build_program(void) {
    srand(0);
    for (int i = 0; i < PROGRAM_LEN; i++) {
        program[i].op   = (uint8_t)(rand() % OP_COUNT);
        program[i].dst  = (uint8_t)(rand() % N_REGS);
        program[i].src1 = (uint8_t)(rand() % N_REGS);
        program[i].src2 = (uint8_t)(rand() % N_REGS);
        program[i].imm  = rand() % 64 + 1;
    }
}

static int64_t dispatch(int64_t *regs, const Instr *ins) {
    if (ins->op == OP_LOAD) {
        regs[ins->dst] = ins->imm;
    } else if (ins->op == OP_MOV) {
        regs[ins->dst] = regs[ins->src1];
    } else if (ins->op == OP_ADD) {
        regs[ins->dst] = regs[ins->src1] + regs[ins->src2];
    } else if (ins->op == OP_SUB) {
        regs[ins->dst] = regs[ins->src1] - regs[ins->src2];
    } else if (ins->op == OP_MUL) {
        regs[ins->dst] = regs[ins->src1] * regs[ins->src2];
    } else if (ins->op == OP_DIV) {
        regs[ins->dst] = regs[ins->src2] ? regs[ins->src1] / regs[ins->src2] : 0;
    } else if (ins->op == OP_MOD) {
        regs[ins->dst] = regs[ins->src2] ? regs[ins->src1] % regs[ins->src2] : 0;
    } else if (ins->op == OP_AND) {
        regs[ins->dst] = regs[ins->src1] & regs[ins->src2];
    } else if (ins->op == OP_OR) {
        regs[ins->dst] = regs[ins->src1] | regs[ins->src2];
    } else if (ins->op == OP_XOR) {
        regs[ins->dst] = regs[ins->src1] ^ regs[ins->src2];
    } else if (ins->op == OP_SHL) {
        regs[ins->dst] = regs[ins->src1] << (regs[ins->src2] & 31);
    } else if (ins->op == OP_SHR) {
        regs[ins->dst] = regs[ins->src1] >> (regs[ins->src2] & 31);
    } else if (ins->op == OP_LT) {
        regs[ins->dst] = regs[ins->src1] < regs[ins->src2];
    } else if (ins->op == OP_LE) {
        regs[ins->dst] = regs[ins->src1] <= regs[ins->src2];
    } else if (ins->op == OP_EQ) {
        regs[ins->dst] = regs[ins->src1] == regs[ins->src2];
    } else if (ins->op == OP_NE) {
        regs[ins->dst] = regs[ins->src1] != regs[ins->src2];
    } else if (ins->op == OP_NOT) {
        regs[ins->dst] = !regs[ins->src1];
    } else if (ins->op == OP_NEG) {
        regs[ins->dst] = -regs[ins->src1];
    } else if (ins->op == OP_ABS) {
        regs[ins->dst] = regs[ins->src1] < 0 ? -regs[ins->src1] : regs[ins->src1];
    } else if (ins->op == OP_MIN) {
        regs[ins->dst] = regs[ins->src1] < regs[ins->src2] ? regs[ins->src1] : regs[ins->src2];
    } else if (ins->op == OP_MAX) {
        regs[ins->dst] = regs[ins->src1] > regs[ins->src2] ? regs[ins->src1] : regs[ins->src2];
    } else if (ins->op == OP_INC) {
        regs[ins->dst] = regs[ins->src1] + 1;
    } else if (ins->op == OP_DEC) {
        regs[ins->dst] = regs[ins->src1] - 1;
    }
    return regs[ins->dst];
}

static int64_t run_program(void) {
    int64_t regs[N_REGS] = {0};
    int64_t checksum = 0;

    for (int iter = 0; iter < N_ITERS; iter++) {
        for (int pc = 0; pc < PROGRAM_LEN; pc++) {
            checksum += dispatch(regs, &program[pc]);
        }
    }

    return checksum;
}

int main(void) {
    build_program();
    printf("%lld\n", (long long)run_program());
    return 0;
}
