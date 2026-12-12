#include "test_util.h"

char *lexPalindromicPermutation(char *s, char *target);

int main(void)
{
    char s1[] = "baba";
    char t1[] = "abba";
    CHECK_STR_EQ(lexPalindromicPermutation(s1, t1), "baab");

    char s2[] = "baba";
    char t2[] = "bbaa";
    CHECK_STR_EQ(lexPalindromicPermutation(s2, t2), "");

    char s3[] = "abc";
    char t3[] = "abb";
    CHECK_STR_EQ(lexPalindromicPermutation(s3, t3), "");

    char s4[] = "aac";
    char t4[] = "abb";
    CHECK_STR_EQ(lexPalindromicPermutation(s4, t4), "aca");

    char s5[] = "b";
    char t5[] = "a";
    CHECK_STR_EQ(lexPalindromicPermutation(s5, t5), "b");

    puts("3734. Lexicographically Smallest Palindromic Permutation Greater Than Target: OK");
    return 0;
}
