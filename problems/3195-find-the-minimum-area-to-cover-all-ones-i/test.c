#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumArea(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int r0[] = {0, 1, 0};
    int r1[] = {1, 0, 1};
    int *g1[] = {r0, r1};
    int c1[] = {3, 3};

    int s0[] = {1};
    int *g2[] = {s0};
    int c2[] = {1};

    int t0[] = {0, 0, 0};
    int t1[] = {0, 1, 0};
    int t2[] = {0, 0, 0};
    int *g3[] = {t0, t1, t2};
    int c3[] = {3, 3, 3};

    int u0[] = {1, 1};
    int u1[] = {1, 1};
    int *g4[] = {u0, u1};
    int c4[] = {2, 2};

    CHECK_EQ_INT(minimumArea(g1, 2, c1), 6);
    CHECK_EQ_INT(minimumArea(g2, 1, c2), 1);
    CHECK_EQ_INT(minimumArea(g3, 3, c3), 1);
    CHECK_EQ_INT(minimumArea(g4, 2, c4), 4);

    puts("3195. Find the Minimum Area to Cover All Ones I: OK");
    return 0;
}
