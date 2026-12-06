#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool removeOnes(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int a0[] = {0, 1};
    int a1[] = {1, 0};
    int *g1[] = {a0, a1};
    int c1[] = {2, 2};
    CHECK(removeOnes(g1, 2, c1));

    int b0[] = {1, 1};
    int b1[] = {1, 1};
    int *g2[] = {b0, b1};
    int c2[] = {2, 2};
    CHECK(removeOnes(g2, 2, c2));

    int d0[] = {0, 1};
    int d1[] = {0, 0};
    int *g3[] = {d0, d1};
    int c3[] = {2, 2};
    CHECK(!removeOnes(g3, 2, c3));

    int e0[] = {0, 0, 1};
    int e1[] = {1, 1, 0};
    int e2[] = {0, 0, 1};
    int *g4[] = {e0, e1, e2};
    int c4[] = {3, 3, 3};
    CHECK(removeOnes(g4, 3, c4));

    int f0[] = {1, 0, 1};
    int *g5[] = {f0};
    int c5[] = {3};
    CHECK(removeOnes(g5, 1, c5));

    puts("2128. Remove All Ones With Row and Column Flips: OK");
    return 0;
}
