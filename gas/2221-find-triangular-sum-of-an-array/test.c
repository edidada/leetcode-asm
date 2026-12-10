#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int triangularSum(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(triangularSum(a1, 5), 8);

    int a2[] = {5};
    CHECK_EQ_INT(triangularSum(a2, 1), 5);

    int a3[] = {1, 1, 1};
    CHECK_EQ_INT(triangularSum(a3, 3), 4);

    int a4[] = {1, 2};
    CHECK_EQ_INT(triangularSum(a4, 2), 3);

    int a5[] = {9, 9, 9, 9};
    CHECK_EQ_INT(triangularSum(a5, 4), 2);

    puts("2221. Find Triangular Sum of an Array: OK");
    return 0;
}
