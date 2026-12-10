#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int maximumUniqueSubarray(int *nums, int numsSize);

int main(void)
{
    int a1[] = {4, 2, 4, 5, 6};
    CHECK_EQ_INT(maximumUniqueSubarray(a1, 5), 17);

    int a2[] = {5, 2, 1, 2, 5, 2, 1, 2, 5};
    CHECK_EQ_INT(maximumUniqueSubarray(a2, 9), 8);

    int a3[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(maximumUniqueSubarray(a3, 5), 15);

    int a4[] = {10000};
    CHECK_EQ_INT(maximumUniqueSubarray(a4, 1), 10000);

    int a5[] = {1, 1, 1, 1};
    CHECK_EQ_INT(maximumUniqueSubarray(a5, 4), 1);

    puts("1695. Maximum Erasure Value: OK");
    return 0;
}
