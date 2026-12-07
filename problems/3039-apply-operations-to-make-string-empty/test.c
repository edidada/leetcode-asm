#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *lastNonEmptyString(char *s);

int main(void)
{
    char s1[] = "aabca";
    CHECK_STR_EQ(lastNonEmptyString(s1), "a");

    char s2[] = "abcd";
    CHECK_STR_EQ(lastNonEmptyString(s2), "abcd");

    char s3[] = "aabbcc";
    CHECK_STR_EQ(lastNonEmptyString(s3), "abc");

    char s4[] = "aab";
    CHECK_STR_EQ(lastNonEmptyString(s4), "a");

    char s5[] = "abcabc";
    CHECK_STR_EQ(lastNonEmptyString(s5), "abc");

    char s6[] = "abac";
    CHECK_STR_EQ(lastNonEmptyString(s6), "a");

    char s7[] = "aabcbbca";
    CHECK_STR_EQ(lastNonEmptyString(s7), "ba");

    char s8[] = "baab";
    CHECK_STR_EQ(lastNonEmptyString(s8), "ab");

    puts("3039. Apply Operations to Make String Empty: OK");
    return 0;
}
