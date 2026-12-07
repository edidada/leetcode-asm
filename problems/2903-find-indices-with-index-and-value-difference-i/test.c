#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *findIndices(int *nums, int numsSize, int indexDifference,
                 int valueDifference, int *returnSize);

static void check_case(int *nums, int n, int index_difference,
                       int value_difference, int *expected)
{
    int return_size = -1;
    int *result = findIndices(nums, n, index_difference, value_difference,
                              &return_size);
    CHECK_EQ_INT(return_size, 2);
    CHECK_INT_ARRAY(result, expected, 2);
}

int main(void)
{
    int a1[] = {5, 1, 4, 1};
    int e1[] = {0, 3};
    check_case(a1, 4, 2, 4, e1);

    int a2[] = {2, 1};
    int e2[] = {0, 0};
    check_case(a2, 2, 0, 0, e2);

    int a3[] = {1, 2, 3};
    int e3[] = {-1, -1};
    check_case(a3, 3, 2, 4, e3);

    int a4[] = {7, 8, 9};
    int e4[] = {0, 2};
    check_case(a4, 3, 1, 2, e4);

    puts("2903. Find Indices With Index and Value Difference I: OK");
    return 0;
}
