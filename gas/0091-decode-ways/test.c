#include "test_util.h"

int numDecodings(char *s);

int main(void)
{
    CHECK_EQ_INT(numDecodings("12"), 2);
    CHECK_EQ_INT(numDecodings("226"), 3);
    CHECK_EQ_INT(numDecodings("06"), 0);
    CHECK_EQ_INT(numDecodings("0"), 0);
    CHECK_EQ_INT(numDecodings("10"), 1);
    CHECK_EQ_INT(numDecodings("27"), 1);
    CHECK_EQ_INT(numDecodings("11106"), 2);

    puts("91. Decode Ways: OK");
    return 0;
}
