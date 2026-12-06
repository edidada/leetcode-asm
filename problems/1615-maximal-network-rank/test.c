#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximalNetworkRank(int n, int **roads, int roadsSize, int *roadsColSize);

int main(void)
{
    int e1[] = {0, 1};
    int e2[] = {0, 3};
    int e3[] = {1, 2};
    int e4[] = {1, 3};
    int *r1[] = {e1, e2, e3, e4};
    int c1[] = {2, 2, 2, 2};
    CHECK_EQ_INT(maximalNetworkRank(4, r1, 4, c1), 4);

    int f1[] = {0, 1};
    int f2[] = {0, 3};
    int f3[] = {1, 2};
    int f4[] = {1, 3};
    int f5[] = {2, 3};
    int f6[] = {2, 4};
    int *r2[] = {f1, f2, f3, f4, f5, f6};
    int c2[] = {2, 2, 2, 2, 2, 2};
    CHECK_EQ_INT(maximalNetworkRank(5, r2, 6, c2), 5);

    int *r3[] = {NULL};
    int c3[] = {2};
    CHECK_EQ_INT(maximalNetworkRank(1, r3, 0, c3), 0);

    int g1[] = {0, 2};
    int g2[] = {1, 2};
    int *r4[] = {g1, g2};
    int c4[] = {2, 2};
    CHECK_EQ_INT(maximalNetworkRank(3, r4, 2, c4), 2);

    puts("1615. Maximal Network Rank: OK");
    return 0;
}
