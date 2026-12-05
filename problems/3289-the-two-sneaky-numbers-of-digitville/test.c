#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *getSneakyNumbers(int *nums, int numsSize, int *returnSize);

static void check_case(int *nums, int n, int *expected, int expected_n)
{
    int return_size = -1;
    int *result = getSneakyNumbers(nums, n, &return_size);
    CHECK_EQ_INT(return_size, expected_n);
    CHECK_INT_ARRAY(result, expected, expected_n);
}

int main(void)
{
    int a1[] = {0, 1, 1, 0};
    int e1[] = {0, 1};
    check_case(a1, 4, e1, 2);

    int a2[] = {0, 3, 2, 1, 3, 2};
    int e2[] = {2, 3};
    check_case(a2, 6, e2, 2);

    int a3[] = {7, 1, 5, 4, 3, 4, 6, 0, 9, 5, 8, 2};
    int e3[] = {4, 5};
    check_case(a3, 12, e3, 2);

    puts("3289. The Two Sneaky Numbers of Digitville: OK");
    return 0;
}
