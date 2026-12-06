#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countNicePairs(int *nums, int numsSize);

int main(void)
{
    int a1[] = {42, 11, 1, 97};
    CHECK_EQ_INT(countNicePairs(a1, 4), 2);

    int a2[] = {13, 10, 35, 24, 76};
    CHECK_EQ_INT(countNicePairs(a2, 5), 4);

    int a3[] = {1};
    CHECK_EQ_INT(countNicePairs(a3, 1), 0);

    int a4[] = {11, 11, 11};
    CHECK_EQ_INT(countNicePairs(a4, 3), 3);

    int a5[] = {123, 321};
    CHECK_EQ_INT(countNicePairs(a5, 2), 0);

    int a6[] = {1, 1, 1, 1};
    CHECK_EQ_INT(countNicePairs(a6, 4), 6);

    puts("1814. Count Nice Pairs in an Array: OK");
    return 0;
}
