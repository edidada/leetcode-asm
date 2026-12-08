#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long countSubarrays(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {1, 1, 1};
    int a2[] = {1, 1, 2};
    int a3[] = {0, 0, 0};
    int a4[] = {5, 7, 3};
    int a5[] = {1, 2, 3};

    CHECK_EQ_INT(countSubarrays(a1, 3, 1), 6);
    CHECK_EQ_INT(countSubarrays(a2, 3, 1), 3);
    CHECK_EQ_INT(countSubarrays(a2, 3, 0), 2);
    CHECK_EQ_INT(countSubarrays(a3, 3, 0), 6);
    CHECK_EQ_INT(countSubarrays(a4, 3, 5), 2);
    CHECK_EQ_INT(countSubarrays(a5, 3, 2), 2);

    puts("3209. Number of Subarrays With AND Value of K: OK");
    return 0;
}
