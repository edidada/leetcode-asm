#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int closestCost(int *baseCosts, int baseCostsSize,
                int *toppingCosts, int toppingCostsSize, int target);

int main(void)
{
    int b1[] = {1, 7};
    int t1[] = {3, 4};
    CHECK_EQ_INT(closestCost(b1, 2, t1, 2, 10), 10);

    int b2[] = {2, 3};
    int t2[] = {4, 5, 100};
    CHECK_EQ_INT(closestCost(b2, 2, t2, 3, 18), 17);

    int b3[] = {3, 10};
    int t3[] = {2, 5};
    CHECK_EQ_INT(closestCost(b3, 2, t3, 2, 9), 8);

    int b4[] = {10};
    int t4[] = {1};
    CHECK_EQ_INT(closestCost(b4, 1, t4, 1, 1), 10);

    int b5[] = {1};
    int t5[] = {2};
    CHECK_EQ_INT(closestCost(b5, 1, t5, 1, 2), 1);

    puts("1774. Closest Dessert Cost: OK");
    return 0;
}
