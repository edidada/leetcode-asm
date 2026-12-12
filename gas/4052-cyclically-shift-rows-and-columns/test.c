#include <stdbool.h>
#include "test_util.h"

int **cyclicShift(int n, int **grid, int gridSize, int *gridColSize, int *rowShift, int rowShiftSize,
                  int *colShift, int colShiftSize, int *returnSize, int **returnColumnSizes);

int main(void)
{
    int g0[2] = {1, 2};
    int g1[2] = {3, 4};
    int *grid[2] = {g0, g1};
    int gc[2] = {2, 2};
    int rsh[2] = {1, 0};
    int csh[2] = {0, 1};
    int rs = 0;
    int *rcs = 0;
    int **out = cyclicShift(2, grid, 2, gc, rsh, 2, csh, 2, &rs, &rcs);
    CHECK_EQ_INT(rs, 2);
    CHECK_EQ_INT(rcs[0], 2);
    CHECK_EQ_INT(out[0][0], 2); CHECK_EQ_INT(out[0][1], 4);
    CHECK_EQ_INT(out[1][0], 3); CHECK_EQ_INT(out[1][1], 1);

    int h0[3] = {1, 2, 3};
    int h1[3] = {4, 5, 6};
    int h2[3] = {7, 8, 9};
    int *grid2[3] = {h0, h1, h2};
    int gc2[3] = {3, 3, 3};
    int rsh2[3] = {1, 2, 0};
    int csh2[3] = {2, 2, 1};
    int rs2 = 0;
    int *rcs2 = 0;
    int **out2 = cyclicShift(3, grid2, 3, gc2, rsh2, 3, csh2, 3, &rs2, &rcs2);
    int e2[3][3] = {{7, 8, 5}, {2, 3, 9}, {6, 4, 1}};
    for (int i = 0; i < 3; i++)
        for (int j = 0; j < 3; j++)
            CHECK_EQ_INT(out2[i][j], e2[i][j]);

    puts("4052. Cyclically Shift Rows and Columns: OK");
    return 0;
}