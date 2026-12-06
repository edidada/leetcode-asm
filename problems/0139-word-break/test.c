#include <stdbool.h>
#include "test_util.h"

bool wordBreak(char *s, char **wordDict, int wordDictSize);

int main(void)
{
    char *d1[] = {"leet", "code"};
    CHECK(wordBreak("leetcode", d1, 2));

    char *d2[] = {"apple", "pen"};
    CHECK(wordBreak("applepenapple", d2, 2));

    char *d3[] = {"cats", "dog", "sand", "and", "cat"};
    CHECK(!wordBreak("catsandog", d3, 5));

    char *d4[] = {"a"};
    CHECK(wordBreak("a", d4, 1));

    char *d5[] = {"aaaa", "aaa"};
    CHECK(wordBreak("aaaaaaa", d5, 2));

    puts("139. Word Break: OK");
    return 0;
}
