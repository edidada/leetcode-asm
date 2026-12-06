#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximumScore(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {1, 4, 3, 7, 4, 5};
    CHECK_EQ_INT(maximumScore(a1, 6, 3), 15);

    int a2[] = {5, 5, 4, 5, 4, 1, 1, 1};
    CHECK_EQ_INT(maximumScore(a2, 8, 0), 20);

    int a3[] = {1};
    CHECK_EQ_INT(maximumScore(a3, 1, 0), 1);

    int a4[] = {2, 3, 4, 5};
    CHECK_EQ_INT(maximumScore(a4, 4, 1), 9);

    int a5[] = {1, 2, 3};
    CHECK_EQ_INT(maximumScore(a5, 3, 2), 4);

    puts("1793. Maximum Score of a Good Subarray: OK");
    return 0;
}
