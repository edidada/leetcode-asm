#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int minCost(int *nums, int numsSize);

int main(void)
{
    int a1[] = {6, 2, 8, 4};
    CHECK_EQ_INT(minCost(a1, 4), 12);

    int a2[] = {2, 1, 3, 3};
    CHECK_EQ_INT(minCost(a2, 4), 5);

    int a3[] = {1};
    CHECK_EQ_INT(minCost(a3, 1), 1);

    int a4[] = {1, 2};
    CHECK_EQ_INT(minCost(a4, 2), 2);

    int a5[] = {1, 2, 3};
    CHECK_EQ_INT(minCost(a5, 3), 4);

    int a6[] = {5, 1, 2, 3};
    CHECK_EQ_INT(minCost(a6, 4), 7);

    puts("3469. Find Minimum Cost to Remove Array Elements: OK");
    return 0;
}
