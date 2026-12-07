#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numberOfWays(int startPos, int endPos, int k);

int main(void)
{
    CHECK_EQ_INT(numberOfWays(1, 2, 3), 3);
    CHECK_EQ_INT(numberOfWays(2, 5, 10), 0);
    CHECK_EQ_INT(numberOfWays(1, 2, 1), 1);
    CHECK_EQ_INT(numberOfWays(3, 3, 2), 2);
    CHECK_EQ_INT(numberOfWays(1, 1, 1), 0);
    CHECK_EQ_INT(numberOfWays(1, 3, 2), 1);

    puts("2400. Number of Ways to Reach a Position After Exactly k Steps: OK");
    return 0;
}
