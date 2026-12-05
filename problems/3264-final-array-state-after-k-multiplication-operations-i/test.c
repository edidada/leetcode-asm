#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *getFinalState(int *nums, int numsSize, int k, int multiplier,
                   int *returnSize);

static void check_case(int *nums, int n, int k, int multiplier,
                       int *expected, int expected_n)
{
    int return_size = -1;
    int *result = getFinalState(nums, n, k, multiplier, &return_size);
    CHECK_EQ_INT(return_size, expected_n);
    CHECK_INT_ARRAY(result, expected, expected_n);
}

int main(void)
{
    int a1[] = {2, 1, 3, 5, 6};
    int e1[] = {8, 4, 6, 5, 6};
    check_case(a1, 5, 5, 2, e1, 5);

    int a2[] = {1, 2};
    int e2[] = {16, 8};
    check_case(a2, 2, 3, 4, e2, 2);

    int a3[] = {5};
    int e3[] = {5};
    check_case(a3, 1, 0, 3, e3, 1);

    puts("3264. Final Array State After K Multiplication Operations I: OK");
    return 0;
}
