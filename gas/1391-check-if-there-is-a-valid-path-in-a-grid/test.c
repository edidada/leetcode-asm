#include "test_util.h"
#include <stdbool.h>

bool hasValidPath(int **grid, int gridSize, int *gridColSize);

static bool run(int *flat, int rows, int cols)
{
    int *g[32];
    int cs[32];
    for (int i = 0; i < rows; i++) {
        g[i] = &flat[i * cols];
        cs[i] = cols;
    }
    return hasValidPath(g, rows, cs);
}

int main(void)
{
    int g1[] = {3};
    CHECK(run(g1, 1, 1));

    int g2[] = {2, 4, 3, 6, 5, 2};
    CHECK(run(g2, 2, 3));

    int g3[] = {1, 2, 1, 1, 2, 1};
    CHECK(!run(g3, 2, 3));

    int g4[] = {1, 1, 2};
    CHECK(!run(g4, 1, 3));

    int g5[] = {1, 1, 1, 1, 1, 1};
    CHECK(!run(g5, 2, 3));
    puts("1391. Check if There is a Valid Path in a Grid: OK");
    return 0;
}
