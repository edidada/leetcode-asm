#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numberOfSpecialSubstrings(char *s);

int main(void)
{
    char s1[] = "abcd";
    CHECK_EQ_INT(numberOfSpecialSubstrings(s1), 10);

    char s2[] = "ooo";
    CHECK_EQ_INT(numberOfSpecialSubstrings(s2), 3);

    char s3[] = "abab";
    CHECK_EQ_INT(numberOfSpecialSubstrings(s3), 7);

    char s4[] = "a";
    CHECK_EQ_INT(numberOfSpecialSubstrings(s4), 1);

    char s5[] = "abcabc";
    CHECK_EQ_INT(numberOfSpecialSubstrings(s5), 15);

    puts("2743. Count Substrings Without Repeating Character: OK");
    return 0;
}
