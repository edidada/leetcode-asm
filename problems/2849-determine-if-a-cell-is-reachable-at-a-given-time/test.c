#include "test_util.h"

int isReachableAtTime(int sx, int sy, int fx, int fy, int t);

int main(void)
{
    CHECK_EQ_INT(isReachableAtTime(2, 4, 7, 7, 6), 1);
    CHECK_EQ_INT(isReachableAtTime(3, 1, 7, 3, 3), 0);
    CHECK_EQ_INT(isReachableAtTime(1, 1, 1, 1, 0), 1);
    CHECK_EQ_INT(isReachableAtTime(1, 1, 1, 1, 1), 0);
    CHECK_EQ_INT(isReachableAtTime(1, 1, 2, 2, 1), 1);

    puts("2849. Determine if a Cell Is Reachable at a Given Time: OK");
    return 0;
}
