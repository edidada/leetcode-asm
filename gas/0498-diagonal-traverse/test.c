#include "test_util.h"

int *findDiagonalOrder(int **mat, int matSize, int *matColSize, int *returnSize);

int main(void)
{
    {
        int r0[] = {1, 2, 3};
        int r1[] = {4, 5, 6};
        int r2[] = {7, 8, 9};
        int *m[] = {r0, r1, r2};
        int c[] = {3, 3, 3};
        int n = 0;
        int *r = findDiagonalOrder(m, 3, c, &n);
        CHECK_EQ_INT(n, 9);
        int expect[] = {1, 2, 4, 7, 5, 3, 6, 8, 9}; CHECK_INT_ARRAY(r, expect, 9);
        free(r);
    }
    {
        int r0[] = {1, 2};
        int r1[] = {3, 4};
        int *m[] = {r0, r1};
        int c[] = {2, 2};
        int n = 0;
        int *r = findDiagonalOrder(m, 2, c, &n);
        CHECK_EQ_INT(n, 4);
        int expect[] = {1, 2, 3, 4}; CHECK_INT_ARRAY(r, expect, 4);
        free(r);
    }
    {
        int r0[] = {1};
        int *m[] = {r0};
        int c[] = {1};
        int n = 0;
        int *r = findDiagonalOrder(m, 1, c, &n);
        CHECK_EQ_INT(n, 1);
        int expect[] = {1}; CHECK_INT_ARRAY(r, expect, 1);
        free(r);
    }

    puts("498. Diagonal Traverse: OK");
    return 0;
}