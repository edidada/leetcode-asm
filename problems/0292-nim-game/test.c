#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK(canWinNim(1));
    CHECK(canWinNim(2));
    CHECK(canWinNim(3));
    CHECK(!canWinNim(4));
    CHECK(canWinNim(5));
    CHECK(!canWinNim(8));

    puts("292. Nim Game: OK");
    return 0;
}
