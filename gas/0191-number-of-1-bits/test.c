#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_INT(hammingWeight(11u), 3);
    CHECK_EQ_INT(hammingWeight(128u), 1);
    CHECK_EQ_INT(hammingWeight(2147483645u), 30);
    CHECK_EQ_INT(hammingWeight(0u), 0);
    CHECK_EQ_INT(hammingWeight(0xFFFFFFFFu), 32);
    CHECK_EQ_INT(hammingWeight(1u), 1);

    puts("191. Number of 1 Bits: OK");
    return 0;
}
