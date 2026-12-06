#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *getAverages(int *nums, int numsSize, int k, int *returnSize);

static void check_case(int *nums, int n, int k, int *expected)
{
    int return_size = -1;
    int *result = getAverages(nums, n, k, &return_size);
    CHECK_EQ_INT(return_size, n);
    CHECK_INT_ARRAY(result, expected, n);
}

int main(void)
{
    int a1[] = {7, 4, 3, 9, 1, 8, 5, 2, 6};
    int e1[] = {-1, -1, -1, 5, 4, 4, -1, -1, -1};
    check_case(a1, 9, 3, e1);

    int a2[] = {100000};
    int e2[] = {100000};
    check_case(a2, 1, 0, e2);

    int a3[] = {8};
    int e3[] = {-1};
    check_case(a3, 1, 100000, e3);

    int a4[] = {1, 2, 3};
    int e4[] = {1, 2, 3};
    check_case(a4, 3, 0, e4);

    int a5[] = {-7, 3, 4};
    int e5[] = {-1, 0, -1};
    check_case(a5, 3, 1, e5);

    puts("2090. K Radius Subarray Averages: OK");
    return 0;
}
