#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char a1[] = "aba";
    char b1[] = "cdc";
    CHECK_EQ_INT(findLUSlength(a1, b1), 3);

    char a2[] = "aaa";
    char b2[] = "bbb";
    CHECK_EQ_INT(findLUSlength(a2, b2), 3);

    char a3[] = "aaa";
    char b3[] = "aaa";
    CHECK_EQ_INT(findLUSlength(a3, b3), -1);

    char a4[] = "a";
    char b4[] = "aa";
    CHECK_EQ_INT(findLUSlength(a4, b4), 2);

    puts("521. Longest Uncommon Subsequence I: OK");
    return 0;
}
