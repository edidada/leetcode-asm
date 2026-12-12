#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

bool canAliceWinStones(int n);

int main(void)
{
    CHECK(canAliceWinStones(12));
    CHECK(canAliceWinStones(10));
    CHECK(canAliceWinStones(11));
    CHECK(canAliceWinStones(30));
    CHECK(!canAliceWinStones(1));
    CHECK(!canAliceWinStones(2));
    CHECK(!canAliceWinStones(19));

    puts("3360. Stone Removal Game: OK");
    return 0;
}
