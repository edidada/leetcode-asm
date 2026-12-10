#include "test_util.h"

int countServers(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int g1[2][3] = {{1, 0, 0}, {0, 0, 1}};
    int *p1[2] = {g1[0], g1[1]};
    int c1 = 3;
    CHECK_EQ_INT(countServers(p1, 2, &c1), 0);

    int g2[2][3] = {{1, 0, 0}, {1, 1, 1}};
    int *p2[2] = {g2[0], g2[1]};
    int c2 = 3;
    CHECK_EQ_INT(countServers(p2, 2, &c2), 4);

    int g3[3][4] = {{1, 1, 0, 0}, {0, 0, 1, 0}, {0, 0, 1, 0}};
    int *p3[3] = {g3[0], g3[1], g3[2]};
    int c3 = 4;
    CHECK_EQ_INT(countServers(p3, 3, &c3), 4);
    puts("1267. Count Servers that Communicate: OK");
    return 0;
}