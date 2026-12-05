#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximumCount(int *nums, int numsSize);

int main(void)
{
    int a1[] = {-2, -1, -1, 1, 2, 3};
    CHECK_EQ_INT(maximumCount(a1, 6), 3);

    int a2[] = {5, 20, 66, 1314};
    CHECK_EQ_INT(maximumCount(a2, 4), 4);

    int a3[] = {-3, -2, -1, 0, 0, 1, 2};
    CHECK_EQ_INT(maximumCount(a3, 7), 3);

    int a4[] = {0, 0, 0};
    CHECK_EQ_INT(maximumCount(a4, 3), 0);

    int a5[] = {-1};
    CHECK_EQ_INT(maximumCount(a5, 1), 1);

    int a6[] = {1};
    CHECK_EQ_INT(maximumCount(a6, 1), 1);

    puts("2529. Maximum Count of Positive Integer and Negative Integer: OK");
    return 0;
}
