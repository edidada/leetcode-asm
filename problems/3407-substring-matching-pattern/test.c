#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

bool hasMatch(char *s, char *p);

int main(void)
{
    char s1[] = "leetcode", p1[] = "ee*e";
    CHECK(hasMatch(s1, p1));

    char s2[] = "car", p2[] = "c*v";
    CHECK(!hasMatch(s2, p2));

    char s3[] = "tokk", p3[] = "t*k";
    CHECK(hasMatch(s3, p3));

    char s4[] = "abc", p4[] = "*b";
    CHECK(hasMatch(s4, p4));

    char s5[] = "abc", p5[] = "*d";
    CHECK(!hasMatch(s5, p5));

    char s6[] = "abc", p6[] = "ab*";
    CHECK(hasMatch(s6, p6));

    char s7[] = "aa", p7[] = "a*a";
    CHECK(hasMatch(s7, p7));

    char s8[] = "ab", p8[] = "ab*b";
    CHECK(!hasMatch(s8, p8));

    char s9[] = "code", p9[] = "*";
    CHECK(hasMatch(s9, p9));

    char s10[] = "abc", p10[] = "a*bc";
    CHECK(hasMatch(s10, p10));

    char s11[] = "abc", p11[] = "abc*abc";
    CHECK(!hasMatch(s11, p11));

    puts("3407. Substring Matching Pattern: OK");
    return 0;
}
