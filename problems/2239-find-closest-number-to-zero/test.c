#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int findClosestNumber(int *nums, int numsSize);

int main(void)
{
    int a1[] = {-4, -2, 1, 4, 8};
    CHECK_EQ_INT(findClosestNumber(a1, 5), 1);

    int a2[] = {2, -1, 1};
    CHECK_EQ_INT(findClosestNumber(a2, 3), 1);

    int a3[] = {-1, 1};
    CHECK_EQ_INT(findClosestNumber(a3, 2), 1);

    int a4[] = {-2, -1};
    CHECK_EQ_INT(findClosestNumber(a4, 2), -1);

    int a5[] = {5};
    CHECK_EQ_INT(findClosestNumber(a5, 1), 5);

    int a6[] = {-100, -50, 50, 100};
    CHECK_EQ_INT(findClosestNumber(a6, 4), 50);

    puts("2239. Find Closest Number to Zero: OK");
    return 0;
}
