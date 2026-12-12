#include <stdbool.h>
#include "test_util.h"

bool isScramble(char *s1, char *s2);

static void check_case(const char *a, const char *b, int expect)
{
    char *x = (char *)malloc(strlen(a) + 1);
    char *y = (char *)malloc(strlen(b) + 1);
    strcpy(x, a);
    strcpy(y, b);
    CHECK_EQ_INT(isScramble(x, y) ? 1 : 0, expect);
    free(x);
    free(y);
}

int main(void)
{
    check_case("great", "rgeat", 1);
    check_case("abcde", "caebd", 0);
    check_case("a", "a", 1);
    check_case("a", "b", 0);
    check_case("abb", "bba", 1);
    check_case("abcd", "badc", 1);
    check_case("abcd", "abcd", 1);
    check_case("abc", "bca", 1);
    check_case("abab", "baba", 1);
    check_case("abcdefghij", "abcdefghij", 1);
    check_case("greatgreatgreat", "greatgreatgreat", 1);

    puts("87. Scramble String: OK");
    return 0;
}

