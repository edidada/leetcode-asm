#include <stdbool.h>
#include "test_util.h"

bool wordPattern(char *pattern, char *s);

int main(void)
{
    CHECK(wordPattern("abba", "dog cat cat dog"));
    CHECK(!wordPattern("abba", "dog cat cat fish"));
    CHECK(!wordPattern("aaaa", "dog cat cat dog"));
    CHECK(!wordPattern("aaa", "aa aa aa aa"));
    CHECK(wordPattern("abc", "b c a"));

    puts("290. Word Pattern: OK");
    return 0;
}
