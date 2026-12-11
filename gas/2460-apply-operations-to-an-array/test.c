#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *applyOperations(int *nums, int numsSize, int *returnSize);

static void check_case(int *nums, int n, int *expected, int expected_n)
{
    int return_size = -1;
    int *result = applyOperations(nums, n, &return_size);
    CHECK_EQ_INT(return_size, expected_n);
    CHECK_INT_ARRAY(result, expected, expected_n);
}

int main(void)
{
    int a1[] = {1, 2, 2, 1, 1, 0};
    int e1[] = {1, 4, 2, 0, 0, 0};
    check_case(a1, 6, e1, 6);

    int a2[] = {0, 1};
    int e2[] = {1, 0};
    check_case(a2, 2, e2, 2);

    int a3[] = {1, 0, 2, 0, 0, 1};
    int e3[] = {1, 2, 1, 0, 0, 0};
    check_case(a3, 6, e3, 6);

    int a4[] = {4, 4, 4, 4};
    int e4[] = {8, 8, 0, 0};
    check_case(a4, 4, e4, 4);

    int a5[] = {2, 2, 2};
    int e5[] = {4, 2, 0};
    check_case(a5, 3, e5, 3);

    int a6[] = {0};
    int e6[] = {0};
    check_case(a6, 1, e6, 1);

    int a7[] = {0, 0, 0};
    int e7[] = {0, 0, 0};
    check_case(a7, 3, e7, 3);

    puts("2460. Apply Operations to an Array: OK");
    return 0;
}
