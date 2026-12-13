#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int g1[3][3] = {{1, 1, 0}, {1, 0, 0}, {0, 0, 1}};
    int *a1[3] = {g1[0], g1[1], g1[2]};
    int cs = 3;
    CHECK_EQ_INT(maxAreaOfIsland(a1, 3, &cs), 3);

    int g2[2][3] = {{0, 0, 0}, {0, 0, 0}};
    int *a2[2] = {g2[0], g2[1]};
    CHECK_EQ_INT(maxAreaOfIsland(a2, 2, &cs), 0);

    int g3[2][3] = {{1, 1, 1}, {1, 1, 1}};
    int *a3[2] = {g3[0], g3[1]};
    CHECK_EQ_INT(maxAreaOfIsland(a3, 2, &cs), 6);

    int g4[4][4] = {{1, 0, 0, 1},
                    {1, 1, 0, 1},
                    {0, 1, 0, 1},
                    {0, 0, 1, 1}};
    int *a4[4] = {g4[0], g4[1], g4[2], g4[3]};
    int cs4 = 4;
    CHECK_EQ_INT(maxAreaOfIsland(a4, 4, &cs4), 5);

    puts("695. Max Area of Island: OK");
    return 0;
}