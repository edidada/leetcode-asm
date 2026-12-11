#include "test_util.h"

int longestSemiRepetitiveSubstring(char *s);

int main(void)
{
    CHECK_EQ_INT(longestSemiRepetitiveSubstring("52233"), 4);
    CHECK_EQ_INT(longestSemiRepetitiveSubstring("5494"), 4);
    CHECK_EQ_INT(longestSemiRepetitiveSubstring("1111111"), 2);
    CHECK_EQ_INT(longestSemiRepetitiveSubstring("a"), 1);

    puts("2730. Find the Longest Semi-Repetitive Substring: OK");
    return 0;
}
