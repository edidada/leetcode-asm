#include <stdbool.h>
#include "test_util.h"

bool canMeasureWater(int x, int y, int target);

int main(void)
{
    CHECK(canMeasureWater(3, 5, 4));
    CHECK(!canMeasureWater(2, 6, 5));
    CHECK(canMeasureWater(1, 2, 3));
    CHECK(canMeasureWater(0, 0, 0));
    CHECK(!canMeasureWater(0, 0, 1));
    CHECK(canMeasureWater(0, 5, 5));
    CHECK(!canMeasureWater(0, 5, 3));

    puts("365. Water and Jug Problem: OK");
    return 0;
}