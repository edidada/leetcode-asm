#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

long long minCost(int *arr, int arrSize, int *brr, int brrSize, int k);

int main(void)
{
    int a1[] = {1, 2, 3, 4}, b1[] = {6, 7, 8, 9};
    CHECK_EQ_INT(minCost(a1, 4, b1, 4, 1), 20);

    int a2[] = {-1, 3}, b2[] = {1, 2};
    CHECK_EQ_INT(minCost(a2, 2, b2, 2, 1), 3);

    int a3[] = {5, 1}, b3[] = {1, 5};
    CHECK_EQ_INT(minCost(a3, 2, b3, 2, 2), 2);
    CHECK_EQ_INT(minCost(a3, 2, b3, 2, 10), 8);

    int a4[] = {1, 2, 3}, b4[] = {3, 2, 1};
    CHECK_EQ_INT(minCost(a4, 3, b4, 3, 0), 0);

    int a5[] = {1, 1}, b5[] = {2, 2};
    CHECK_EQ_INT(minCost(a5, 2, b5, 2, 5), 2);

    int a6[] = {1}, b6[] = {1, 2};
    CHECK_EQ_INT(minCost(a6, 1, b6, 2, 1), -1);

    int a7[] = {2, 2, 2}, b7[] = {1, 3, 2};
    CHECK_EQ_INT(minCost(a7, 3, b7, 3, 0), 2);

    int a8[] = {7, 1}, b8[] = {4, 9};
    CHECK_EQ_INT(minCost(a8, 2, b8, 2, 3), 8);

    puts("3424. Minimum Cost to Make Arrays Identical: OK");
    return 0;
}
