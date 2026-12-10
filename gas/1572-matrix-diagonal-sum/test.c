#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int diagonalSum(int **mat, int matSize, int *matColSize);

static void check_case(int **mat, int n, int expected)
{
    int col_size[4] = {n, n, n, n};
    CHECK_EQ_INT(diagonalSum(mat, n, col_size), expected);
}

int main(void)
{
    int r1[] = {1, 2, 3};
    int r2[] = {4, 5, 6};
    int r3[] = {7, 8, 9};
    int *m1[] = {r1, r2, r3};
    check_case(m1, 3, 25);

    int q1[] = {1, 1, 1, 1};
    int q2[] = {1, 1, 1, 1};
    int q3[] = {1, 1, 1, 1};
    int q4[] = {1, 1, 1, 1};
    int *m2[] = {q1, q2, q3, q4};
    check_case(m2, 4, 8);

    int s1[] = {5};
    int *m3[] = {s1};
    check_case(m3, 1, 5);

    int t1[] = {1, 2};
    int t2[] = {3, 4};
    int *m4[] = {t1, t2};
    check_case(m4, 2, 10);

    int z1[] = {7, 0, 0};
    int z2[] = {0, 7, 0};
    int z3[] = {0, 0, 7};
    int *m5[] = {z1, z2, z3};
    check_case(m5, 3, 21);

    int u1[] = {0, 0, 0, 5};
    int u2[] = {0, 0, 5, 0};
    int u3[] = {0, 5, 0, 0};
    int u4[] = {5, 0, 0, 0};
    int *m6[] = {u1, u2, u3, u4};
    check_case(m6, 4, 20);

    puts("1572. Matrix Diagonal Sum: OK");
    return 0;
}
