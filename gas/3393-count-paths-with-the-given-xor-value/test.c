#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int countPathsWithXorValue(int **grid, int gridSize, int *gridColSize, int k);

int main(void)
{
    int a0[] = {1};
    int *g1[] = {a0};
    int c1[] = {1};
    CHECK_EQ_INT(countPathsWithXorValue(g1, 1, c1, 1), 1);
    CHECK_EQ_INT(countPathsWithXorValue(g1, 1, c1, 2), 0);

    int b0[] = {1, 2};
    int *g2[] = {b0};
    int c2[] = {2};
    CHECK_EQ_INT(countPathsWithXorValue(g2, 1, c2, 3), 1);
    CHECK_EQ_INT(countPathsWithXorValue(g2, 1, c2, 1), 0);

    int d0[] = {1, 1};
    int d1[] = {1, 1};
    int *g3[] = {d0, d1};
    int c3[] = {2, 2};
    CHECK_EQ_INT(countPathsWithXorValue(g3, 2, c3, 1), 2);
    CHECK_EQ_INT(countPathsWithXorValue(g3, 2, c3, 0), 0);

    int e0[] = {1, 2};
    int e1[] = {3, 4};
    int *g4[] = {e0, e1};
    int c4[] = {2, 2};
    CHECK_EQ_INT(countPathsWithXorValue(g4, 2, c4, 7), 1);
    CHECK_EQ_INT(countPathsWithXorValue(g4, 2, c4, 6), 1);
    CHECK_EQ_INT(countPathsWithXorValue(g4, 2, c4, 0), 0);

    int f0[] = {2, 1, 5};
    int f1[] = {7, 10, 0};
    int f2[] = {12, 6, 4};
    int *g5[] = {f0, f1, f2};
    int c5[] = {3, 3, 3};
    CHECK_EQ_INT(countPathsWithXorValue(g5, 3, c5, 11), 3);
    CHECK_EQ_INT(countPathsWithXorValue(g5, 3, c5, 2), 1);

    puts("3393. Count Paths With the Given XOR Value: OK");
    return 0;
}
