#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int longestPalindrome(char *s, char *t);

int main(void)
{
    CHECK_EQ_INT(longestPalindrome("a", "a"), 2);
    CHECK_EQ_INT(longestPalindrome("abc", "def"), 1);
    CHECK_EQ_INT(longestPalindrome("b", "aaaa"), 4);
    CHECK_EQ_INT(longestPalindrome("abcde", "ecdba"), 5);
    CHECK_EQ_INT(longestPalindrome("ab", "ba"), 4);
    CHECK_EQ_INT(longestPalindrome("abc", "cba"), 6);
    CHECK_EQ_INT(longestPalindrome("x", "x"), 2);

    puts("3503. Longest Palindrome After Substring Concatenation I: OK");
    return 0;
}
