#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximumLengthSubstring(char *s);

int main(void)
{
    char a1[] = "bcbbb";
    CHECK_EQ_INT(maximumLengthSubstring(a1), 3);

    char a2[] = "aaaa";
    CHECK_EQ_INT(maximumLengthSubstring(a2), 2);

    char a3[] = "abcabc";
    CHECK_EQ_INT(maximumLengthSubstring(a3), 6);

    char a4[] = "abacbc";
    CHECK_EQ_INT(maximumLengthSubstring(a4), 6);

    char a5[] = "a";
    CHECK_EQ_INT(maximumLengthSubstring(a5), 1);

    char a6[] = "aabbcc";
    CHECK_EQ_INT(maximumLengthSubstring(a6), 6);

    puts("3090. Maximum Length Substring With Two Occurrences: OK");
    return 0;
}
