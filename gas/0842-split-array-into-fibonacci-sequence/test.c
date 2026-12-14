#include <stdio.h>
#include <stdlib.h>
#include "leetcode.h"
#include "test_util.h"

static int check(int *r, int n, int *exp, int m)
{
    if (n != m) return 0;
    for (int i = 0; i < m; i++) if (r[i] != exp[i]) return 0;
    return 1;
}

int main(void)
{
    int n = 0;
    int *r1 = splitIntoFibonacci("123456579", &n);
    int e1[] = {123, 456, 579};
    CHECK(check(r1, n, e1, 3));

    int *r2 = splitIntoFibonacci("11235813", &n);
    int e2[] = {1, 1, 2, 3, 5, 8, 13};
    CHECK(check(r2, n, e2, 7));

    int *r3 = splitIntoFibonacci("12122436", &n);
    int e3[] = {12, 12, 24, 36};
    CHECK(check(r3, n, e3, 4));

    int *r4 = splitIntoFibonacci("0123", &n);
    CHECK_EQ_INT(n, 0);

    int *r5 = splitIntoFibonacci("112358130", &n);
    CHECK_EQ_INT(n, 0);
    puts("842. Split Array Into Fibonacci Sequence: OK");
    return 0;
}