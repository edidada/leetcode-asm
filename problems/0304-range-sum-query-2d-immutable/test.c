#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int r0[] = {3, 0, 1, 4, 2};
    int r1[] = {5, 6, 3, 2, 1};
    int r2[] = {1, 2, 0, 1, 5};
    int r3[] = {4, 1, 0, 1, 7};
    int r4[] = {1, 0, 3, 0, 5};
    int *m[] = {r0, r1, r2, r3, r4};
    int cs[] = {5, 5, 5, 5, 5};
    NumMatrix *nm = numMatrixCreate(m, 5, cs);
    CHECK_EQ_INT(numMatrixSumRegion(nm, 2, 1, 4, 3), 8);
    CHECK_EQ_INT(numMatrixSumRegion(nm, 1, 1, 2, 2), 11);
    CHECK_EQ_INT(numMatrixSumRegion(nm, 1, 2, 2, 4), 12);
    CHECK_EQ_INT(numMatrixSumRegion(nm, 0, 0, 0, 0), 3);
    CHECK_EQ_INT(numMatrixSumRegion(nm, 0, 0, 4, 4), 58);

    int a0[] = {-1, 2};
    int a1[] = {3, -4};
    int *mm[] = {a0, a1};
    int c2[] = {2, 2};
    NumMatrix *nm2 = numMatrixCreate(mm, 2, c2);
    CHECK_EQ_INT(numMatrixSumRegion(nm2, 0, 0, 1, 1), 0);
    CHECK_EQ_INT(numMatrixSumRegion(nm2, 0, 1, 1, 1), -2);
    CHECK_EQ_INT(numMatrixSumRegion(nm2, 1, 0, 1, 1), -1);

    puts("304. Range Sum Query 2D - Immutable: OK");
    return 0;
}