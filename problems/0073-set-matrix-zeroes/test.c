#include "test_util.h"

void setZeroes(int **matrix, int m, int n);

static void check(int **g, int rows, int cols, int *expect)
{
    setZeroes(g, rows, cols);
    for (int i = 0; i < rows; ++i) {
        for (int j = 0; j < cols; ++j) {
            CHECK_EQ_INT(g[i][j], expect[i * cols + j]);
        }
    }
}

int main(void)
{
    int a0[] = {1, 1, 1};
    int a1[] = {1, 0, 1};
    int a2[] = {1, 1, 1};
    int *g1[] = {a0, a1, a2};
    int e1[] = {1, 0, 1, 0, 0, 0, 1, 0, 1};
    check(g1, 3, 3, e1);

    int b0[] = {0, 1, 2, 0};
    int b1[] = {3, 4, 5, 2};
    int b2[] = {1, 3, 1, 5};
    int *g2[] = {b0, b1, b2};
    int e2[] = {0, 0, 0, 0, 0, 4, 5, 0, 0, 3, 1, 0};
    check(g2, 3, 4, e2);

    int c0[] = {1};
    int *g3[] = {c0};
    int e3[] = {1};
    check(g3, 1, 1, e3);

    int d0[] = {0};
    int *g4[] = {d0};
    int e4[] = {0};
    check(g4, 1, 1, e4);

    puts("73. Set Matrix Zeroes: OK");
    return 0;
}
