#include "leetcode.h"
#include "test_util.h"

int maxProduct(char **words, int wordsSize);

int main(void)
{
    char *w1[] = {"abcw", "baz", "foo", "bar", "xtfn", "abcdef"};
    CHECK_EQ_INT(maxProduct(w1, 6), 16);

    char *w2[] = {"a", "ab", "abc", "d", "cd", "bcd", "abcd"};
    CHECK_EQ_INT(maxProduct(w2, 7), 4);

    char *w3[] = {"a", "aa", "aaa", "aaaa"};
    CHECK_EQ_INT(maxProduct(w3, 4), 0);

    puts("318. Maximum Product of Word Lengths: OK");
    return 0;
}
