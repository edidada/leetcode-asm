#include <stdbool.h>
#include "test_util.h"

int **largestLocal(int **grid, int gridSize, int *gridColSize,
                   int *returnSize, int **returnColumnSizes);

int main(void)
{
    int g0[4] = {9, 9, 8, 1};
    int g1[4] = {5, 6, 2, 6};
    int g2[4] = {8, 2, 6, 4};
    int g3[4] = {6, 2, 2, 2};
    int *g[4] = {g0, g1, g2, g3};
    int cs[4] = {4, 4, 4, 4};
    int rs = 0;
    int *rcs = 0;
    int **out = largestLocal(g, 4, cs, &rs, &rcs);
    CHECK_EQ_INT(rs, 2);
    CHECK_EQ_INT(rcs[0], 2);
    CHECK_EQ_INT(out[0][0], 9);
    CHECK_EQ_INT(out[0][1], 9);
    CHECK_EQ_INT(out[1][0], 8);
    CHECK_EQ_INT(out[1][1], 6);

    int h[5][5];
    int *g2r[5];
    for (int i = 0; i < 5; i++) {
        for (int j = 0; j < 5; j++) h[i][j] = 1;
        g2r[i] = h[i];
    }
    h[2][2] = 2;
    int cs2[5] = {5, 5, 5, 5, 5};
    rs = 0;
    rcs = 0;
    int **o2 = largestLocal(g2r, 5, cs2, &rs, &rcs);
    CHECK_EQ_INT(rs, 3);
    for (int i = 0; i < 3; i++)
        for (int j = 0; j < 3; j++) CHECK_EQ_INT(o2[i][j], 2);

    puts("2373. Largest Local Values in a Matrix: OK");
    return 0;
}