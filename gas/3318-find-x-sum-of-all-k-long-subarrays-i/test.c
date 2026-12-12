#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *findXSum(int *nums, int numsSize, int k, int x, int *returnSize);

static void check_case(int *nums, int n, int k, int x, const int *expected, int m)
{
    int return_size = -1;
    int *result = findXSum(nums, n, k, x, &return_size);
    CHECK_EQ_INT(return_size, m);
    CHECK_INT_ARRAY(result, expected, m);
}

int main(void)
{
    int a1[] = {1, 1, 2, 2, 3, 4, 2, 3};
    int e1[] = {6, 10, 12};
    check_case(a1, 8, 6, 2, e1, 3);

    int a2[] = {1, 1, 1};
    int e2[] = {2, 2};
    check_case(a2, 3, 2, 1, e2, 2);

    int a3[] = {9};
    int e3[] = {9};
    check_case(a3, 1, 1, 1, e3, 1);

    int a4[] = {1, 2, 3, 4};
    int e4[] = {6, 9};
    check_case(a4, 4, 3, 3, e4, 2);

    puts("3318. Find X-Sum of All K-Long Subarrays I: OK");
    return 0;
}
