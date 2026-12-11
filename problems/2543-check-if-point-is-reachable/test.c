#include "test_util.h"

int isReachable(int targetX, int targetY);

int main(void)
{
    CHECK_EQ_INT(isReachable(6, 9), 0);
    CHECK_EQ_INT(isReachable(4, 7), 1);
    CHECK_EQ_INT(isReachable(1, 1), 1);
    CHECK_EQ_INT(isReachable(1, 3), 1);
    CHECK_EQ_INT(isReachable(3, 9), 0);

    puts("2543. Check if Point Is Reachable: OK");
    return 0;
}
