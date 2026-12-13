#include "leetcode.h"
#include "test_util.h"

int minimumDeleteSum(char *s1, char *s2);

int main(void)
{
    char a[] = "sea", b[] = "eat";
    CHECK_EQ_INT(minimumDeleteSum(a, b), 231);

    char c[] = "delete", d[] = "leet";
    CHECK_EQ_INT(minimumDeleteSum(c, d), 403);

    char e[] = "abc", f[] = "abc";
    CHECK_EQ_INT(minimumDeleteSum(e, f), 0);

    char g[] = "a", h[] = "";
    CHECK_EQ_INT(minimumDeleteSum(g, h), 97);

    puts("712. Minimum ASCII Delete Sum for Two Strings: OK");
    return 0;
}
