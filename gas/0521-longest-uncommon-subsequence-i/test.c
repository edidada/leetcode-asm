#include "test_util.h"

int findLUSlength(char *a, char *b);

int main(void)
{
    {
        char a[] = "aba";
        char b[] = "cdc";
        CHECK_EQ_INT(findLUSlength(a, b), 3);
    }
    {
        char a[] = "aaa";
        char b[] = "bbb";
        CHECK_EQ_INT(findLUSlength(a, b), 3);
    }
    {
        char a[] = "aaa";
        char b[] = "aaa";
        CHECK_EQ_INT(findLUSlength(a, b), -1);
    }
    {
        char a[] = "a";
        char b[] = "aa";
        CHECK_EQ_INT(findLUSlength(a, b), 2);
    }

    puts("521. Longest Uncommon Subsequence I: OK");
    return 0;
}