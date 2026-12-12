#include "test_util.h"

int maximumLength(char *s);

int main(void)
{
    char s1[] = "aaaa";
    CHECK_EQ_INT(maximumLength(s1), 2);

    char s2[] = "abcdef";
    CHECK_EQ_INT(maximumLength(s2), -1);

    char s3[] = "abcaba";
    CHECK_EQ_INT(maximumLength(s3), 1);

    char s4[] = "abcab";
    CHECK_EQ_INT(maximumLength(s4), -1);

    char s5[] = "zzzzzzzzzz";
    CHECK_EQ_INT(maximumLength(s5), 8);

    puts("2981. Find Longest Special Substring That Occurs Thrice I: OK");
    return 0;
}
