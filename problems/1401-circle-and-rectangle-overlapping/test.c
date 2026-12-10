#include "test_util.h"
#include <stdbool.h>

bool checkOverlap(int radius, int xCenter, int yCenter, int x1, int y1, int x2, int y2);

int main(void)
{
    CHECK(checkOverlap(1, 0, 0, 1, -1, 3, 3));
    CHECK(!checkOverlap(1, 0, 0, -1, 3, 3, 3));
    CHECK(checkOverlap(1, 0, 0, -1, 0, 0, 1));
    CHECK(checkOverlap(1, 1, 1, -3, -3, 3, 3));
    CHECK(checkOverlap(2, 1, 1, 1, 1, 2, 2));
    puts("1401. Circle and Rectangle Overlapping: OK");
    return 0;
}
