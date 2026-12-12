#include <stdbool.h>
#include "test_util.h"

long long minimumCost(int cost1, int cost2, int costBoth, int need1, int need2);

int main(void)
{
    CHECK_EQ_INT(minimumCost(3, 2, 1, 3, 2), 3);
    CHECK_EQ_INT(minimumCost(5, 4, 15, 2, 3), 22);
    CHECK_EQ_INT(minimumCost(1, 1, 100, 2, 2), 4);
    CHECK_EQ_INT(minimumCost(1, 1, 1, 3, 5), 5);
    CHECK_EQ_INT(minimumCost(10, 20, 30, 1, 1), 10 + 20);

    puts("3789. Minimum Cost to Acquire Required Items: OK");
    return 0;
}