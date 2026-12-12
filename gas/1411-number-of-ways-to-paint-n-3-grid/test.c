#include "test_util.h"

int numOfWays(int n);

int main(void)
{
    CHECK_EQ_INT(numOfWays(1), 12);
    CHECK_EQ_INT(numOfWays(2), 54);
    CHECK_EQ_INT(numOfWays(3), 246);
    CHECK_EQ_INT(numOfWays(7), 106494);
    CHECK_EQ_INT(numOfWays(5000), 30228214);
    puts("1411. Number of Ways to Paint N x 3 Grid: OK");
    return 0;
}
