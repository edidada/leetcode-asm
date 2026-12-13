#include "test_util.h"

int longestPalindromeSubseq(char *s);

int main(void)
{
    {
        char s[] = "bbbab";
        CHECK_EQ_INT(longestPalindromeSubseq(s), 4);
    }
    {
        char s[] = "cbbd";
        CHECK_EQ_INT(longestPalindromeSubseq(s), 2);
    }
    {
        char s[] = "a";
        CHECK_EQ_INT(longestPalindromeSubseq(s), 1);
    }
    {
        char s[] = "abcabcabc";
        CHECK_EQ_INT(longestPalindromeSubseq(s), 5);
    }

    puts("516. Longest Palindromic Subsequence: OK");
    return 0;
}