#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK(isPowerOfThree(27));
    CHECK(!isPowerOfThree(0));
    CHECK(isPowerOfThree(1));
    CHECK(!isPowerOfThree(45));
    CHECK(isPowerOfThree(9));
    CHECK(!isPowerOfThree(-3));

    puts("326. Power of Three: OK");
    return 0;
}
