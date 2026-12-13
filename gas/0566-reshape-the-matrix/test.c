#include "test_util.h"

int **reshapeMatrix(int **nums, int numsSize, int *numsColSize, int r, int c,
                    int *returnSize, int **returnColumnSizes);

static int *mkrow(int *v, int n) { return v; }

int main(void)
{
    {
        int r0[] = {1, 2};
        int r1[] = {3, 4};
        int *m[] = {r0, r1};
        int cs = 2, rs = 0, *rcs = NULL;
        int **out = reshapeMatrix(m, 2, &cs, 1, 4, &rs, &rcs);
        CHECK_EQ_INT(rs, 1);
        CHECK_EQ_INT(rcs[0], 4);
        int exp[] = {1, 2, 3, 4};
        CHECK_INT_ARRAY(out[0], exp, 4);
    }
    {
        int r0[] = {1, 2};
        int r1[] = {3, 4};
        int *m[] = {r0, r1};
        int cs = 2, rs = 0, *rcs = NULL;
        int **out = reshapeMatrix(m, 2, &cs, 2, 4, &rs, &rcs);
        CHECK_EQ_INT(rs, 0);
        CHECK_EQ_INT(out == NULL, 1);
    }
    {
        int r0[] = {1, 2};
        int r1[] = {3, 4};
        int *m[] = {r0, r1};
        int cs = 2, rs = 0, *rcs = NULL;
        int **out = reshapeMatrix(m, 2, &cs, 4, 1, &rs, &rcs);
        CHECK_EQ_INT(rs, 4);
        int e0 = 1, e1 = 2, e2 = 3, e3 = 4;
        CHECK_EQ_INT(out[0][0], e0);
        CHECK_EQ_INT(out[1][0], e1);
        CHECK_EQ_INT(out[2][0], e2);
        CHECK_EQ_INT(out[3][0], e3);
    }

    puts("566. Reshape the Matrix: OK");
    return 0;
}