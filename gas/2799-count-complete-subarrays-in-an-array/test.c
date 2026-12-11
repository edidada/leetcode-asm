#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countCompleteSubarrays(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 3, 1, 2, 2};
    CHECK_EQ_INT(countCompleteSubarrays(a1, 5), 4);

    int a2[] = {5, 5, 5, 5};
    CHECK_EQ_INT(countCompleteSubarrays(a2, 4), 10);

    int a3[] = {1, 2, 3};
    CHECK_EQ_INT(countCompleteSubarrays(a3, 3), 1);

    int a4[] = {1, 2, 1, 2};
    CHECK_EQ_INT(countCompleteSubarrays(a4, 4), 6);

    int a5[] = {7};
    CHECK_EQ_INT(countCompleteSubarrays(a5, 1), 1);

    puts("2799. Count Complete Subarrays in an Array: OK");
    return 0;
}
