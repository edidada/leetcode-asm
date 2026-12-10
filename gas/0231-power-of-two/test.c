#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK(isPowerOfTwo(1));
    CHECK(isPowerOfTwo(16));
    CHECK(!isPowerOfTwo(3));
    CHECK(!isPowerOfTwo(0));
    CHECK(!isPowerOfTwo(-16));
    CHECK(isPowerOfTwo(1024));

    puts("231. Power of Two: OK");
    return 0;
}
