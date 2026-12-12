#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int largestInteger(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {3, 9, 2, 1, 7};
    CHECK_EQ_INT(largestInteger(a1, 5, 3), 7);

    int a2[] = {3, 9, 7, 2, 1, 7};
    CHECK_EQ_INT(largestInteger(a2, 6, 4), 3);

    int a3[] = {0, 0};
    CHECK_EQ_INT(largestInteger(a3, 2, 1), -1);

    int a4[] = {5};
    CHECK_EQ_INT(largestInteger(a4, 1, 1), 5);

    int a5[] = {1, 2, 3};
    CHECK_EQ_INT(largestInteger(a5, 3, 2), 3);

    int a6[] = {1, 2, 3};
    CHECK_EQ_INT(largestInteger(a6, 3, 3), 3);

    int a7[] = {4, 4, 1};
    CHECK_EQ_INT(largestInteger(a7, 3, 2), 1);

    int a8[] = {2, 2};
    CHECK_EQ_INT(largestInteger(a8, 2, 2), 2);

    puts("3471. Find the Largest Almost Missing Integer: OK");
    return 0;
}
