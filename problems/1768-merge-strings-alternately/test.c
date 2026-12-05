#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

char *mergeAlternately(char *word1, char *word2);

int main(void)
{
    char a1[] = "abc";
    char b1[] = "pqr";
    CHECK_STR_EQ(mergeAlternately(a1, b1), "apbqcr");

    char a2[] = "ab";
    char b2[] = "pqrs";
    CHECK_STR_EQ(mergeAlternately(a2, b2), "apbqrs");

    char a3[] = "abcd";
    char b3[] = "pq";
    CHECK_STR_EQ(mergeAlternately(a3, b3), "apbqcd");

    char a4[] = "a";
    char b4[] = "z";
    CHECK_STR_EQ(mergeAlternately(a4, b4), "az");

    char a5[] = "";
    char b5[] = "xyz";
    CHECK_STR_EQ(mergeAlternately(a5, b5), "xyz");

    char a6[] = "hello";
    char b6[] = "";
    CHECK_STR_EQ(mergeAlternately(a6, b6), "hello");

    char a7[] = "abcdefghijklmnopqrstuvwxyz";
    char b7[] = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
    CHECK_STR_EQ(mergeAlternately(a7, b7),
                 "aAbBcCdDeEfFgGhHiIjJkKlLmMnNoOpPqQrRsStTuUvVwWxXyYzZ");

    puts("1768. Merge Strings Alternately: OK");
    return 0;
}
