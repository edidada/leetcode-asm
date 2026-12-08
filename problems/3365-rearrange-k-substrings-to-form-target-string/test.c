#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool isPossibleToRearrange(char *s, char *t, int k);

int main(void)
{
    char s1[] = "abcd";
    char t1[] = "cdab";
    CHECK(isPossibleToRearrange(s1, t1, 2));

    char s2[] = "aabbcc";
    char t2[] = "bbaacc";
    CHECK(isPossibleToRearrange(s2, t2, 3));

    char s3[] = "abc";
    char t3[] = "bca";
    CHECK(!isPossibleToRearrange(s3, t3, 1));

    char s4[] = "abc";
    char t4[] = "abd";
    CHECK(!isPossibleToRearrange(s4, t4, 1));

    char s5[] = "abcd";
    char t5[] = "bcda";
    CHECK(isPossibleToRearrange(s5, t5, 4));

    char s6[] = "a";
    char t6[] = "a";
    CHECK(isPossibleToRearrange(s6, t6, 1));

    char s7[] = "a";
    char t7[] = "b";
    CHECK(!isPossibleToRearrange(s7, t7, 1));

    char s8[] = "abcdef";
    char t8[] = "cdefab";
    CHECK(isPossibleToRearrange(s8, t8, 3));

    puts("3365. Rearrange K Substrings to Form Target String: OK");
    return 0;
}
