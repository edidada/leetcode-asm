#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long countSubarrays(int *nums, int numsSize, long long k);

int main(void)
{
    int a1[] = {2, 1, 4, 3, 5};
    CHECK_EQ_INT(countSubarrays(a1, 5, 10), 6);

    int a2[] = {1, 2, 3};
    CHECK_EQ_INT(countSubarrays(a2, 3, 10), 4);

    int a3[] = {1, 1, 1};
    CHECK_EQ_INT(countSubarrays(a3, 3, 5), 5);

    int a4[] = {1, 1, 1};
    CHECK_EQ_INT(countSubarrays(a4, 3, 3), 3);

    int a5[] = {5};
    CHECK_EQ_INT(countSubarrays(a5, 1, 25), 1);

    int a6[] = {5};
    CHECK_EQ_INT(countSubarrays(a6, 1, 5), 0);

    puts("2302. Count Subarrays With Score Less Than K: OK");
    return 0;
}
