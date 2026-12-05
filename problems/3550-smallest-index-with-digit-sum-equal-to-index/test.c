#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int smallestIndex(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 3, 2};
    CHECK_EQ_INT(smallestIndex(a1, 3), 2);

    int a2[] = {1, 10, 11};
    CHECK_EQ_INT(smallestIndex(a2, 3), 1);

    int a3[] = {1, 2, 3};
    CHECK_EQ_INT(smallestIndex(a3, 3), -1);

    int a4[] = {0, 1, 2};
    CHECK_EQ_INT(smallestIndex(a4, 3), 0);

    puts("3550. Smallest Index With Digit Sum Equal to Index: OK");
    return 0;
}
