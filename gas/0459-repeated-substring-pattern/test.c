#include "leetcode.h"
#include "test_util.h"

bool repeatedSubstringPattern(char *s);

int main(void)
{
    char a[] = "abab";
    CHECK(repeatedSubstringPattern(a));

    char b[] = "aba";
    CHECK(!repeatedSubstringPattern(b));

    char c[] = "abcabcabcabc";
    CHECK(repeatedSubstringPattern(c));

    char d[] = "a";
    CHECK(!repeatedSubstringPattern(d));

    char e[] = "aaaa";
    CHECK(repeatedSubstringPattern(e));

    char f[] = "abac";
    CHECK(!repeatedSubstringPattern(f));

    puts("459. Repeated Substring Pattern: OK");
    return 0;
}
