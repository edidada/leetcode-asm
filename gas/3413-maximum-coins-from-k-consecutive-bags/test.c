#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

long long maximumCoins(int **coins, int coinsSize, int *coinsColSize, int k);

int main(void)
{
    int a0[] = {8, 10, 1}, a1[] = {1, 3, 2}, a2[] = {5, 6, 4};
    int *g1[] = {a0, a1, a2};
    int c1[] = {3, 3, 3};
    CHECK_EQ_INT(maximumCoins(g1, 3, c1, 4), 10);

    int b0[] = {1, 3, 2}, b1[] = {2, 6, 3}, b2[] = {5, 8, 4};
    int *g2[] = {b0, b1, b2};
    int c2[] = {3, 3, 3};
    CHECK_EQ_INT(maximumCoins(g2, 3, c2, 4), 22);

    int d0[] = {0, 0, 10};
    int *g3[] = {d0};
    int c3[] = {3};
    CHECK_EQ_INT(maximumCoins(g3, 1, c3, 1), 10);

    int e0[] = {0, 5, 1};
    int *g4[] = {e0};
    int c4[] = {3};
    CHECK_EQ_INT(maximumCoins(g4, 1, c4, 3), 3);

    int f0[] = {0, 0, 1}, f1[] = {1, 1, 1};
    int *g5[] = {f0, f1};
    int c5[] = {3, 3};
    CHECK_EQ_INT(maximumCoins(g5, 2, c5, 2), 2);

    int h0[] = {1, 1, 5};
    int *g6[] = {h0};
    int c6[] = {3};
    CHECK_EQ_INT(maximumCoins(g6, 1, c6, 10), 5);
    CHECK_EQ_INT(maximumCoins(g6, 1, c6, 1), 5);

    int k0[] = {0, 0, 100}, k1[] = {10, 10, 100};
    int *g7[] = {k0, k1};
    int c7[] = {3, 3};
    CHECK_EQ_INT(maximumCoins(g7, 2, c7, 11), 200);

    puts("3413. Maximum Coins From K Consecutive Bags: OK");
    return 0;
}
