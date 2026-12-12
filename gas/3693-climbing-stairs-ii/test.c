#include <stdbool.h>
#include "test_util.h"

int climbStairs(int n, int *costs, int costsSize);

int main(void)
{
    int c1[] = {1, 2, 3, 4};
    CHECK_EQ_INT(climbStairs(4, c1, 4), 13);

    int c2[] = {5, 1, 6, 2};
    CHECK_EQ_INT(climbStairs(4, c2, 4), 11);

    int c3[] = {9, 8, 3};
    CHECK_EQ_INT(climbStairs(3, c3, 3), 12);

    int c4[] = {5};
    CHECK_EQ_INT(climbStairs(1, c4, 1), 6);

    puts("3693. Climbing Stairs II: OK");
    return 0;
}
