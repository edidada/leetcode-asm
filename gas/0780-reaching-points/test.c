#include <stdbool.h>
#include "test_util.h"

bool reachingPoints(int sx, int sy, int tx, int ty);

int main(void)
{
    CHECK_EQ_INT(reachingPoints(1, 1, 3, 5), 1);
    CHECK_EQ_INT(reachingPoints(1, 1, 2, 2), 0);
    CHECK_EQ_INT(reachingPoints(1, 1, 1, 1), 1);
    CHECK_EQ_INT(reachingPoints(1, 1, 1000000000, 1), 1);
    CHECK_EQ_INT(reachingPoints(3, 3, 12, 9), 1);
    CHECK_EQ_INT(reachingPoints(1, 2, 3, 5), 1);
    CHECK_EQ_INT(reachingPoints(1, 1, 1, 1000000000), 1);
    CHECK_EQ_INT(reachingPoints(2, 3, 4, 7), 0);
    puts("780. Reaching Points: OK");
    return 0;
}