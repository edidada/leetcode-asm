#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int prefixCount(char **words, int wordsSize, char *pref);

int main(void)
{
    char *w1[] = {"pay", "attention", "practice", "attend"};
    CHECK_EQ_INT(prefixCount(w1, 4, "at"), 2);

    char *w2[] = {"leetcode", "win", "loops", "success"};
    CHECK_EQ_INT(prefixCount(w2, 4, "code"), 0);

    char *w3[] = {"a", "b", "c", "ab", "bc", "abc"};
    CHECK_EQ_INT(prefixCount(w3, 6, "a"), 2);

    char *w4[] = {"abc", "ab", "a"};
    CHECK_EQ_INT(prefixCount(w4, 3, "abc"), 3);

    char *w5[] = {"x"};
    CHECK_EQ_INT(prefixCount(w5, 1, "xyz"), 0);

    puts("2185. Counting Words With a Given Prefix: OK");
    return 0;
}
