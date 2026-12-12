#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool canPartitionGrid(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int a0[] = {1, 4};
    int a1[] = {2, 3};
    int *g1[] = {a0, a1};
    int c1[] = {2, 2};
    CHECK(canPartitionGrid(g1, 2, c1));

    int b0[] = {1, 3};
    int b1[] = {2, 4};
    int *g2[] = {b0, b1};
    int c2[] = {2, 2};
    CHECK(!canPartitionGrid(g2, 2, c2));

    int d0[] = {1, 2, 3};
    int *g3[] = {d0};
    int c3[] = {3};
    CHECK(canPartitionGrid(g3, 1, c3));

    int e0[] = {1, 2, 4};
    int *g4[] = {e0};
    int c4[] = {3};
    CHECK(!canPartitionGrid(g4, 1, c4));

    int f0[] = {2};
    int f1[] = {2};
    int *g5[] = {f0, f1};
    int c5[] = {1, 1};
    CHECK(canPartitionGrid(g5, 2, c5));

    int h0[] = {1, 1};
    int h1[] = {1, 1};
    int *g6[] = {h0, h1};
    int c6[] = {2, 2};
    CHECK(canPartitionGrid(g6, 2, c6));

    puts("3546. Equal Sum Grid Partition I: OK");
    return 0;
}
