#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countIslands(int **grid, int gridSize, int *gridColSize, int k);

int main(void)
{
    int a0[] = {2, 2, 0};
    int a1[] = {2, 0, 0};
    int a2[] = {0, 0, 4};
    int *g1[] = {a0, a1, a2};
    int c1[] = {3, 3, 3};
    CHECK_EQ_INT(countIslands(g1, 3, c1, 3), 1);
    CHECK_EQ_INT(countIslands(g1, 3, c1, 2), 2);

    int b0[] = {1, 2};
    int b1[] = {3, 4};
    int *g2[] = {b0, b1};
    int c2[] = {2, 2};
    CHECK_EQ_INT(countIslands(g2, 2, c2, 5), 1);
    CHECK_EQ_INT(countIslands(g2, 2, c2, 3), 0);

    int d0[] = {0, 0};
    int d1[] = {0, 0};
    int *g3[] = {d0, d1};
    int c3[] = {2, 2};
    CHECK_EQ_INT(countIslands(g3, 2, c3, 7), 0);

    int e0[] = {6};
    int *g4[] = {e0};
    int c4[] = {1};
    CHECK_EQ_INT(countIslands(g4, 1, c4, 3), 1);
    CHECK_EQ_INT(countIslands(g4, 1, c4, 4), 0);

    puts("3619. Count Islands with Total Value Divisible by K: OK");
    return 0;
}
