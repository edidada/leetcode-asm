#include "test_util.h"

int findLUSlengthII(char **strs, int strsSize);

int main(void)
{
    {
        char *s[] = {"aba", "cdc", "eae"};
        CHECK_EQ_INT(findLUSlengthII(s, 3), 3);
    }
    {
        char *s[] = {"aaa", "aaa", "aa"};
        CHECK_EQ_INT(findLUSlengthII(s, 3), -1);
    }
    {
        char *s[] = {"aabbcc", "aabbcc", "cb"};
        CHECK_EQ_INT(findLUSlengthII(s, 3), 2);
    }
    {
        char *s[] = {"a", "b", "c"};
        CHECK_EQ_INT(findLUSlengthII(s, 3), 1);
    }

    puts("522. Longest Uncommon Subsequence II: OK");
    return 0;
}