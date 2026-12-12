#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximumLength(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {1, 2, 3, 4, 5};
    int a2[] = {1, 4, 2, 3, 5};
    int a3[] = {5};
    int a4[] = {2, 2, 2};
    int a5[] = {3, 3, 3, 3};

    CHECK_EQ_INT(maximumLength(a1, 5, 2), 5);
    CHECK_EQ_INT(maximumLength(a1, 5, 1), 5);
    CHECK_EQ_INT(maximumLength(a2, 5, 3), 3);
    CHECK_EQ_INT(maximumLength(a3, 1, 100), 1);
    CHECK_EQ_INT(maximumLength(a4, 3, 4), 3);
    CHECK_EQ_INT(maximumLength(a5, 4, 3), 4);

    puts("3202. Find the Maximum Length of Valid Subsequence II: OK");
    return 0;
}
