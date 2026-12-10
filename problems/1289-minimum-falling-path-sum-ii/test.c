#include "test_util.h"

int minFallingPathSum(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int a[3][3] = {{1, 2, 3}, {4, 5, 6}, {7, 8, 9}};
    int *ra[3] = {a[0], a[1], a[2]};
    int c1 = 3;
    CHECK_EQ_INT(minFallingPathSum(ra, 3, &c1), 13);

    int b[1][1] = {{7}};
    int *rb[1] = {b[0]};
    int c2 = 1;
    CHECK_EQ_INT(minFallingPathSum(rb, 1, &c2), 7);

    int d[2][2] = {{1, 2}, {3, 4}};
    int *rd[2] = {d[0], d[1]};
    int c3 = 2;
    CHECK_EQ_INT(minFallingPathSum(rd, 2, &c3), 5);
    puts("1289. Minimum Falling Path Sum II: OK");
    return 0;
}