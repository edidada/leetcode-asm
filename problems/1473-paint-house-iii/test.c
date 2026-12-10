#include "test_util.h"

int minCost(int *houses, int housesSize, int **cost, int costSize,
            int *costColSize, int m, int n, int target);

int main(void)
{
    int c00[] = {1, 10}, c01[] = {10, 1}, c02[] = {10, 1}, c03[] = {1, 10}, c04[] = {5, 1};
    int *cost1[] = {c00, c01, c02, c03, c04};
    int cc1[] = {2, 2, 2, 2, 2};
    int h1[] = {0, 0, 0, 0, 0};
    CHECK_EQ_INT(minCost(h1, 5, cost1, 5, cc1, 5, 2, 3), 9);

    int h2[] = {0, 2, 1, 2, 0};
    CHECK_EQ_INT(minCost(h2, 5, cost1, 5, cc1, 5, 2, 3), 11);

    CHECK_EQ_INT(minCost(h1, 5, cost1, 5, cc1, 5, 2, 5), 23);

    int d00[] = {1, 1, 1}, d01[] = {1, 1, 1}, d02[] = {1, 1, 1}, d03[] = {1, 1, 1};
    int *cost2[] = {d00, d01, d02, d03};
    int cc2[] = {3, 3, 3, 3};
    int h3[] = {3, 1, 2, 3};
    CHECK_EQ_INT(minCost(h3, 4, cost2, 4, cc2, 4, 3, 3), -1);

    puts("1473. Paint House III: OK");
    return 0;
}
