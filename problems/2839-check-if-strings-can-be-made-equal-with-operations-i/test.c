#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool canBeEqualStrings(char *s1, char *s2);

int main(void)
{
    char a1[] = "abcd", b1[] = "cdab";
    CHECK(canBeEqualStrings(a1, b1));

    char a2[] = "abcd", b2[] = "dacb";
    CHECK(!canBeEqualStrings(a2, b2));

    char a3[] = "aabb", b3[] = "bbaa";
    CHECK(canBeEqualStrings(a3, b3));

    char a4[] = "abab", b4[] = "baba";
    CHECK(!canBeEqualStrings(a4, b4));

    char a5[] = "asdf", b5[] = "fdsa";
    CHECK(!canBeEqualStrings(a5, b5));

    char a6[] = "aaaa", b6[] = "aaaa";
    CHECK(canBeEqualStrings(a6, b6));

    puts("2839. Check if Strings Can be Made Equal With Operations I: OK");
    return 0;
}
