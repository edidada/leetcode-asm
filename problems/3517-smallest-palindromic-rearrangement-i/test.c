#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *smallestPalindrome(char *s);

int main(void)
{
    CHECK_STR_EQ(smallestPalindrome("a"), "a");
    CHECK_STR_EQ(smallestPalindrome("aa"), "aa");
    CHECK_STR_EQ(smallestPalindrome("aabb"), "abba");
    CHECK_STR_EQ(smallestPalindrome("aabbcc"), "abccba");
    CHECK_STR_EQ(smallestPalindrome("aabbc"), "abcba");
    CHECK_STR_EQ(smallestPalindrome("abba"), "abba");
    CHECK_STR_EQ(smallestPalindrome("aba"), "aba");
    CHECK_STR_EQ(smallestPalindrome("babab"), "abbba");
    CHECK_STR_EQ(smallestPalindrome("abcba"), "abcba");
    CHECK_STR_EQ(smallestPalindrome("aabbaa"), "aabbaa");

    puts("3517. Smallest Palindromic Rearrangement I: OK");
    return 0;
}
