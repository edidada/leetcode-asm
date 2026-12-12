#include "test_util.h"

int numPairsDivisibleBy60(int *time, int timeSize);

static int brute(int *a, int n)
{
    int c = 0;
    for (int i = 0; i < n; ++i)
        for (int j = i + 1; j < n; ++j)
            if ((a[i] + a[j]) % 60 == 0)
                ++c;
    return c;
}

static void run(int *a, int n)
{
    CHECK_EQ_INT(numPairsDivisibleBy60(a, n), brute(a, n));
}

int main(void)
{
    int a[6] = {30, 20, 150, 100, 40, 40};
    run(a, 6);
    int b[3] = {60, 60, 60};
    run(b, 3);
    int c[1] = {1};
    run(c, 1);
    int d[2] = {1, 59};
    run(d, 2);
    int e[7] = {418, 204, 77, 278, 239, 457, 284};
    run(e, 7);
    puts("1010. Pairs of Songs With Total Durations Divisible by 60: OK");
    return 0;
}