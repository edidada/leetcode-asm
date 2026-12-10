#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *longestNiceSubstring(char *s);

int main(void)
{
    char s1[] = "YazaAay";
    CHECK_STR_EQ(longestNiceSubstring(s1), "aAa");

    char s2[] = "Bb";
    CHECK_STR_EQ(longestNiceSubstring(s2), "Bb");

    char s3[] = "c";
    CHECK_STR_EQ(longestNiceSubstring(s3), "");

    char s4[] = "dDzeE";
    CHECK_STR_EQ(longestNiceSubstring(s4), "dD");

    char s5[] = "aAbB";
    CHECK_STR_EQ(longestNiceSubstring(s5), "aAbB");

    char s6[] = "abcdef";
    CHECK_STR_EQ(longestNiceSubstring(s6), "");

    puts("1763. Longest Nice Substring: OK");
    return 0;
}
