#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximumPrimeDifference(int *nums, int numsSize);

int main(void)
{
    int a1[] = {4, 2, 9, 5, 3};
    CHECK_EQ_INT(maximumPrimeDifference(a1, 5), 3);

    int a2[] = {1, 2, 3, 4};
    CHECK_EQ_INT(maximumPrimeDifference(a2, 4), 1);

    int a3[] = {2, 3, 5, 7};
    CHECK_EQ_INT(maximumPrimeDifference(a3, 4), 3);

    int a4[] = {4, 8, 2, 8};
    CHECK_EQ_INT(maximumPrimeDifference(a4, 4), 0);

    puts("3115. Maximum Prime Difference: OK");
    return 0;
}
