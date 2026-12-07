#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumCost(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3, 12};
    CHECK_EQ_INT(minimumCost(a1, 4), 6);

    int a2[] = {5, 4, 3};
    CHECK_EQ_INT(minimumCost(a2, 3), 12);

    int a3[] = {10, 3, 1, 1};
    CHECK_EQ_INT(minimumCost(a3, 4), 12);

    int a4[] = {1, 1, 1};
    CHECK_EQ_INT(minimumCost(a4, 3), 3);

    puts("3010. Divide an Array Into Subarrays With Minimum Cost I: OK");
    return 0;
}
