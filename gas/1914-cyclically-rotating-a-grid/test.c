#include "test_util.h"

int **rotateGrid(int **grid, int gridSize, int *gridColSize, int k,
                 int *returnSize, int **returnColumnSizes);

int main(void)
{
    int r1[4][4] = {{1, 2, 3, 4}, {5, 6, 7, 8}, {9, 10, 11, 12}, {13, 14, 15, 16}};
    int *g1[4] = {r1[0], r1[1], r1[2], r1[3]};
    int c1 = 4, rs = 0, *rcs = NULL;
    int **o1 = rotateGrid(g1, 4, &c1, 1, &rs, &rcs);
    int e1[4][4] = {{5, 1, 2, 3}, {9, 10, 6, 4}, {13, 11, 7, 8}, {14, 15, 16, 12}};
    CHECK_EQ_INT(rs, 4);
    for (int i = 0; i < 4; ++i) {
        CHECK_EQ_INT(rcs[i], 4);
        CHECK_INT_ARRAY(o1[i], e1[i], 4);
    }

    int r2[3][3] = {{1, 2, 3}, {4, 5, 6}, {7, 8, 9}};
    int *g2[3] = {r2[0], r2[1], r2[2]};
    int c2 = 3;
    int **o2 = rotateGrid(g2, 3, &c2, 1, &rs, &rcs);
    int e2[3][3] = {{4, 1, 2}, {7, 5, 3}, {8, 9, 6}};
    CHECK_EQ_INT(rs, 3);
    for (int i = 0; i < 3; ++i)
        CHECK_INT_ARRAY(o2[i], e2[i], 3);

    int r3[2][2] = {{1, 2}, {3, 4}};
    int *g3[2] = {r3[0], r3[1]};
    int c3 = 2;
    int **o3 = rotateGrid(g3, 2, &c3, 1, &rs, &rcs);
    int e3[2][2] = {{3, 1}, {4, 2}};
    for (int i = 0; i < 2; ++i)
        CHECK_INT_ARRAY(o3[i], e3[i], 2);

    int r4[4][4] = {{1, 2, 3, 4}, {5, 6, 7, 8}, {9, 10, 11, 12}, {13, 14, 15, 16}};
    int *g4[4] = {r4[0], r4[1], r4[2], r4[3]};
    int c4 = 4;
    int **o4 = rotateGrid(g4, 4, &c4, 0, &rs, &rcs);
    for (int i = 0; i < 4; ++i)
        CHECK_INT_ARRAY(o4[i], r4[i], 4);

    puts("1914. Cyclically Rotating a Grid: OK");
    return 0;
}
