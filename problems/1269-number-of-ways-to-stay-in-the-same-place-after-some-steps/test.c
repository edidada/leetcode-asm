#include "test_util.h"

int numWays(int steps, int arrLen);

int main(void)
{
    CHECK_EQ_INT(numWays(3, 2), 4);
    CHECK_EQ_INT(numWays(2, 4), 2);
    CHECK_EQ_INT(numWays(4, 2), 8);
    CHECK_EQ_INT(numWays(1, 1), 1);
    puts("1269. Number of Ways to Stay in the Same Place After Some Steps: OK");
    return 0;
}