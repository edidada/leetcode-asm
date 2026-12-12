#include "test_util.h"

char *removeSubstring(char *s, int k);

int main(void)
{
    char a1[] = "(())";
    CHECK_STR_EQ(removeSubstring(a1, 1), "");

    char a2[] = "((()))";
    CHECK_STR_EQ(removeSubstring(a2, 2), "()");

    char a3[] = "()()()";
    CHECK_STR_EQ(removeSubstring(a3, 1), "");

    char a4[] = "((()))";
    CHECK_STR_EQ(removeSubstring(a4, 1), "");

    puts("3703. Remove K-Balanced Substrings: OK");
    return 0;
}
