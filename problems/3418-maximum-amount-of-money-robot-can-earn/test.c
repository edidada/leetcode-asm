#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int maximumAmount(int **coins, int coinsSize, int *coinsColSize);

int main(void)
{
    int a0[] = {5};
    int *g1[] = {a0};
    int c1[] = {1};
    CHECK_EQ_INT(maximumAmount(g1, 1, c1), 5);

    int b0[] = {-5};
    int *g2[] = {b0};
    int c2[] = {1};
    CHECK_EQ_INT(maximumAmount(g2, 1, c2), 0);

    int d0[] = {1, -2, 3};
    int *g3[] = {d0};
    int c3[] = {3};
    CHECK_EQ_INT(maximumAmount(g3, 1, c3), 4);

    int e0[] = {1};
    int e1[] = {-2};
    int e2[] = {3};
    int *g4[] = {e0, e1, e2};
    int c4[] = {1, 1, 1};
    CHECK_EQ_INT(maximumAmount(g4, 3, c4), 4);

    int f0[] = {-1, -2, -3};
    int *g5[] = {f0};
    int c5[] = {3};
    CHECK_EQ_INT(maximumAmount(g5, 1, c5), -1);

    int h0[] = {0, 1, -1};
    int h1[] = {1, -2, 3};
    int h2[] = {2, -3, 4};
    int *g6[] = {h0, h1, h2};
    int c6[] = {3, 3, 3};
    CHECK_EQ_INT(maximumAmount(g6, 3, c6), 8);

    int k0[] = {1, 2};
    int k1[] = {3, 4};
    int *g7[] = {k0, k1};
    int c7[] = {2, 2};
    CHECK_EQ_INT(maximumAmount(g7, 2, c7), 8);

    int m0[] = {-1, -2};
    int m1[] = {-3, -4};
    int *g8[] = {m0, m1};
    int c8[] = {2, 2};
    CHECK_EQ_INT(maximumAmount(g8, 2, c8), -1);

    puts("3418. Maximum Amount of Money Robot Can Earn: OK");
    return 0;
}
