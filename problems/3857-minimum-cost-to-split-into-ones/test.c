#include <stdbool.h>
#include "test_util.h"

int minCost(int n);

int main(void)
{
    CHECK_EQ_INT(minCost(1), 0);
    CHECK_EQ_INT(minCost(2), 1);
    CHECK_EQ_INT(minCost(3), 3);
    CHECK_EQ_INT(minCost(4), 6);
    CHECK_EQ_INT(minCost(10), 45);
    CHECK_EQ_INT(minCost(500), 124750);

    puts("3857. Minimum Cost to Split into Ones: OK");
    return 0;
}