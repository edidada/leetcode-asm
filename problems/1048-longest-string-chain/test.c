#include "test_util.h"

int longestStrChain(char **words, int wordsSize);

int main(void)
{
    char *a[6] = {"a", "b", "ba", "bca", "bda", "bdca"};
    CHECK_EQ_INT(longestStrChain(a, 6), 4);
    char *b[5] = {"xbc", "pcxbcf", "xb", "cxbc", "pcxbc"};
    CHECK_EQ_INT(longestStrChain(b, 5), 5);
    char *c[2] = {"abcd", "dbqca"};
    CHECK_EQ_INT(longestStrChain(c, 2), 1);
    char *d[4] = {"a", "ab", "abc", "abcd"};
    CHECK_EQ_INT(longestStrChain(d, 4), 4);
    char *e[4] = {"ab", "ac", "ad", "ae"};
    CHECK_EQ_INT(longestStrChain(e, 4), 1);
    puts("1048. Longest String Chain: OK");
    return 0;
}