#include "leetcode.h"
#include "test_util.h"

int findLUSlength(char *a, char *b);

int main(void)
{
    char a[] = "aba", b[] = "cdc";
    CHECK_EQ_INT(findLUSlength(a, b), 3);

    char c[] = "aaa", d[] = "bbb";
    CHECK_EQ_INT(findLUSlength(c, d), 3);

    char e[] = "aaa", f[] = "aaa";
    CHECK_EQ_INT(findLUSlength(e, f), -1);

    char g[] = "aefawfawfawfaw", h[] = "aefawfeawfwafwaef";
    CHECK_EQ_INT(findLUSlength(g, h), 17);

    puts("521. Longest Uncommon Subsequence I: OK");
    return 0;
}
