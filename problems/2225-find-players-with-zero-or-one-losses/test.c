#include <stdbool.h>
#include "test_util.h"

int **findWinners(int **matches, int matchesSize, int *matchesColSize,
                  int *returnSize, int **returnColumnSizes);

int main(void)
{
    int m0[2] = {1, 3};
    int m1[2] = {2, 3};
    int m2[2] = {3, 6};
    int m3[2] = {5, 6};
    int m4[2] = {5, 7};
    int m5[2] = {4, 5};
    int m6[2] = {4, 8};
    int m7[2] = {4, 9};
    int m8[2] = {10, 4};
    int m9[2] = {10, 9};
    int *ms[10] = {m0, m1, m2, m3, m4, m5, m6, m7, m8, m9};
    int cs[10] = {2, 2, 2, 2, 2, 2, 2, 2, 2, 2};
    int rs = 0;
    int *rcs = 0;
    int **out = findWinners(ms, 10, cs, &rs, &rcs);
    CHECK_EQ_INT(rs, 2);
    CHECK_EQ_INT(rcs[0], 3);
    CHECK_EQ_INT(rcs[1], 4);
    CHECK_EQ_INT(out[0][0], 1);
    CHECK_EQ_INT(out[0][1], 2);
    CHECK_EQ_INT(out[0][2], 10);
    CHECK_EQ_INT(out[1][0], 4);
    CHECK_EQ_INT(out[1][3], 8);

    int n0[2] = {2, 3};
    int n1[2] = {1, 3};
    int n2[2] = {5, 4};
    int n3[2] = {6, 4};
    int *ms2[4] = {n0, n1, n2, n3};
    int cs2[4] = {2, 2, 2, 2};
    rs = 0;
    rcs = 0;
    int **out2 = findWinners(ms2, 4, cs2, &rs, &rcs);
    CHECK_EQ_INT(rs, 2);
    CHECK_EQ_INT(out2[0][0], 1);
    CHECK_EQ_INT(out2[0][1], 2);
    CHECK_EQ_INT(out2[0][2], 5);
    CHECK_EQ_INT(out2[0][3], 6);
    CHECK_EQ_INT(rcs[1], 0);

    puts("2225. Find Players With Zero or One Losses: OK");
    return 0;
}