#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int countSubarrays(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 1, 4};
    CHECK_EQ_INT(countSubarrays(a1, 3), 1);

    int a2[] = {1, 2, 3};
    CHECK_EQ_INT(countSubarrays(a2, 3), 0);

    int a3[] = {3, 2, 10};
    CHECK_EQ_INT(countSubarrays(a3, 3), 1);

    int a4[] = {1, 1, 4, 5, 6};
    CHECK_EQ_INT(countSubarrays(a4, 5), 1);

    int a5[] = {1, 2};
    CHECK_EQ_INT(countSubarrays(a5, 2), 0);

    int a6[] = {1, 1, 4, 1, 1, 4};
    CHECK_EQ_INT(countSubarrays(a6, 6), 2);

    puts("3392. Count Subarrays of Length Three With a Condition: OK");
    return 0;
}
