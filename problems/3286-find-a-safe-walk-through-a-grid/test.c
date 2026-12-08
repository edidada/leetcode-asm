#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool findSafeWalk(int **grid, int gridSize, int *gridColSize, int health);

int main(void)
{
    int r0[] = {0, 1, 0, 0, 0};
    int r1[] = {0, 1, 0, 1, 0};
    int r2[] = {0, 0, 0, 1, 0};
    int *g1[] = {r0, r1, r2};
    int c1[] = {5, 5, 5};
    CHECK(findSafeWalk(g1, 3, c1, 1));

    int s0[] = {0, 1, 1};
    int s1[] = {1, 1, 1};
    int s2[] = {1, 1, 0};
    int *g2[] = {s0, s1, s2};
    int c2[] = {3, 3, 3};
    CHECK(findSafeWalk(g2, 3, c2, 4));
    CHECK(!findSafeWalk(g2, 3, c2, 3));

    int t0[] = {1, 1};
    int t1[] = {1, 1};
    int *g3[] = {t0, t1};
    int c3[] = {2, 2};
    CHECK(findSafeWalk(g3, 2, c3, 4));
    CHECK(!findSafeWalk(g3, 2, c3, 3));

    int u0[] = {0};
    int *g4[] = {u0};
    int c4[] = {1};
    CHECK(findSafeWalk(g4, 1, c4, 1));

    int v0[] = {1};
    int *g5[] = {v0};
    int c5[] = {1};
    CHECK(!findSafeWalk(g5, 1, c5, 1));
    CHECK(findSafeWalk(g5, 1, c5, 2));

    int w0[] = {0, 0};
    int w1[] = {0, 0};
    int *g6[] = {w0, w1};
    int c6[] = {2, 2};
    CHECK(findSafeWalk(g6, 2, c6, 1));

    puts("3286. Find a Safe Walk Through a Grid: OK");
    return 0;
}
