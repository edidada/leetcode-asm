#include <stdbool.h>
#include "test_util.h"

int candyDistribution(int numAdults, int numChildren);

int main(void)
{
    CHECK_EQ_INT(candyDistribution(9, 15), 5);
    CHECK_EQ_INT(candyDistribution(6, 16), 5);
    CHECK_EQ_INT(candyDistribution(7, 3), 0);
    CHECK_EQ_INT(candyDistribution(0, 0), 0);
    CHECK_EQ_INT(candyDistribution(0, 20), 5);
    CHECK_EQ_INT(candyDistribution(100, 100), 60);
    CHECK_EQ_INT(candyDistribution(0, 100), 40);
    CHECK_EQ_INT(candyDistribution(4, 8), 5);
    CHECK_EQ_INT(candyDistribution(3, 8), 0);
    CHECK_EQ_INT(candyDistribution(5, 8), 5);

    puts("4130. Time Needed to Receive Candy: OK");
    return 0;
}
