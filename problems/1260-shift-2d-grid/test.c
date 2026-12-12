#include "test_util.h"

int **shiftGrid(int **grid, int gridSize, int *gridColSize, int k, int *returnSize, int **returnColumnSizes);

int main(void)
{
    int d1[3][3] = {{1, 2, 3}, {4, 5, 6}, {7, 8, 9}};
    int *r1[3] = {d1[0], d1[1], d1[2]};
    int c1 = 3, n1 = 0;
    int *rcs1 = 0;
    int **o1 = shiftGrid(r1, 3, &c1, 1, &n1, &rcs1);
    CHECK_EQ_INT(n1, 3);
    CHECK_EQ_INT(rcs1[0], 3);
    int e1[3][3] = {{9, 1, 2}, {3, 4, 5}, {6, 7, 8}};
    for (int i = 0; i < 3; i++) CHECK_INT_ARRAY(o1[i], e1[i], 3);

    int d2[3][3] = {{1, 2, 3}, {4, 5, 6}, {7, 8, 9}};
    int *r2[3] = {d2[0], d2[1], d2[2]};
    int c2 = 3, n2 = 0;
    int *rcs2 = 0;
    int **o2 = shiftGrid(r2, 3, &c2, 9, &n2, &rcs2);
    for (int i = 0; i < 3; i++) CHECK_INT_ARRAY(o2[i], d2[i], 3);

    int d3[4][4] = {{3, 8, 1, 9}, {19, 7, 2, 5}, {4, 6, 11, 10}, {12, 0, 21, 13}};
    int *r3[4] = {d3[0], d3[1], d3[2], d3[3]};
    int c3 = 4, n3 = 0;
    int *rcs3 = 0;
    int **o3 = shiftGrid(r3, 4, &c3, 4, &n3, &rcs3);
    int e3[4][4] = {{12, 0, 21, 13}, {3, 8, 1, 9}, {19, 7, 2, 5}, {4, 6, 11, 10}};
    for (int i = 0; i < 4; i++) CHECK_INT_ARRAY(o3[i], e3[i], 4);
    puts("1260. Shift 2D Grid: OK");
    return 0;
}
