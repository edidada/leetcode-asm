#include "test_util.h"

char *lexGreaterPermutation(char *s, char *target);

int main(void)
{
    char s1[] = "abc";
    char t1[] = "bba";
    CHECK_STR_EQ(lexGreaterPermutation(s1, t1), "bca");

    char s2[] = "leet";
    char t2[] = "code";
    CHECK_STR_EQ(lexGreaterPermutation(s2, t2), "eelt");

    char s3[] = "baba";
    char t3[] = "bbaa";
    CHECK_STR_EQ(lexGreaterPermutation(s3, t3), "");

    char s4[] = "abc";
    char t4[] = "abc";
    CHECK_STR_EQ(lexGreaterPermutation(s4, t4), "acb");

    char s5[] = "a";
    char t5[] = "z";
    CHECK_STR_EQ(lexGreaterPermutation(s5, t5), "");

    puts("3720. Lexicographically Smallest Permutation Greater Than Target: OK");
    return 0;
}
