#include <stdio.h>
#include <stdbool.h>
#include "test_util.h"

int findMinMoves(int *machines, int machinesSize);

static void ck(const int *a, int n, int want)
{
    int buf[64];
    for (int i = 0; i < n; i++) {
        buf[i] = a[i];
    }
    CHECK_EQ_INT(findMinMoves(buf, n), want);
}

int main(void)
{
    int a[] = {1, 0, 5};
    int b[] = {0, 2, 0};
    int c[] = {0, 3, 0};
    int d[] = {4, 0, 0, 4};
    int e[] = {0, 0, 11, 5};
    ck(a, 3, 3);
    ck(b, 3, -1);
    ck(c, 3, 2);
    ck(d, 4, 2);
    ck(e, 4, 8);
    puts("517. Super Washing Machines: OK");
    return 0;
}