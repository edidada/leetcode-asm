#include <stdbool.h>
#include "test_util.h"

bool isMatch(char *s, char *p);

static void check_case(const char *s, const char *p, int expect)
{
    char *x = (char *)malloc(strlen(s) + 1);
    char *y = (char *)malloc(strlen(p) + 1);
    strcpy(x, s);
    strcpy(y, p);
    int got = isMatch(x, y) ? 1 : 0;
    if (got != expect) {
        fprintf(stderr, "case s=\"%s\" p=\"%s\" expect=%d got=%d\n", s, p, expect, got);
    }
    CHECK_EQ_INT(got, expect);
    free(x);
    free(y);
}

int main(void)
{
    check_case("aa", "a", 0);
    check_case("aa", "*", 1);
    check_case("cb", "?a", 0);
    check_case("adceb", "*a*b", 1);
    check_case("acdcb", "a*c?b", 0);
    check_case("", "", 1);
    check_case("", "*", 1);
    check_case("", "?", 0);
    check_case("abc", "a*c", 1);
    check_case("abc", "a*d", 0);
    check_case("aaaa", "***a", 1);
    check_case("abcabczzzde", "*abc???de*", 1);
    check_case("mississippi", "m*iss*", 1);

    puts("44. Wildcard Matching: OK");
    return 0;
}

