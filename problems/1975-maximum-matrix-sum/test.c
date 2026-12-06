#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long maxMatrixSum(int **matrix, int matrixSize, int *matrixColSize);

int main(void)
{
    int r1[] = {1, -1};
    int r2[] = {-1, 1};
    int *m1[] = {r1, r2};
    int c1[] = {2, 2};
    CHECK_EQ_INT(maxMatrixSum(m1, 2, c1), 4);

    int r3[] = {1, 2, 3};
    int r4[] = {-1, -2, -3};
    int r5[] = {1, 2, 3};
    int *m2[] = {r3, r4, r5};
    int c2[] = {3, 3, 3};
    CHECK_EQ_INT(maxMatrixSum(m2, 3, c2), 16);

    int r6[] = {-1};
    int *m3[] = {r6};
    int c3[] = {1};
    CHECK_EQ_INT(maxMatrixSum(m3, 1, c3), -1);

    int r7[] = {1000000000, 1000000000};
    int r8[] = {1000000000, -1000000000};
    int *m4[] = {r7, r8};
    int c4[] = {2, 2};
    CHECK_EQ_INT(maxMatrixSum(m4, 2, c4), 2000000000LL);

    puts("1975. Maximum Matrix Sum: OK");
    return 0;
}
