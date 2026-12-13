#include "leetcode.h"
#include "test_util.h"

int monotoneIncreasingDigits(int n);

int main(void)
{
    CHECK_EQ_INT(monotoneIncreasingDigits(10), 9);
    CHECK_EQ_INT(monotoneIncreasingDigits(9), 9);
    CHECK_EQ_INT(monotoneIncreasingDigits(1234), 1234);
    CHECK_EQ_INT(monotoneIncreasingDigits(332), 299);
    CHECK_EQ_INT(monotoneIncreasingDigits(120), 119);
    CHECK_EQ_INT(monotoneIncreasingDigits(121), 119);
    CHECK_EQ_INT(monotoneIncreasingDigits(1000), 999);
    CHECK_EQ_INT(monotoneIncreasingDigits(110), 99);
    CHECK_EQ_INT(monotoneIncreasingDigits(1), 1);

    puts("738. Monotone Increasing Digits: OK");
    return 0;
}
