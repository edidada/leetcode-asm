#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numWaterBottles(int numBottles, int numExchange);

int main(void)
{
    CHECK_EQ_INT(numWaterBottles(9, 3), 13);
    CHECK_EQ_INT(numWaterBottles(15, 4), 19);
    CHECK_EQ_INT(numWaterBottles(5, 5), 6);
    CHECK_EQ_INT(numWaterBottles(2, 3), 2);
    CHECK_EQ_INT(numWaterBottles(10, 3), 14);
    CHECK_EQ_INT(numWaterBottles(100, 2), 199);

    puts("1518. Water Bottles: OK");
    return 0;
}
