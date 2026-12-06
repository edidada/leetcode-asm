#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int longestPalindrome(char **words, int wordsSize);

int main(void)
{
    char *w1[] = {"lc", "cl", "gg"};
    CHECK_EQ_INT(longestPalindrome(w1, 3), 6);

    char *w2[] = {"ab", "ba"};
    CHECK_EQ_INT(longestPalindrome(w2, 2), 4);

    char *w3[] = {"aa", "aa", "aa"};
    CHECK_EQ_INT(longestPalindrome(w3, 3), 6);

    char *w4[] = {"aa", "bb", "cc"};
    CHECK_EQ_INT(longestPalindrome(w4, 3), 2);

    char *w5[] = {"aa", "aa", "bb"};
    CHECK_EQ_INT(longestPalindrome(w5, 3), 6);

    char *w6[] = {"ab", "ba", "ab", "ba"};
    CHECK_EQ_INT(longestPalindrome(w6, 4), 8);

    char *w7[] = {"lc", "cl", "gg", "aa"};
    CHECK_EQ_INT(longestPalindrome(w7, 4), 6);

    puts("2131. Longest Palindrome by Concatenating Two Letter Words: OK");
    return 0;
}
