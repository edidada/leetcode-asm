#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long minCost(int *nums, int numsSize, int *cost, int costSize);

int main(void)
{
    int n1[] = {1, 3, 5, 2};
    int c1[] = {2, 3, 1, 14};
    CHECK_EQ_INT(minCost(n1, 4, c1, 4), 8);

    int n2[] = {2, 2, 2, 2, 2};
    int c2[] = {4, 2, 8, 1, 3};
    CHECK_EQ_INT(minCost(n2, 5, c2, 5), 0);

    int n3[] = {1, 2, 3};
    int c3[] = {1, 1, 1};
    CHECK_EQ_INT(minCost(n3, 3, c3, 3), 2);

    int n4[] = {1000000, 1};
    int c4[] = {1, 1};
    CHECK_EQ_INT(minCost(n4, 2, c4, 2), 999999);

    puts("2448. Minimum Cost to Make Array Equal: OK");
    return 0;
}
