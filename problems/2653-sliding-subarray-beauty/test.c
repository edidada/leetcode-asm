#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int *getSubarrayBeauty(int *nums, int numsSize, int k, int x, int *returnSize);

static void check_case(int *nums, int n, int k, int x, const int *expected)
{
    int return_size = -1;
    int *result = getSubarrayBeauty(nums, n, k, x, &return_size);
    CHECK_EQ_INT(return_size, n - k + 1);
    CHECK_INT_ARRAY(result, expected, n - k + 1);
}

int main(void)
{
    int a1[] = {1, -1, -3, -2, 3};
    int e1[] = {-1, -2, -2};
    check_case(a1, 5, 3, 2, e1);

    int a2[] = {1, 2, 3, 4};
    int e2[] = {0, 0, 0, 0};
    check_case(a2, 4, 1, 1, e2);

    int a3[] = {-1, -2, -3, -4};
    int e3[] = {-2, -3, -4};
    check_case(a3, 4, 2, 1, e3);

    int a4[] = {-50, 50, -50};
    int e4[] = {0, 0};
    check_case(a4, 3, 2, 2, e4);

    puts("2653. Sliding Subarray Beauty: OK");
    return 0;
}
