#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int matrixSum(int **nums, int numsSize, int *numsColSize);

int main(void)
{
    int r1a[] = {7, 2, 1};
    int r1b[] = {6, 4, 2};
    int r1c[] = {6, 8, 9};
    int *m1[] = {r1a, r1b, r1c};
    int c1[] = {3, 3, 3};
    CHECK_EQ_INT(matrixSum(m1, 3, c1), 23);

    int r2a[] = {1, 2};
    int r2b[] = {3, 4};
    int *m2[] = {r2a, r2b};
    int c2[] = {2, 2};
    CHECK_EQ_INT(matrixSum(m2, 2, c2), 7);

    int r3[] = {5};
    int *m3[] = {r3};
    int c3[] = {1};
    CHECK_EQ_INT(matrixSum(m3, 1, c3), 5);

    int r4a[] = {1, 1};
    int r4b[] = {1, 1};
    int *m4[] = {r4a, r4b};
    int c4[] = {2, 2};
    CHECK_EQ_INT(matrixSum(m4, 2, c4), 2);

    puts("2679. Sum in a Matrix: OK");
    return 0;
}
