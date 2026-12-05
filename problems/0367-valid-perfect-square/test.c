#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK(isPerfectSquare(16));
    CHECK(!isPerfectSquare(14));
    CHECK(isPerfectSquare(1));
    CHECK(isPerfectSquare(9));
    CHECK(!isPerfectSquare(2));
    CHECK(isPerfectSquare(2147395600));
    CHECK(!isPerfectSquare(2147483647));

    puts("367. Valid Perfect Square: OK");
    return 0;
}
