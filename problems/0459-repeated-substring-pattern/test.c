#include <stdbool.h>
#include "test_util.h"

bool repeatedSubstringPattern(char *s);

int main(void)
{
    CHECK(repeatedSubstringPattern("abab"));
    CHECK(!repeatedSubstringPattern("aba"));
    CHECK(repeatedSubstringPattern("abcabcabcabc"));
    CHECK(!repeatedSubstringPattern("a"));
    CHECK(repeatedSubstringPattern("aaaa"));
    CHECK(repeatedSubstringPattern("abcabc"));
    CHECK(!repeatedSubstringPattern("abcd"));

    puts("459. Repeated Substring Pattern: OK");
    return 0;
}
