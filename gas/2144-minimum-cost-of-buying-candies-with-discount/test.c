#include "test_util.h"

int minimumCost(int *cost, int costSize);

int main(void)
{
    int a1[] = {1, 2, 3};
    CHECK_EQ_INT(minimumCost(a1, 3), 5);

    int a2[] = {6, 5, 7, 9, 2, 2};
    CHECK_EQ_INT(minimumCost(a2, 6), 23);

    int a3[] = {5, 5};
    CHECK_EQ_INT(minimumCost(a3, 2), 10);

    puts("2144. Minimum Cost of Buying Candies With Discount: OK");
    return 0;
}
