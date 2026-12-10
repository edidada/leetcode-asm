#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int countGoodSubstrings(char *s);

int main(void)
{
    char a1[] = "xyzzaz";
    CHECK_EQ_INT(countGoodSubstrings(a1), 1);

    char a2[] = "aababcabc";
    CHECK_EQ_INT(countGoodSubstrings(a2), 4);

    char a3[] = "abc";
    CHECK_EQ_INT(countGoodSubstrings(a3), 1);

    char a4[] = "aaa";
    CHECK_EQ_INT(countGoodSubstrings(a4), 0);

    char a5[] = "abcd";
    CHECK_EQ_INT(countGoodSubstrings(a5), 2);

    char a6[] = "ab";
    CHECK_EQ_INT(countGoodSubstrings(a6), 0);

    char a7[] = "abca";
    CHECK_EQ_INT(countGoodSubstrings(a7), 2);

    char a8[] = "abcdef";
    CHECK_EQ_INT(countGoodSubstrings(a8), 4);

    char a9[] = "aba";
    CHECK_EQ_INT(countGoodSubstrings(a9), 0);

    char a10[] = "aabbcc";
    CHECK_EQ_INT(countGoodSubstrings(a10), 0);

    puts("1876. Substrings of Size Three with Distinct Characters: OK");
    return 0;
}
