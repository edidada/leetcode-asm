#include "test_util.h"

int minimumMoves(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int g1[1][9] = {{0, 0, 0, 0, 0, 0, 0, 0, 0}};
    int *p1[1] = {g1[0]};
    int c1 = 9;
    CHECK_EQ_INT(minimumMoves(p1, 1, &c1), 7);

    int g2[6][6] = {{0, 0, 0, 0, 0, 1},
                    {1, 1, 0, 0, 1, 0},
                    {0, 0, 0, 0, 1, 1},
                    {0, 0, 1, 0, 0, 0},
                    {0, 1, 0, 0, 0, 0},
                    {0, 1, 1, 0, 0, 0}};
    int *p2[6] = {g2[0], g2[1], g2[2], g2[3], g2[4], g2[5]};
    int c2 = 6;
    CHECK_EQ_INT(minimumMoves(p2, 6, &c2), 9);

    int g3[2][2] = {{0, 0}, {0, 0}};
    int *p3[2] = {g3[0], g3[1]};
    int c3 = 2;
    CHECK_EQ_INT(minimumMoves(p3, 2, &c3), 2);

    int g4[3][3] = {{0, 0, 0}, {1, 0, 0}, {0, 0, 0}};
    int *p4[3] = {g4[0], g4[1], g4[2]};
    int c4 = 3;
    CHECK_EQ_INT(minimumMoves(p4, 3, &c4), 4);

    int g5[3][3] = {{0, 0, 0}, {1, 1, 0}, {0, 0, 0}};
    int *p5[3] = {g5[0], g5[1], g5[2]};
    int c5 = 3;
    CHECK_EQ_INT(minimumMoves(p5, 3, &c5), -1);
    puts("1210. Minimum Moves to Reach Target with Rotations: OK");
    return 0;
}