#include "test_util.h"

int subarrayGCD(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {9, 3, 1, 2, 6, 3};
    CHECK_EQ_INT(subarrayGCD(a1, 6, 3), 4);

    int a2[] = {4};
    CHECK_EQ_INT(subarrayGCD(a2, 1, 1), 0);

    int a3[] = {6, 10, 15};
    CHECK_EQ_INT(subarrayGCD(a3, 3, 5), 1);

    int a4[] = {2, 4, 8};
    CHECK_EQ_INT(subarrayGCD(a4, 3, 2), 3);

    puts("2447. Number of Subarrays With GCD Equal to K: OK");
    return 0;
}
