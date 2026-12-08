#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numberOfWays(int n, int x, int y);

int main(void)
{
    CHECK_EQ_INT(numberOfWays(1, 2, 3), 6);
    CHECK_EQ_INT(numberOfWays(5, 2, 1), 32);
    CHECK_EQ_INT(numberOfWays(3, 3, 4), 684);

    CHECK_EQ_INT(numberOfWays(1, 1, 1), 1);
    CHECK_EQ_INT(numberOfWays(2, 1, 5), 5);
    CHECK_EQ_INT(numberOfWays(2, 2, 3), 24);

    puts("3317. Find the Number of Possible Ways for an Event: OK");
    return 0;
}
