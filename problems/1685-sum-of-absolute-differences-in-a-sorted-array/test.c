#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int *getSumAbsoluteDifferences(int *nums, int numsSize, int *returnSize);

static void check_case(int *nums, int n, int *expected)
{
    int return_size = -1;
    int *result = getSumAbsoluteDifferences(nums, n, &return_size);
    CHECK_EQ_INT(return_size, n);
    CHECK_INT_ARRAY(result, expected, n);
}

int main(void)
{
    int a1[] = {2, 3, 5};
    int e1[] = {4, 3, 5};
    check_case(a1, 3, e1);

    int a2[] = {1, 4, 6, 8, 10};
    int e2[] = {24, 15, 13, 15, 21};
    check_case(a2, 5, e2);

    int a3[] = {7};
    int e3[] = {0};
    check_case(a3, 1, e3);

    puts("1685. Sum of Absolute Differences in a Sorted Array: OK");
    return 0;
}
