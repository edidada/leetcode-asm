#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *sortEvenOdd(int *nums, int numsSize, int *returnSize);

static void check_case(int *nums, int n, int *expected)
{
    int return_size = -1;
    int *result = sortEvenOdd(nums, n, &return_size);
    CHECK_EQ_INT(return_size, n);
    CHECK_INT_ARRAY(result, expected, n);
}

int main(void)
{
    int a1[] = {4, 1, 2, 3};
    int e1[] = {2, 3, 4, 1};
    check_case(a1, 4, e1);

    int a2[] = {2, 1};
    int e2[] = {2, 1};
    check_case(a2, 2, e2);

    int a3[] = {1};
    int e3[] = {1};
    check_case(a3, 1, e3);

    int a4[] = {5, 7, 3, 9, 1};
    int e4[] = {1, 9, 3, 7, 5};
    check_case(a4, 5, e4);

    int a5[] = {6, 4, 2, 1, 3, 5};
    int e5[] = {2, 5, 3, 4, 6, 1};
    check_case(a5, 6, e5);

    puts("2164. Sort Even and Odd Indices Independently: OK");
    return 0;
}
