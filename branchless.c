#include <stdio.h>
#include <stdlib.h>
#include <time.h>

#define N 100000000

int classify(int x) {

    int r = 1;
    r += (x >= 200);
    r += (x >= 400);
    r += (x >= 600);
    r += (x >= 800);

    return r;
}

int main() {

    int sum = 0;

    srand(0);

    for (long i = 0; i < N; i++) {
        int x = rand() % 1000;
        sum += classify(x);
    }

    printf("%d\n", sum);
}