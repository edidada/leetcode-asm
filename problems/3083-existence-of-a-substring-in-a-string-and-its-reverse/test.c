#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool isSubstringPresent(char *s);

int main(void)
{
    char s1[] = "leetcode";
    CHECK(isSubstringPresent(s1));

    char s2[] = "abcba";
    CHECK(isSubstringPresent(s2));

    char s3[] = "abcd";
    CHECK(!isSubstringPresent(s3));

    char s4[] = "a";
    CHECK(!isSubstringPresent(s4));

    char s5[] = "aa";
    CHECK(isSubstringPresent(s5));

    char s6[] = "abac";
    CHECK(isSubstringPresent(s6));

    char s7[] = "xyz";
    CHECK(!isSubstringPresent(s7));

    puts("3083. Existence of a Substring in a String and Its Reverse: OK");
    return 0;
}
