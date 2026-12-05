#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *numberOfPairs(int *nums, int numsSize, int *returnSize);

static void check_case(int *nums, int n, int *expected, int expected_n)
{
    int return_size = -1;
    int *result = numberOfPairs(nums, n, &return_size);
    CHECK_EQ_INT(return_size, expected_n);
    CHECK_INT_ARRAY(result, expected, expected_n);
}

int main(void)
{
    int a1[] = {1, 3, 2, 1, 1, 3, 3, 3, 3};
    int e1[] = {3, 1};
    check_case(a1, 9, e1, 2);

    int a2[] = {1, 1};
    int e2[] = {1, 0};
    check_case(a2, 2, e2, 2);

    int a3[] = {0};
    int e3[] = {0, 1};
    check_case(a3, 1, e3, 2);

    int a4[] = {1, 2, 3};
    int e4[] = {0, 3};
    check_case(a4, 3, e4, 2);

    int a5[] = {4, 4, 4, 4};
    int e5[] = {2, 0};
    check_case(a5, 4, e5, 2);

    int a6[] = {0, 1, 7, 0, 1, 7};
    int e6[] = {3, 0};
    check_case(a6, 6, e6, 2);

    puts("2341. Maximum Number of Pairs in Array: OK");
    return 0;
}
