#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximizeSum(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(maximizeSum(a1, 5, 3), 18);

    int a2[] = {5, 5, 5};
    CHECK_EQ_INT(maximizeSum(a2, 3, 2), 11);

    int a3[] = {1};
    CHECK_EQ_INT(maximizeSum(a3, 1, 1), 1);

    int a4[] = {9, 7, 5};
    CHECK_EQ_INT(maximizeSum(a4, 3, 3), 30);

    int a5[] = {100};
    CHECK_EQ_INT(maximizeSum(a5, 1, 100), 14950);

    puts("2656. Maximum Sum With Exactly K Elements: OK");
    return 0;
}
