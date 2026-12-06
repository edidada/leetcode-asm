#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool canConstruct(char *s, int k);

int main(void)
{
    char s1[] = "annabelle";
    CHECK(canConstruct(s1, 2));

    char s2[] = "leetcode";
    CHECK(!canConstruct(s2, 3));

    char s3[] = "true";
    CHECK(canConstruct(s3, 4));

    char s4[] = "cr";
    CHECK(!canConstruct(s4, 7));

    char s5[] = "a";
    CHECK(canConstruct(s5, 1));
    CHECK(!canConstruct(s5, 2));

    char s6[] = "aa";
    CHECK(canConstruct(s6, 1));

    char s7[] = "abc";
    CHECK(!canConstruct(s7, 2));

    puts("1400. Construct K Palindrome Strings: OK");
    return 0;
}
