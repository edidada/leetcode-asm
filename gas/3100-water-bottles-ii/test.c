#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxBottlesDrunk(int numBottles, int numExchange);

int main(void)
{
    CHECK_EQ_INT(maxBottlesDrunk(10, 3), 13);
    CHECK_EQ_INT(maxBottlesDrunk(3, 1), 5);
    CHECK_EQ_INT(maxBottlesDrunk(5, 5), 6);
    CHECK_EQ_INT(maxBottlesDrunk(2, 3), 2);
    CHECK_EQ_INT(maxBottlesDrunk(10, 2), 13);

    puts("3100. Water Bottles II: OK");
    return 0;
}
