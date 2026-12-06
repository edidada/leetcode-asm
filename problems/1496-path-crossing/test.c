#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool isPathCrossing(char *path);

int main(void)
{
    CHECK(!isPathCrossing("NES"));
    CHECK(isPathCrossing("NESWW"));
    CHECK(!isPathCrossing("NN"));
    CHECK(!isPathCrossing("EE"));
    CHECK(isPathCrossing("ENWS"));
    CHECK(isPathCrossing("SN"));
    CHECK(!isPathCrossing(""));
    CHECK(isPathCrossing("NSE"));
    CHECK(!isPathCrossing("SS"));
    CHECK(!isPathCrossing("N"));
    CHECK(isPathCrossing("NESW"));
    CHECK(isPathCrossing("WNES"));

    puts("1496. Path Crossing: OK");
    return 0;
}
