#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_INT(climbStairs(1), 1);
    CHECK_EQ_INT(climbStairs(2), 2);
    CHECK_EQ_INT(climbStairs(3), 3);
    CHECK_EQ_INT(climbStairs(4), 5);
    CHECK_EQ_INT(climbStairs(5), 8);
    CHECK_EQ_INT(climbStairs(10), 89);
    CHECK_EQ_INT(climbStairs(20), 10946);
    CHECK_EQ_INT(climbStairs(45), 1836311903);

    puts("70. Climbing Stairs: OK");
    return 0;
}
