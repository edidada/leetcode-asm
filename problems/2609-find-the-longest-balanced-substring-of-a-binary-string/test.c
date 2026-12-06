#include "test_util.h"

int findTheLongestBalancedSubstring(char *s);

int main(void)
{
    CHECK_EQ_INT(findTheLongestBalancedSubstring("01000111"), 6);
    CHECK_EQ_INT(findTheLongestBalancedSubstring("00111"), 4);
    CHECK_EQ_INT(findTheLongestBalancedSubstring("111"), 0);
    CHECK_EQ_INT(findTheLongestBalancedSubstring("0"), 0);
    CHECK_EQ_INT(findTheLongestBalancedSubstring("0011"), 4);

    puts("2609. Find the Longest Balanced Substring of a Binary String: OK");
    return 0;
}
