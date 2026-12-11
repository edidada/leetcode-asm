#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countPrefixes(char **words, int wordsSize, char *s);

int main(void)
{
    char *w1[] = {"a", "b", "c", "ab", "bc", "abc"};
    CHECK_EQ_INT(countPrefixes(w1, 6, "abc"), 3);

    char *w2[] = {"a", "a"};
    CHECK_EQ_INT(countPrefixes(w2, 2, "aa"), 2);

    char *w3[] = {"abc", "ab", "a"};
    CHECK_EQ_INT(countPrefixes(w3, 3, "abc"), 3);

    char *w4[] = {"abcd", "abce", "ab"};
    CHECK_EQ_INT(countPrefixes(w4, 3, "abc"), 1);

    char *w5[] = {"z"};
    CHECK_EQ_INT(countPrefixes(w5, 1, "abc"), 0);

    puts("2255. Count Prefixes of a Given String: OK");
    return 0;
}
