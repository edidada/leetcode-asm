#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {1, 1, 0, 1, 1, 1};
    CHECK_EQ_INT(findMaxConsecutiveOnes(a1, 6), 3);

    int a2[] = {1, 0, 1, 1, 0, 1};
    CHECK_EQ_INT(findMaxConsecutiveOnes(a2, 6), 2);

    int a3[] = {0};
    CHECK_EQ_INT(findMaxConsecutiveOnes(a3, 1), 0);

    int a4[] = {1};
    CHECK_EQ_INT(findMaxConsecutiveOnes(a4, 1), 1);

    int a5[] = {1, 1, 1, 1};
    CHECK_EQ_INT(findMaxConsecutiveOnes(a5, 4), 4);

    CHECK_EQ_INT(findMaxConsecutiveOnes(a5, 0), 0);

    puts("485. Max Consecutive Ones: OK");
    return 0;
}
