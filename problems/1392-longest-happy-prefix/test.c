#include "test_util.h"

char *longestPrefix(char *s);

int main(void)
{
    char a[] = "level";
    CHECK_STR_EQ(longestPrefix(a), "l");

    char b[] = "ababab";
    CHECK_STR_EQ(longestPrefix(b), "abab");

    char c[] = "abcd";
    CHECK_STR_EQ(longestPrefix(c), "");

    char d[] = "a";
    CHECK_STR_EQ(longestPrefix(d), "");

    char e[] = "aaaa";
    CHECK_STR_EQ(longestPrefix(e), "aaa");

    char f[] = "bba";
    CHECK_STR_EQ(longestPrefix(f), "");
    puts("1392. Longest Happy Prefix: OK");
    return 0;
}
