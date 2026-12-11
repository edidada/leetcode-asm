#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long minCost(int *nums, int numsSize, int *costs, int costsSize);

int main(void)
{
    int n1[] = {3, 2, 4, 4, 1};
    int c1[] = {3, 7, 6, 4, 2};
    CHECK_EQ_INT(minCost(n1, 5, c1, 5), 8);

    int n2[] = {0, 1, 2};
    int c2[] = {1, 1, 1};
    CHECK_EQ_INT(minCost(n2, 3, c2, 3), 2);

    int n3[] = {1, 0};
    int c3[] = {5, 3};
    CHECK_EQ_INT(minCost(n3, 2, c3, 2), 3);

    int n4[] = {2, 1, 3};
    int c4[] = {1, 2, 3};
    CHECK_EQ_INT(minCost(n4, 3, c4, 3), 3);

    int n5[] = {7};
    int c5[] = {9};
    CHECK_EQ_INT(minCost(n5, 1, c5, 1), 0);

    puts("2297. Jump Game VIII: OK");
    return 0;
}
