#include "test_util.h"

int maxPathScore(int **grid, int gridSize, int *gridColSize, int k);

int main(void)
{
    int r1a[] = {0, 1};
    int r1b[] = {2, 0};
    int *g1[] = {r1a, r1b};
    int c1[] = {2, 2};
    CHECK_EQ_INT(maxPathScore(g1, 2, c1, 1), 2);

    int r2a[] = {0, 1};
    int r2b[] = {1, 2};
    int *g2[] = {r2a, r2b};
    int c2[] = {2, 2};
    CHECK_EQ_INT(maxPathScore(g2, 2, c2, 1), -1);

    int r3a[] = {0, 0};
    int r3b[] = {0, 0};
    int *g3[] = {r3a, r3b};
    int c3[] = {2, 2};
    CHECK_EQ_INT(maxPathScore(g3, 2, c3, 0), 0);

    int r4a[] = {0};
    int *g4[] = {r4a};
    int c4[] = {1};
    CHECK_EQ_INT(maxPathScore(g4, 1, c4, 0), 0);

    puts("3742. Maximum Path Score in a Grid: OK");
    return 0;
}
