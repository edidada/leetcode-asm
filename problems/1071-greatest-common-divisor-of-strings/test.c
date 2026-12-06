#include "test_util.h"

char *gcdOfStrings(char *str1, char *str2);

int main(void)
{
    CHECK_STR_EQ(gcdOfStrings("ABCABC", "ABC"), "ABC");
    CHECK_STR_EQ(gcdOfStrings("ABABAB", "ABAB"), "AB");
    CHECK_STR_EQ(gcdOfStrings("LEET", "CODE"), "");
    CHECK_STR_EQ(gcdOfStrings("AAAA", "AA"), "AA");
    CHECK_STR_EQ(gcdOfStrings("A", "A"), "A");

    puts("1071. Greatest Common Divisor of Strings: OK");
    return 0;
}
