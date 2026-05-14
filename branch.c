#include <stdio.h>
#include <stdlib.h>
#include <time.h>

#define N 100000000

int classify(int x) {
    if (x < 200)
        return 1;
    else if (x < 400)
        return 2;
    else if (x < 600)
        return 3;
    else if (x < 800)
        return 4;
    else
        return 5;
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