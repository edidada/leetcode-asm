#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK(isPowerOfFour(16));
    CHECK(!isPowerOfFour(5));
    CHECK(isPowerOfFour(1));
    CHECK(!isPowerOfFour(8));
    CHECK(isPowerOfFour(64));
    CHECK(!isPowerOfFour(0));
    CHECK(!isPowerOfFour(-16));

    puts("342. Power of Four: OK");
    return 0;
}
