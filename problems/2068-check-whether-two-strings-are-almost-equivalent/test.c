#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

bool checkAlmostEquivalent(char *word1, char *word2);

int main(void)
{
    char a1[] = "aaaa";
    char b1[] = "bccb";
    CHECK(checkAlmostEquivalent(a1, b1) == false);

    char a2[] = "abcdeef";
    char b2[] = "abaaacc";
    CHECK(checkAlmostEquivalent(a2, b2) == true);

    char a3[] = "cccddabba";
    char b3[] = "babababab";
    CHECK(checkAlmostEquivalent(a3, b3) == true);

    char a4[] = "aaaa";
    char b4[] = "aaaa";
    CHECK(checkAlmostEquivalent(a4, b4) == true);

    char a5[] = "a";
    char b5[] = "b";
    CHECK(checkAlmostEquivalent(a5, b5) == true);

    char a6[] = "abc";
    char b6[] = "cba";
    CHECK(checkAlmostEquivalent(a6, b6) == true);

    char a7[] = "zzzzz";
    char b7[] = "z";
    CHECK(checkAlmostEquivalent(a7, b7) == false);

    puts("2068. Check Whether Two Strings are Almost Equivalent: OK");
    return 0;
}
