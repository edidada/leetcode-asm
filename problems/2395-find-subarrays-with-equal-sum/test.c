#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool findSubarrays(int *nums, int numsSize);

int main(void)
{
    int a1[] = {4, 2, 4, 2};
    CHECK(findSubarrays(a1, 4) == true);

    int a2[] = {1, 2, 3, 4, 5};
    CHECK(findSubarrays(a2, 5) == false);

    int a3[] = {0, 0, 5, 7};
    CHECK(findSubarrays(a3, 4) == false);

    int a4[] = {1, 2, 2, 3};
    CHECK(findSubarrays(a4, 4) == false);

    int a5[] = {0, 0};
    CHECK(findSubarrays(a5, 2) == false);

    int a6[] = {1, 2, 3, 1, 2};
    CHECK(findSubarrays(a6, 5) == true);

    puts("2395. Find Subarrays With Equal Sum: OK");
    return 0;
}
