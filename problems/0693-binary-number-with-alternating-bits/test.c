#include "leetcode.h"
#include "test_util.h"

bool hasAlternatingBits(int n);

int main(void)
{
    CHECK(hasAlternatingBits(5));
    CHECK(!hasAlternatingBits(7));
    CHECK(!hasAlternatingBits(11));
    CHECK(hasAlternatingBits(10));
    CHECK(hasAlternatingBits(1));
    CHECK(hasAlternatingBits(2));

    puts("693. Binary Number with Alternating Bits: OK");
    return 0;
}
