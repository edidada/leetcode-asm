#include "test_util.h"

int longestBalanced(char *s);

int main(void)
{
    char a1[] = "abbac";
    CHECK_EQ_INT(longestBalanced(a1), 4);

    char a2[] = "aabcc";
    CHECK_EQ_INT(longestBalanced(a2), 3);

    char a3[] = "aba";
    CHECK_EQ_INT(longestBalanced(a3), 2);

    char a4[] = "abcabc";
    CHECK_EQ_INT(longestBalanced(a4), 6);

    char a5[] = "aaaa";
    CHECK_EQ_INT(longestBalanced(a5), 4);

    char a6[] = "abc";
    CHECK_EQ_INT(longestBalanced(a6), 3);

    char a7[] = "aabbcc";
    CHECK_EQ_INT(longestBalanced(a7), 6);

    char a8[] = "abcbca";
    CHECK_EQ_INT(longestBalanced(a8), 6);

    puts("3714. Longest Balanced Substring II: OK");
    return 0;
}
