#include "test_util.h"

int minSwaps(int **grid, int gridSize, int *gridColSize);

static int run(int n, int **g)
{
    int c[200];
    for (int i = 0; i < n; i++)
        c[i] = n;
    return minSwaps(g, n, c);
}

int main(void)
{
    int a0[] = {0, 0, 1}, a1[] = {1, 1, 0}, a2[] = {1, 0, 0};
    int *g1[] = {a0, a1, a2};
    CHECK_EQ_INT(run(3, g1), 3);

    int b0[] = {0, 1, 1, 0}, b1[] = {0, 1, 1, 0}, b2[] = {0, 1, 1, 0}, b3[] = {0, 1, 1, 0};
    int *g2[] = {b0, b1, b2, b3};
    CHECK_EQ_INT(run(4, g2), -1);

    int c0[] = {1, 0, 0}, c1[] = {1, 1, 0}, c2[] = {1, 1, 1};
    int *g3[] = {c0, c1, c2};
    CHECK_EQ_INT(run(3, g3), 0);

    int d0[] = {0, 1}, d1[] = {1, 0};
    int *g4[] = {d0, d1};
    CHECK_EQ_INT(run(2, g4), 1);

    puts("1536. Minimum Swaps to Arrange a Binary Grid: OK");
    return 0;
}
