#include "test_util.h"

int numDistinct(char *s, char *t);

static void check(char *s, char *t, int expect)
{
    CHECK_EQ_INT(numDistinct(s, t), expect);
}

int main(void)
{
    check("rabbbit", "rabbit", 3);
    check("babgbag", "bag", 5);
    check("a", "a", 1);
    check("a", "b", 0);
    check("", "a", 0);
    check("abc", "", 1);
    check("", "", 1);
    check("aaa", "aa", 3);
    check("daacaedaceacabbaabdcccdcaaaceddacabcccaadaadeaffe", "aaa", 816);

    puts("115. Distinct Subsequences: OK");
    return 0;
}
