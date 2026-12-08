#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximumLength(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3, 4};
    int a2[] = {1, 2, 3, 4, 5};
    int a3[] = {1, 3};
    int a4[] = {1, 2, 1, 2};
    int a5[] = {2, 2, 2};
    int a6[] = {1, 1, 1};

    CHECK_EQ_INT(maximumLength(a1, 4), 4);
    CHECK_EQ_INT(maximumLength(a2, 5), 5);
    CHECK_EQ_INT(maximumLength(a3, 2), 2);
    CHECK_EQ_INT(maximumLength(a4, 4), 4);
    CHECK_EQ_INT(maximumLength(a5, 3), 3);
    CHECK_EQ_INT(maximumLength(a6, 3), 3);

    puts("3201. Find the Maximum Length of Valid Subsequence I: OK");
    return 0;
}
