#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *smallerNumbersThanCurrent(int *nums, int numsSize, int *returnSize);

static void check_case(int *nums, int n, int *expected)
{
    int return_size = -1;
    int *result = smallerNumbersThanCurrent(nums, n, &return_size);
    CHECK_EQ_INT(return_size, n);
    CHECK_INT_ARRAY(result, expected, n);
}

int main(void)
{
    int a1[] = {8, 1, 2, 2, 3};
    int e1[] = {4, 0, 1, 1, 3};
    check_case(a1, 5, e1);

    int a2[] = {6, 5, 4, 8};
    int e2[] = {2, 1, 0, 3};
    check_case(a2, 4, e2);

    int a3[] = {7, 7, 7, 7};
    int e3[] = {0, 0, 0, 0};
    check_case(a3, 4, e3);

    int a4[] = {0};
    int e4[] = {0};
    check_case(a4, 1, e4);

    int a5[] = {5, 4, 3, 2, 1};
    int e5[] = {4, 3, 2, 1, 0};
    check_case(a5, 5, e5);

    puts("1365. How Many Numbers Are Smaller Than the Current Number: OK");
    return 0;
}
