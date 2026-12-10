#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {10, 15, 20};
    CHECK_EQ_INT(minCostClimbingStairs(a1, 3), 15);

    int a2[] = {1, 100, 1, 1, 1, 100, 1, 1, 100, 1};
    CHECK_EQ_INT(minCostClimbingStairs(a2, 10), 6);

    int a3[] = {0, 0};
    CHECK_EQ_INT(minCostClimbingStairs(a3, 2), 0);

    int a4[] = {1, 2};
    CHECK_EQ_INT(minCostClimbingStairs(a4, 2), 1);

    int a5[] = {5, 1, 2, 3};
    CHECK_EQ_INT(minCostClimbingStairs(a5, 4), 3);

    puts("746. Min Cost Climbing Stairs: OK");
    return 0;
}
