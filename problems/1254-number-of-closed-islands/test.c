#include "test_util.h"

int closedIsland(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int g1[7][8] = {{1, 1, 1, 1, 1, 1, 1, 0},
                    {1, 0, 0, 0, 0, 0, 1, 0},
                    {1, 0, 1, 1, 1, 0, 1, 0},
                    {1, 0, 1, 0, 1, 0, 1, 0},
                    {1, 0, 1, 1, 1, 0, 1, 0},
                    {1, 0, 0, 0, 0, 0, 1, 0},
                    {1, 1, 1, 1, 1, 1, 1, 0}};
    int *p1[7] = {g1[0], g1[1], g1[2], g1[3], g1[4], g1[5], g1[6]};
    int c1 = 8;
    CHECK_EQ_INT(closedIsland(p1, 7, &c1), 2);

    int g2[5][5] = {{0, 0, 1, 0, 0},
                    {0, 1, 0, 1, 0},
                    {0, 1, 0, 1, 0},
                    {0, 1, 0, 1, 0},
                    {0, 0, 1, 0, 0}};
    int *p2[5] = {g2[0], g2[1], g2[2], g2[3], g2[4]};
    int c2 = 5;
    CHECK_EQ_INT(closedIsland(p2, 5, &c2), 1);

    int g3[5][5] = {{0, 1, 0, 1, 0},
                    {1, 1, 1, 1, 1},
                    {0, 1, 0, 1, 0},
                    {1, 1, 1, 1, 1},
                    {0, 1, 0, 1, 0}};
    int *p3[5] = {g3[0], g3[1], g3[2], g3[3], g3[4]};
    int c3 = 5;
    CHECK_EQ_INT(closedIsland(p3, 5, &c3), 1);
    puts("1254. Number of Closed Islands: OK");
    return 0;
}