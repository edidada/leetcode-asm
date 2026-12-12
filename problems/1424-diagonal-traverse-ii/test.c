#include "test_util.h"

int *findDiagonalOrder(int **nums, int numsSize, int *numsColSize, int *returnSize);

int main(void)
{
    int r0[] = {1, 2, 3}, r1[] = {4, 5, 6}, r2[] = {7, 8, 9};
    int *g1[] = {r0, r1, r2};
    int c1[] = {3, 3, 3};
    int sz = 0;
    int *o1 = findDiagonalOrder(g1, 3, c1, &sz);
    int e1[] = {1, 4, 2, 7, 5, 3, 8, 6, 9};
    CHECK_EQ_INT(sz, 9);
    CHECK_INT_ARRAY(o1, e1, 9);

    int a0[] = {1, 2, 3, 4, 5}, a1[] = {6, 7}, a2[] = {8}, a3[] = {9, 10, 11},
        a4[] = {12, 13, 14, 15, 16};
    int *g2[] = {a0, a1, a2, a3, a4};
    int c2[] = {5, 2, 1, 3, 5};
    int *o2 = findDiagonalOrder(g2, 5, c2, &sz);
    int e2[] = {1, 6, 2, 8, 7, 3, 9, 4, 12, 10, 5, 13, 11, 14, 15, 16};
    CHECK_EQ_INT(sz, 16);
    CHECK_INT_ARRAY(o2, e2, 16);

    int b0[] = {5};
    int *g3[] = {b0};
    int c3[] = {1};
    int *o3 = findDiagonalOrder(g3, 1, c3, &sz);
    CHECK_EQ_INT(sz, 1);
    CHECK_EQ_INT(o3[0], 5);

    puts("1424. Diagonal Traverse II: OK");
    return 0;
}
