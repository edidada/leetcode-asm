#include "test_util.h"

int **highestPeak(int **isWater, int isWaterSize, int *isWaterColSize, int *returnSize, int **returnColumnSizes);

int main(void)
{
    int r1[2][2] = {{0, 1}, {0, 0}};
    int *w1[2] = {r1[0], r1[1]};
    int c1 = 2, rs = 0, *rcs = 0;
    int **o = highestPeak(w1, 2, &c1, &rs, &rcs);
    int e1[2][2] = {{1, 0}, {2, 1}};
    CHECK_EQ_INT(rs, 2);
    CHECK_EQ_INT(rcs[0], 2);
    for (int i = 0; i < 2; i++)
        CHECK_INT_ARRAY(o[i], e1[i], 2);

    int r2[3][3] = {{0, 0, 1}, {1, 0, 0}, {0, 0, 0}};
    int *w2[3] = {r2[0], r2[1], r2[2]};
    int c2 = 3;
    o = highestPeak(w2, 3, &c2, &rs, &rcs);
    int e2[3][3] = {{1, 1, 0}, {0, 1, 1}, {1, 2, 2}};
    CHECK_EQ_INT(rs, 3);
    for (int i = 0; i < 3; i++)
        CHECK_INT_ARRAY(o[i], e2[i], 3);

    puts("1765. Map of Highest Peak: OK");
    return 0;
}
