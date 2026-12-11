#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int findMaxFish(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int r1a[] = {0, 2, 1, 0};
    int r1b[] = {4, 0, 0, 3};
    int r1c[] = {1, 0, 0, 4};
    int r1d[] = {0, 3, 2, 0};
    int *g1[] = {r1a, r1b, r1c, r1d};
    int c1[] = {4, 4, 4, 4};
    CHECK_EQ_INT(findMaxFish(g1, 4, c1), 7);

    int r2a[] = {1, 0};
    int r2b[] = {0, 2};
    int *g2[] = {r2a, r2b};
    int c2[] = {2, 2};
    CHECK_EQ_INT(findMaxFish(g2, 2, c2), 2);

    int r3[] = {5};
    int *g3[] = {r3};
    int c3[] = {1};
    CHECK_EQ_INT(findMaxFish(g3, 1, c3), 5);

    int r4a[] = {0, 0};
    int r4b[] = {0, 0};
    int *g4[] = {r4a, r4b};
    int c4[] = {2, 2};
    CHECK_EQ_INT(findMaxFish(g4, 2, c4), 0);

    int r5a[] = {1, 2};
    int r5b[] = {3, 4};
    int *g5[] = {r5a, r5b};
    int c5[] = {2, 2};
    CHECK_EQ_INT(findMaxFish(g5, 2, c5), 10);

    puts("2658. Maximum Number of Fish in a Grid: OK");
    return 0;
}
