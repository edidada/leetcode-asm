#include <stdbool.h>
#include "test_util.h"

bool isIsomorphic(char *s, char *t);

int main(void)
{
    CHECK(isIsomorphic("egg", "add"));
    CHECK(!isIsomorphic("foo", "bar"));
    CHECK(isIsomorphic("paper", "title"));
    CHECK(!isIsomorphic("badc", "baba"));
    CHECK(isIsomorphic("a", "a"));
    CHECK(!isIsomorphic("ab", "aa"));

    puts("205. Isomorphic Strings: OK");
    return 0;
}
