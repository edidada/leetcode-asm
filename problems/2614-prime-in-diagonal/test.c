#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int diagonalPrime(int **nums, int numsSize, int *numsColSize);

static void check_case(int **nums, int n, int expected)
{
    int col_size[64];
    for (int i = 0; i < n; ++i)
        col_size[i] = n;
    CHECK_EQ_INT(diagonalPrime(nums, n, col_size), expected);
}

int main(void)
{
    int a1[] = {1, 2, 3};
    int a2[] = {5, 6, 7};
    int a3[] = {9, 10, 11};
    int *m1[] = {a1, a2, a3};
    check_case(m1, 3, 11);

    int b1[] = {1, 2, 3};
    int b2[] = {5, 17, 7};
    int b3[] = {9, 11, 10};
    int *m2[] = {b1, b2, b3};
    check_case(m2, 3, 17);

    int c1[] = {1, 1, 1};
    int c2[] = {1, 1, 1};
    int c3[] = {1, 1, 1};
    int *m3[] = {c1, c2, c3};
    check_case(m3, 3, 0);

    int d1[] = {2, 2, 2};
    int d2[] = {2, 2, 2};
    int d3[] = {2, 2, 2};
    int *m4[] = {d1, d2, d3};
    check_case(m4, 3, 2);

    int e1[] = {11, 2, 3};
    int e2[] = {5, 13, 7};
    int e3[] = {9, 10, 17};
    int *m5[] = {e1, e2, e3};
    check_case(m5, 3, 17);

    int f1[] = {4};
    int *m6[] = {f1};
    check_case(m6, 1, 0);

    puts("2614. Prime In Diagonal: OK");
    return 0;
}
