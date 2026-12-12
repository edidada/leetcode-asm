#include "test_util.h"

int minFallingPathSum(int **matrix, int matrixSize, int *matrixColSize);

int main(void)
{
    int a0[3] = {2, 1, 3}, a1[3] = {6, 5, 4}, a2[3] = {7, 8, 9};
    int *m1[3] = {a0, a1, a2};
    int cs[1] = {3};
    CHECK_EQ_INT(minFallingPathSum(m1, 3, cs), 13);
    int b0[2] = {-19, 57}, b1[2] = {-40, -5};
    int *m2[2] = {b0, b1};
    int cs2[1] = {2};
    CHECK_EQ_INT(minFallingPathSum(m2, 2, cs2), -59);
    puts("931. Minimum Falling Path Sum: OK");
    return 0;
}