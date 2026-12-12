#include "test_util.h"

char *minWindow(char *s, char *t);

static void check_case(const char *s, const char *t, const char *expect)
{
    char *a = (char *)malloc(strlen(s) + 1);
    char *b = (char *)malloc(strlen(t) + 1);
    strcpy(a, s);
    strcpy(b, t);
    char *got = minWindow(a, b);
    CHECK_STR_EQ(got, expect);
    free(got);
    free(a);
    free(b);
}

int main(void)
{
    check_case("ADOBECODEBANC", "ABC", "BANC");
    check_case("a", "a", "a");
    check_case("a", "aa", "");
    check_case("ab", "b", "b");
    check_case("aa", "aa", "aa");
    check_case("cabwefgewcwaefgcf", "cae", "cwae");
    check_case("bba", "ab", "ba");
    check_case("abc", "cba", "abc");

    puts("76. Minimum Window Substring: OK");
    return 0;
}
