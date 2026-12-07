#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int longestSquareStreak(int *nums, int numsSize);

int main(void)
{
    int a1[] = {4, 3, 6, 16, 8, 2};
    CHECK_EQ_INT(longestSquareStreak(a1, 6), 3);

    int a2[] = {2, 3, 5};
    CHECK_EQ_INT(longestSquareStreak(a2, 3), -1);

    int a3[] = {2, 4, 16, 256};
    CHECK_EQ_INT(longestSquareStreak(a3, 4), 4);

    int a4[] = {1, 2, 4};
    CHECK_EQ_INT(longestSquareStreak(a4, 3), 2);

    int a5[] = {100000};
    CHECK_EQ_INT(longestSquareStreak(a5, 1), -1);

    int a6[] = {3, 9, 81, 6561};
    CHECK_EQ_INT(longestSquareStreak(a6, 4), 4);

    int a7[] = {2, 2, 4};
    CHECK_EQ_INT(longestSquareStreak(a7, 3), 2);

    puts("2501. Longest Square Streak in an Array: OK");
    return 0;
}
