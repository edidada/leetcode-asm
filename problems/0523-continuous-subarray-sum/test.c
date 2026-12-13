#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {23, 2, 4, 6, 7};
    CHECK(checkSubarraySum(a1, 5, 6));

    int a2[] = {23, 2, 6, 4, 7};
    CHECK(checkSubarraySum(a2, 5, 6));

    int a3[] = {23, 2, 6, 4, 7};
    CHECK(!checkSubarraySum(a3, 5, 13));

    int a4[] = {5, 0, 0, 0};
    CHECK(checkSubarraySum(a4, 4, 3));

    int a5[] = {0, 1, 0};
    CHECK(!checkSubarraySum(a5, 3, 1));

    puts("523. Continuous Subarray Sum: OK");
    return 0;
}