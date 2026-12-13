#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_INT(minOperations("0100"), 1);
    CHECK_EQ_INT(minOperations("10"), 0);
    CHECK_EQ_INT(minOperations("1111"), 2);
    CHECK_EQ_INT(minOperations("0"), 0);
    CHECK_EQ_INT(minOperations("101010"), 0);
    CHECK_EQ_INT(minOperations("0000"), 2);

    puts("1758. Minimum Changes To Make Alternating Binary String: OK");
    return 0;
}