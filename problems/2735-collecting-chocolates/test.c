#include "test_util.h"

long long minCost(int *nums, int numsSize, int x);

int main(void)
{
    int a1[] = {20, 1, 15};
    CHECK_EQ_INT(minCost(a1, 3, 5), 13);

    int a2[] = {1, 2, 3};
    CHECK_EQ_INT(minCost(a2, 3, 4), 6);

    int a3[] = {5};
    CHECK_EQ_INT(minCost(a3, 1, 3), 5);

    puts("2735. Collecting Chocolates: OK");
    return 0;
}
