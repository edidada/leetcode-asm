#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numSpecial(int **mat, int matSize, int *matColSize);

static void check_case(int **mat, int rows, int cols, int expected)
{
    int col_size[4] = {cols, cols, cols, cols};
    CHECK_EQ_INT(numSpecial(mat, rows, col_size), expected);
}

int main(void)
{
    int a1[] = {1, 0, 0};
    int a2[] = {0, 0, 1};
    int a3[] = {1, 0, 0};
    int *m1[] = {a1, a2, a3};
    check_case(m1, 3, 3, 1);

    int b1[] = {1, 0, 0};
    int b2[] = {0, 1, 0};
    int b3[] = {0, 0, 1};
    int *m2[] = {b1, b2, b3};
    check_case(m2, 3, 3, 3);

    int c1[] = {0, 0, 0, 1};
    int c2[] = {1, 0, 0, 0};
    int c3[] = {0, 1, 1, 0};
    int c4[] = {0, 0, 0, 0};
    int *m3[] = {c1, c2, c3, c4};
    check_case(m3, 4, 4, 2);

    int d1[] = {1};
    int *m4[] = {d1};
    check_case(m4, 1, 1, 1);

    int e1[] = {0, 0};
    int e2[] = {0, 0};
    int *m5[] = {e1, e2};
    check_case(m5, 2, 2, 0);

    int f1[] = {1, 0};
    int f2[] = {1, 0};
    int *m6[] = {f1, f2};
    check_case(m6, 2, 2, 0);

    puts("1582. Special Positions in a Binary Matrix: OK");
    return 0;
}
