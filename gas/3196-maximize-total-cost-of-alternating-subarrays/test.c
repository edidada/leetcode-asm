#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long maximumTotalCost(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, -2, 3, 4};
    int a2[] = {1, 2, 3};
    int a3[] = {-1, -2, -3};
    int a4[] = {5};
    int a5[] = {2, -1, 2};

    CHECK_EQ_INT(maximumTotalCost(a1, 4), 10);
    CHECK_EQ_INT(maximumTotalCost(a2, 3), 6);
    CHECK_EQ_INT(maximumTotalCost(a3, 3), 0);
    CHECK_EQ_INT(maximumTotalCost(a4, 1), 5);
    CHECK_EQ_INT(maximumTotalCost(a5, 3), 5);

    puts("3196. Maximize Total Cost of Alternating Subarrays: OK");
    return 0;
}
