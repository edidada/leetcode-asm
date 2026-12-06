#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minPathCost(int **grid, int gridSize, int *gridColSize,
                int **moveCost, int moveCostSize, int *moveCostColSize);

int main(void)
{
    int g1[][2] = {{1, 2}, {3, 4}};
    int *r1[] = {g1[0], g1[1]};
    int gc1[] = {2, 2};
    int mc1[5][2] = {{0, 0}, {1, 1}, {2, 2}, {3, 3}, {4, 4}};
    int *m1[] = {mc1[0], mc1[1], mc1[2], mc1[3], mc1[4]};
    int mcc1[] = {2, 2, 2, 2, 2};
    CHECK_EQ_INT(minPathCost(r1, 2, gc1, m1, 5, mcc1), 5);

    int g2[][1] = {{7}};
    int *r2[] = {g2[0]};
    int gc2[] = {1};
    int mc2[1][1] = {{0}};
    int *m2[] = {mc2[0]};
    int mcc2[] = {1};
    CHECK_EQ_INT(minPathCost(r2, 1, gc2, m2, 1, mcc2), 7);

    int g3[][1] = {{1}, {2}, {3}};
    int *r3[] = {g3[0], g3[1], g3[2]};
    int gc3[] = {1, 1, 1};
    int mc3[4][1] = {{0}, {1}, {2}, {3}};
    int *m3[] = {mc3[0], mc3[1], mc3[2], mc3[3]};
    int mcc3[] = {1, 1, 1, 1};
    CHECK_EQ_INT(minPathCost(r3, 3, gc3, m3, 4, mcc3), 9);

    int g4[][2] = {{5, 3}, {4, 0}};
    int *r4[] = {g4[0], g4[1]};
    int gc4[] = {2, 2};
    int mc4[6][2] = {{0, 0}, {1, 1}, {2, 2}, {3, 3}, {4, 4}, {5, 5}};
    int *m4[] = {mc4[0], mc4[1], mc4[2], mc4[3], mc4[4], mc4[5]};
    int mcc4[] = {2, 2, 2, 2, 2, 2};
    CHECK_EQ_INT(minPathCost(r4, 2, gc4, m4, 6, mcc4), 6);

    puts("2304. Minimum Path Cost in a Grid: OK");
    return 0;
}
