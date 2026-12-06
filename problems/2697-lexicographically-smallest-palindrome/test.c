#include "test_util.h"

char *makeSmallestPalindrome(char *s);

int main(void)
{
    char b1[] = "egcfe";
    CHECK_STR_EQ(makeSmallestPalindrome(b1), "efcfe");

    char b2[] = "abcd";
    CHECK_STR_EQ(makeSmallestPalindrome(b2), "abba");

    char b3[] = "seven";
    CHECK_STR_EQ(makeSmallestPalindrome(b3), "neven");

    char b4[] = "a";
    CHECK_STR_EQ(makeSmallestPalindrome(b4), "a");

    puts("2697. Lexicographically Smallest Palindrome: OK");
    return 0;
}
