#include <stdio.h>
#include <string.h>
#include "leetcode.h"
#include "test_util.h"

static int count_of(char **res, int n, const char *want) {
    int c = 0;
    for (int i = 0; i < n; i++) if (strcmp(res[i], want) == 0) c++;
    return c;
}

static void check_case(char *s, const char **want, int wantN) {
    int n = 0;
    char **res = removeInvalidParentheses(s, &n);
    CHECK_EQ_INT(n, wantN);
    for (int i = 0; i < wantN; i++) CHECK_EQ_INT(count_of(res, n, want[i]), 1);
}

int main(void) {
    const char *w1[] = {"(())()", "()()()"};
    const char *w2[] = {"(a())()", "(a)()()"};
    const char *w3[] = {""};
    const char *w4[] = {"()"};
    check_case("()())()", w1, 2);
    check_case("(a)())()", w2, 2);
    check_case(")(", w3, 1);
    check_case("()", w4, 1);
    puts("301. Remove Invalid Parentheses: OK");
    return 0;
}