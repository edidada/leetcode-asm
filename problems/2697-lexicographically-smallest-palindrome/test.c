#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *makeSmallestPalindrome(char *s);

int main(void)
{
    char a1[] = "egcfe";
    CHECK_STR_EQ(makeSmallestPalindrome(a1), "efcfe");

    char a2[] = "abcd";
    CHECK_STR_EQ(makeSmallestPalindrome(a2), "abba");

    char a3[] = "seven";
    CHECK_STR_EQ(makeSmallestPalindrome(a3), "neven");

    char a4[] = "a";
    CHECK_STR_EQ(makeSmallestPalindrome(a4), "a");

    char a5[] = "aa";
    CHECK_STR_EQ(makeSmallestPalindrome(a5), "aa");

    puts("2697. Lexicographically Smallest Palindrome: OK");
    return 0;
}
