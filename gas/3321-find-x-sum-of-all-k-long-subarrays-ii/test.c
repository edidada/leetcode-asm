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

    int a2[] = {5, 5, 5, 5};
    int e2[] = {15, 15};
    check_case(a2, 4, 3, 2, e2, 2);

    int a3[] = {1, 2, 1, 2};
    int e3[] = {3, 3, 3};
    check_case(a3, 4, 2, 2, e3, 3);

    int a4[] = {7};
    int e4[] = {7};
    check_case(a4, 1, 1, 3, e4, 1);

    int a5[] = {1000000000, 1, 1, 1000000000, 2};
    int e5[] = {1000000000, 2, 1000000000, 1000000000};
    check_case(a5, 5, 2, 1, e5, 4);

    puts("3321. Find X-Sum of All K-Long Subarrays II: OK");
    return 0;
}
