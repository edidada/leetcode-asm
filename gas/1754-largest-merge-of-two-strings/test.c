#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *largestMerge(char *word1, char *word2);

int main(void)
{
    char w1[] = "cabaa";
    char w2[] = "bcaaa";
    CHECK_STR_EQ(largestMerge(w1, w2), "cbcabaaaaa");

    char v1[] = "abcabc";
    char v2[] = "abdcaba";
    CHECK_STR_EQ(largestMerge(v1, v2), "abdcabcabcaba");

    char u1[] = "a";
    char u2[] = "b";
    CHECK_STR_EQ(largestMerge(u1, u2), "ba");

    char t1[] = "abc";
    char t2[] = "abc";
    CHECK_STR_EQ(largestMerge(t1, t2), "abcabc");

    char s1[] = "abc";
    char s2[] = "";
    CHECK_STR_EQ(largestMerge(s1, s2), "abc");

    puts("1754. Largest Merge Of Two Strings: OK");
    return 0;
}
