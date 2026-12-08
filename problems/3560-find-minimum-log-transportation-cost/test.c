#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long minCuttingCost(int n, int m, int k);

int main(void)
{
    CHECK_EQ_INT(minCuttingCost(2, 3, 4), 0);
    CHECK_EQ_INT(minCuttingCost(5, 3, 4), 4);
    CHECK_EQ_INT(minCuttingCost(5, 5, 5), 0);
    CHECK_EQ_INT(minCuttingCost(10, 4, 6), 24);
    CHECK_EQ_INT(minCuttingCost(1, 1, 1), 0);
    CHECK_EQ_INT(minCuttingCost(100000, 1, 100000), 0);

    puts("3560. Find Minimum Log Transportation Cost: OK");
    return 0;
}
