#include "test_util.h"

char *shortestCommonSupersequence(char *a, char *b);

static void chk(char *a, char *b, const char *exp)
{
    char *r = shortestCommonSupersequence(a, b);
    CHECK_STR_EQ(r, exp);
    free(r);
}

int main(void)
{
    chk("abac", "cab", "cabac");
    chk("aaaaaaaa", "aaaaaaaa", "aaaaaaaa");
    chk("abc", "abc", "abc");
    chk("abc", "def", "abcdef");
    chk("a", "b", "ab");
    puts("1092. Shortest Common Supersequence: OK");
    return 0;
}