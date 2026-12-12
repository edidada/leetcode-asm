#include "test_util.h"

int maximumANDSum(int *nums, int numsSize, int numSlots);

int main(void)
{
    int a1[] = {1, 2, 3, 4, 5, 6};
    CHECK_EQ_INT(maximumANDSum(a1, 6, 3), 9);

    int a2[] = {1, 3, 10, 4, 7, 1};
    CHECK_EQ_INT(maximumANDSum(a2, 6, 9), 24);

    int a3[] = {1, 1};
    CHECK_EQ_INT(maximumANDSum(a3, 2, 1), 2);

    int a4[] = {5};
    CHECK_EQ_INT(maximumANDSum(a4, 1, 1), 1);

    puts("2172. Maximum AND Sum of Array: OK");
    return 0;
}
