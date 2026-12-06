#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int minDifference(int *nums, int numsSize);

int main(void)
{
    int a1[] = {5, 3, 2, 4};
    CHECK_EQ_INT(minDifference(a1, 4), 0);

    int a2[] = {1, 5, 0, 10, 14};
    CHECK_EQ_INT(minDifference(a2, 5), 1);

    int a3[] = {6, 6, 0, 1, 1, 4, 6};
    CHECK_EQ_INT(minDifference(a3, 7), 2);

    int a4[] = {1, 1, 1, 1};
    CHECK_EQ_INT(minDifference(a4, 4), 0);

    int a5[] = {1};
    CHECK_EQ_INT(minDifference(a5, 1), 0);

    int a6[] = {-1, 3, 5, 7, 9, 11};
    CHECK_EQ_INT(minDifference(a6, 6), 4);

    puts("1509. Minimum Difference Between Largest and Smallest Value in "
         "Three Moves: OK");
    return 0;
}
