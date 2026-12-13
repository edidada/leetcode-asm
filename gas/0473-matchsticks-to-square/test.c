#include <stdio.h>
#include <stdbool.h>
#include "test_util.h"

bool makesquare(int *matchsticks, int matchsticksSize);

static void ck(const int *a, int n, bool want)
{
    int buf[32];
    for (int i = 0; i < n; i++) {
        buf[i] = a[i];
    }
    CHECK_EQ_INT(makesquare(buf, n) ? 1 : 0, want ? 1 : 0);
}

int main(void)
{
    int a[] = {1, 1, 2, 2, 2};
    int b[] = {3, 3, 3, 3, 4};
    int c[] = {1, 1, 1, 1};
    int d[] = {5, 5, 5, 5, 4, 4, 4, 4, 3, 3, 3, 3};
    ck(a, 5, true);
    ck(b, 5, false);
    ck(c, 4, true);
    ck(d, 12, true);
    puts("473. Matchsticks to Square: OK");
    return 0;
}