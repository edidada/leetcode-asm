#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int alternatingSum(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3, 4};
    CHECK_EQ_INT(alternatingSum(a1, 4), -2);

    int a2[] = {5};
    CHECK_EQ_INT(alternatingSum(a2, 1), 5);

    int a3[] = {1, 1};
    CHECK_EQ_INT(alternatingSum(a3, 2), 0);

    int a4[] = {10, 20, 30, 40, 50};
    CHECK_EQ_INT(alternatingSum(a4, 5), 30);

    int a5[] = {-3, 7, -2, 8};
    CHECK_EQ_INT(alternatingSum(a5, 4), -20);

    puts("3701. Compute Alternating Sum: OK");
    return 0;
}
