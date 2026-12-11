#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *separateDigits(int *nums, int numsSize, int *returnSize);

static void check_case(int *nums, int n, int *expected, int expected_size)
{
    int return_size = -1;
    int *result = separateDigits(nums, n, &return_size);
    CHECK_EQ_INT(return_size, expected_size);
    CHECK_INT_ARRAY(result, expected, expected_size);
}

int main(void)
{
    int a1[] = {13, 25, 83, 77};
    int e1[] = {1, 3, 2, 5, 8, 3, 7, 7};
    check_case(a1, 4, e1, 8);

    int a2[] = {7, 1, 3, 9};
    int e2[] = {7, 1, 3, 9};
    check_case(a2, 4, e2, 4);

    int a3[] = {10, 20};
    int e3[] = {1, 0, 2, 0};
    check_case(a3, 2, e3, 4);

    int a4[] = {0};
    int e4[] = {0};
    check_case(a4, 1, e4, 1);

    int a5[] = {123, 456};
    int e5[] = {1, 2, 3, 4, 5, 6};
    check_case(a5, 2, e5, 6);

    int a6[] = {100000};
    int e6[] = {1, 0, 0, 0, 0, 0};
    check_case(a6, 1, e6, 6);

    puts("2553. Separate the Digits in an Array: OK");
    return 0;
}
