#include <stdio.h>
#include <stdint.h>

#define N 100000000

static uint32_t next_value(uint32_t x) {
    x ^= x << 13;
    x ^= x >> 17;
    x ^= x << 5;
    return x;
}

int classify(uint32_t x) {
    int score = 0;

    if (x & 0x00000001u)
        score += 3;
    else
        score += 11;

    if (x & 0x00000004u)
        score += 5;
    else
        score += 13;

    if (x & 0x00000010u)
        score += 7;
    else
        score += 17;

    if (x & 0x00000040u)
        score += 19;
    else
        score += 23;

    if (x & 0x00000100u)
        score += 29;
    else
        score += 31;

    if (x & 0x00000400u)
        score += 37;
    else
        score += 41;

    if (x & 0x00001000u)
        score += 43;
    else
        score += 47;

    if (x & 0x00004000u)
        score += 53;
    else
        score += 59;

    return score;
}

int main() {
    uint32_t state = 0x12345678u;
    uint64_t sum = 0;

    for (long i = 0; i < N; ++i) {
        state = next_value(state);
        sum += (uint32_t)classify(state);
    }

    printf("%llu\n", (unsigned long long)(sum + state));
}
