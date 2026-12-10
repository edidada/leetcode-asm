#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countHillValley(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 4, 1, 1, 6, 5};
    CHECK_EQ_INT(countHillValley(a1, 6), 3);

    int a2[] = {6, 6, 5, 5, 4, 1};
    CHECK_EQ_INT(countHillValley(a2, 6), 0);

    int a3[] = {1};
    CHECK_EQ_INT(countHillValley(a3, 1), 0);

    int a4[] = {2, 1, 2};
    CHECK_EQ_INT(countHillValley(a4, 3), 1);

    int a5[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(countHillValley(a5, 5), 0);

    int a6[] = {5, 4, 3, 2, 1, 2, 3, 4, 5};
    CHECK_EQ_INT(countHillValley(a6, 9), 1);

    puts("2210. Count Hills and Valleys in an Array: OK");
    return 0;
}
