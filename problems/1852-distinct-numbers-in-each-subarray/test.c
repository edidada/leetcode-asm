#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *distinctNumbers(int *nums, int numsSize, int k, int *returnSize);

static void check_case(int *nums, int n, int k, int *expected, int expected_n)
{
    int return_size = -1;
    int *result = distinctNumbers(nums, n, k, &return_size);
    CHECK_EQ_INT(return_size, expected_n);
    CHECK_INT_ARRAY(result, expected, expected_n);
}

int main(void)
{
    int a1[] = {1, 2, 3, 2, 1};
    int e1[] = {2, 3, 3};
    check_case(a1, 5, 3, e1, 3);

    int a2[] = {1, 1, 1, 1};
    int e2[] = {1, 1, 1};
    check_case(a2, 4, 2, e2, 3);

    int a3[] = {1, 2, 3, 4, 5};
    int e3[] = {1, 1, 1, 1, 1};
    check_case(a3, 5, 1, e3, 5);

    int a4[] = {7};
    int e4[] = {1};
    check_case(a4, 1, 1, e4, 1);

    int a5[] = {1, 2, 1, 2};
    int e5[] = {2, 2, 2};
    check_case(a5, 4, 2, e5, 3);

    puts("1852. Distinct Numbers in Each Subarray: OK");
    return 0;
}
