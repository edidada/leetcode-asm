#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK(hasAlternatingBits(5));
    CHECK(!hasAlternatingBits(7));
    CHECK(!hasAlternatingBits(11));
    CHECK(hasAlternatingBits(10));
    CHECK(hasAlternatingBits(1));
    CHECK(hasAlternatingBits(2));
    CHECK(!hasAlternatingBits(3));

    puts("693. Binary Number with Alternating Bits: OK");
    return 0;
}
