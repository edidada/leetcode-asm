#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int beautifulSplits(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 1, 1};
    CHECK_EQ_INT(beautifulSplits(a1, 3), 1);

    int a2[] = {1, 2, 3, 4};
    CHECK_EQ_INT(beautifulSplits(a2, 4), 0);

    int a3[] = {1, 1, 1, 1};
    CHECK_EQ_INT(beautifulSplits(a3, 4), 3);

    int a4[] = {1, 1, 2, 1};
    CHECK_EQ_INT(beautifulSplits(a4, 4), 2);

    int a5[] = {1, 1, 1, 1, 1};
    CHECK_EQ_INT(beautifulSplits(a5, 5), 6);

    int a6[] = {5, 5, 5, 5, 5, 5};
    CHECK_EQ_INT(beautifulSplits(a6, 6), 9);

    int a7[] = {1, 2, 1, 2, 1, 2};
    CHECK_EQ_INT(beautifulSplits(a7, 6), 3);

    puts("3388. Count Beautiful Splits in an Array: OK");
    return 0;
}
