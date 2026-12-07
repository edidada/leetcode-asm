#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int findSmallestInteger(int *nums, int numsSize, int value);

int main(void)
{
    int a1[] = {1, -10, 7, 13, 6, 8};
    CHECK_EQ_INT(findSmallestInteger(a1, 6, 5), 4);

    int a2[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(findSmallestInteger(a2, 5, 1), 5);

    int a3[] = {-1, -2, -3};
    CHECK_EQ_INT(findSmallestInteger(a3, 3, 7), 0);

    int a4[] = {3, 0, 3, 2, 1};
    CHECK_EQ_INT(findSmallestInteger(a4, 5, 4), 4);

    int a5[] = {0};
    CHECK_EQ_INT(findSmallestInteger(a5, 1, 1), 1);

    puts("2598. Smallest Missing Non-negative Integer After Operations: OK");
    return 0;
}
