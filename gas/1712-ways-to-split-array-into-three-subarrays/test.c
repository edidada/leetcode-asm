#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int waysToSplit(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 1, 1};
    CHECK_EQ_INT(waysToSplit(a1, 3), 1);

    int a2[] = {1, 2, 2, 2, 5, 0};
    CHECK_EQ_INT(waysToSplit(a2, 6), 3);

    int a3[] = {3, 2, 1};
    CHECK_EQ_INT(waysToSplit(a3, 3), 0);

    int a4[] = {0, 0, 0, 0};
    CHECK_EQ_INT(waysToSplit(a4, 4), 3);

    int a5[] = {1, 1, 1, 1, 1, 1};
    CHECK_EQ_INT(waysToSplit(a5, 6), 3);

    puts("1712. Ways to Split Array Into Three Subarrays: OK");
    return 0;
}
