#include "test_util.h"

char *shortestPalindrome(char *s);

int main(void)
{
    CHECK_STR_EQ(shortestPalindrome("aacecaaa"), "aaacecaaa");
    CHECK_STR_EQ(shortestPalindrome("abcd"), "dcbabcd");
    CHECK_STR_EQ(shortestPalindrome("a"), "a");
    CHECK_STR_EQ(shortestPalindrome("aba"), "aba");
    CHECK_STR_EQ(shortestPalindrome("abab"), "babab");
    puts("214. Shortest Palindrome: OK");
    return 0;
}