#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int maximumDifference(int *nums, int numsSize);

int main(void)
{
    int a1[] = {7, 1, 5, 4};
    CHECK_EQ_INT(maximumDifference(a1, 4), 4);

    int a2[] = {9, 4, 3, 2};
    CHECK_EQ_INT(maximumDifference(a2, 4), -1);

    int a3[] = {1, 5, 2, 10};
    CHECK_EQ_INT(maximumDifference(a3, 4), 9);

    int a4[] = {1, 2, 3, 4};
    CHECK_EQ_INT(maximumDifference(a4, 4), 3);

    int a5[] = {2, 2, 2};
    CHECK_EQ_INT(maximumDifference(a5, 3), -1);

    int a6[] = {10, 1, 9};
    CHECK_EQ_INT(maximumDifference(a6, 3), 8);

    puts("2016. Maximum Difference Between Increasing Elements: OK");
    return 0;
}
