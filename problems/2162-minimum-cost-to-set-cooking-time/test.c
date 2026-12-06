#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minCostSetTime(int startAt, int moveCost, int pushCost, int targetSeconds);

int main(void)
{
    CHECK_EQ_INT(minCostSetTime(1, 2, 1, 600), 6);
    CHECK_EQ_INT(minCostSetTime(0, 1, 2, 76), 6);
    CHECK_EQ_INT(minCostSetTime(1, 1, 1, 0), 2);
    CHECK_EQ_INT(minCostSetTime(0, 1, 1, 60), 4);
    CHECK_EQ_INT(minCostSetTime(5, 3, 2, 120), 12);
    CHECK_EQ_INT(minCostSetTime(0, 1, 1, 9), 2);
    CHECK_EQ_INT(minCostSetTime(0, 1, 1, 6000), 7);

    puts("2162. Minimum Cost to Set Cooking Time: OK");
    return 0;
}
