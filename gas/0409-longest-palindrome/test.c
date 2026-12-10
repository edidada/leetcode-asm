#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char a[] = "abccccdd";
    CHECK_EQ_INT(longestPalindrome(a), 7);

    char b[] = "a";
    CHECK_EQ_INT(longestPalindrome(b), 1);

    char c[] = "bb";
    CHECK_EQ_INT(longestPalindrome(c), 2);

    char d[] = "ab";
    CHECK_EQ_INT(longestPalindrome(d), 1);

    char e[] = "Aa";
    CHECK_EQ_INT(longestPalindrome(e), 1);

    char f[] = "ababb";
    CHECK_EQ_INT(longestPalindrome(f), 5);

    puts("409. Longest Palindrome: OK");
    return 0;
}
