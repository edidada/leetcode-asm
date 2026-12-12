#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxScoreGrid(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int a0[] = {9, 5, 7, 3};
    int a1[] = {8, 9, 6, 1};
    int a2[] = {6, 7, 14, 3};
    int a3[] = {2, 5, 3, 1};
    int *g1[] = {a0, a1, a2, a3};
    int c1[] = {4, 4, 4, 4};
    CHECK_EQ_INT(maxScoreGrid(g1, 4, c1), 9);

    int b0[] = {4, 3, 2};
    int b1[] = {3, 2, 1};
    int *g2[] = {b0, b1};
    int c2[] = {3, 3};
    CHECK_EQ_INT(maxScoreGrid(g2, 2, c2), -1);

    int d0[] = {1, 2};
    int d1[] = {3, 4};
    int *g3[] = {d0, d1};
    int c3[] = {2, 2};
    CHECK_EQ_INT(maxScoreGrid(g3, 2, c3), 3);

    puts("3148. Maximum Difference Score in a Grid: OK");
    return 0;
}
