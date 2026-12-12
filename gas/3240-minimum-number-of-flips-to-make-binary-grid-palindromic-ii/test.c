#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minFlips(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int a0[] = {0, 0};
    int a1[] = {0, 0};
    int *g1[] = {a0, a1};
    int s1[] = {2, 2};
    CHECK_EQ_INT(minFlips(g1, 2, s1), 0);

    int b0[] = {0, 1};
    int b1[] = {1, 0};
    int *g2[] = {b0, b1};
    int s2[] = {2, 2};
    CHECK_EQ_INT(minFlips(g2, 2, s2), 2);

    int c0[] = {1, 0, 0};
    int c1[] = {0, 1, 0};
    int c2[] = {0, 0, 1};
    int *g3[] = {c0, c1, c2};
    int s3[] = {3, 3, 3};
    CHECK_EQ_INT(minFlips(g3, 3, s3), 3);

    int d0[] = {0, 0, 0};
    int d1[] = {0, 0, 1};
    int d2[] = {0, 0, 0};
    int *g4[] = {d0, d1, d2};
    int s4[] = {3, 3, 3};
    CHECK_EQ_INT(minFlips(g4, 3, s4), 1);

    int e0[] = {1, 1};
    int e1[] = {1, 1};
    int *g5[] = {e0, e1};
    int s5[] = {2, 2};
    CHECK_EQ_INT(minFlips(g5, 2, s5), 0);

    int f0[] = {1};
    int *g6[] = {f0};
    int s6[] = {1};
    CHECK_EQ_INT(minFlips(g6, 1, s6), 1);

    int h0[] = {1};
    int h1[] = {1};
    int *g7[] = {h0, h1};
    int s7[] = {1, 1};
    CHECK_EQ_INT(minFlips(g7, 2, s7), 2);

    int k0[] = {1, 1};
    int *g8[] = {k0};
    int s8[] = {2};
    CHECK_EQ_INT(minFlips(g8, 1, s8), 2);

    int m0[] = {0, 1};
    int m1[] = {0, 1};
    int m2[] = {0, 0};
    int *g9[] = {m0, m1, m2};
    int s9[] = {2, 2, 2};
    CHECK_EQ_INT(minFlips(g9, 3, s9), 2);

    puts("3240. Minimum Number of Flips to Make Binary Grid Palindromic II: OK");
    return 0;
}
