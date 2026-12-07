#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int totalSteps(int *nums, int numsSize);

int main(void)
{
    int a1[] = {5, 3, 4, 4, 7, 3, 6, 11, 8, 5, 11};
    CHECK_EQ_INT(totalSteps(a1, 11), 3);

    int a2[] = {4, 5, 7, 7, 13};
    CHECK_EQ_INT(totalSteps(a2, 5), 0);

    int a3[] = {5, 1, 2, 3, 4};
    CHECK_EQ_INT(totalSteps(a3, 5), 4);

    int a4[] = {3, 2, 1};
    CHECK_EQ_INT(totalSteps(a4, 3), 1);

    int a5[] = {3, 3, 3};
    CHECK_EQ_INT(totalSteps(a5, 3), 0);

    puts("2289. Steps to Make Array Non-decreasing: OK");
    return 0;
}
