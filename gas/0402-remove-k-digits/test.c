#include "test_util.h"

char *removeKdigits(char *num, int k);

int main(void)
{
    CHECK_STR_EQ(removeKdigits("1432219", 3), "1219");
    CHECK_STR_EQ(removeKdigits("10200", 1), "200");
    CHECK_STR_EQ(removeKdigits("10", 2), "0");
    CHECK_STR_EQ(removeKdigits("112", 1), "11");
    CHECK_STR_EQ(removeKdigits("12345", 0), "12345");
    CHECK_STR_EQ(removeKdigits("10001", 4), "0");

    puts("402. Remove K Digits: OK");
    return 0;
}