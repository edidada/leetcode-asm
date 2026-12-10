#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_UINT(reverseBits(43261596u), 964176192u);
    CHECK_EQ_UINT(reverseBits(0u), 0u);
    CHECK_EQ_UINT(reverseBits(1u), 2147483648u);
    CHECK_EQ_UINT(reverseBits(0xFFFFFFFFu), 0xFFFFFFFFu);
    CHECK_EQ_UINT(reverseBits(0x80000000u), 1u);
    CHECK_EQ_UINT(reverseBits(0x00000002u), 0x40000000u);

    puts("190. Reverse Bits: OK");
    return 0;
}
