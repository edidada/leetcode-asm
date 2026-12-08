#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minFlips(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int a0[] = {0, 1};
    int a1[] = {1, 0};
    int *g1[] = {a0, a1};
    int s1[] = {2, 2};
    CHECK_EQ_INT(minFlips(g1, 2, s1), 2);

    int b0[] = {0, 1};
    int b1[] = {0, 1};
    int *g2[] = {b0, b1};
    int s2[] = {2, 2};
    CHECK_EQ_INT(minFlips(g2, 2, s2), 0);

    int c0[] = {1, 0, 0};
    int c1[] = {1, 0, 1};
    int *g3[] = {c0, c1};
    int s3[] = {3, 3};
    CHECK_EQ_INT(minFlips(g3, 2, s3), 1);

    int d0[] = {1, 0};
    int *g4[] = {d0};
    int s4[] = {2};
    CHECK_EQ_INT(minFlips(g4, 1, s4), 0);

    puts("3239. Minimum Number of Flips to Make Binary Grid Palindromic I: OK");
    return 0;
}
