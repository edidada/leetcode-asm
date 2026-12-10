#include "test_util.h"

int *powerfulIntegers(int x, int y, int bound, int *returnSize);

static int has(int *a, int n, int v)
{
    for (int i = 0; i < n; i++)
        if (a[i] == v) return 1;
    return 0;
}

int main(void)
{
    int n = 0;
    int *r = powerfulIntegers(2, 3, 10, &n);
    CHECK_EQ_INT(n, 7);
    int e1[] = {2, 3, 4, 5, 7, 9, 10};
    for (int i = 0; i < 7; i++) CHECK_EQ_INT(has(r, n, e1[i]), 1);

    int *r2 = powerfulIntegers(3, 5, 15, &n);
    CHECK_EQ_INT(n, 6);
    int e2[] = {2, 4, 6, 8, 10, 14};
    for (int i = 0; i < 6; i++) CHECK_EQ_INT(has(r2, n, e2[i]), 1);

    int *r3 = powerfulIntegers(2, 1, 10, &n);
    CHECK_EQ_INT(n, 4);
    int e3[] = {2, 3, 5, 9};
    for (int i = 0; i < 4; i++) CHECK_EQ_INT(has(r3, n, e3[i]), 1);
    puts("970. Powerful Integers: OK");
    return 0;
}