#include "test_util.h"

int stoneGameII(int *piles, int n);

int main(void)
{
    int a[5] = {2, 7, 9, 4, 4};
    CHECK_EQ_INT(stoneGameII(a, 5), 10);

    int b[6] = {1, 2, 3, 4, 5, 100};
    CHECK_EQ_INT(stoneGameII(b, 6), 104);

    int c[1] = {5};
    CHECK_EQ_INT(stoneGameII(c, 1), 5);

    int d[2] = {1, 1};
    CHECK_EQ_INT(stoneGameII(d, 2), 2);

    int e[8] = {10, 1, 1, 1, 1, 1, 1, 1};
    CHECK_EQ_INT(stoneGameII(e, 8), 13);
    puts("1140. Stone Game II: OK");
    return 0;
}