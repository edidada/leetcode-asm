#include <stdbool.h>
#include "test_util.h"

char **findAndReplacePattern(char **words, int wordsSize, char *pattern, int *returnSize);

int main(void)
{
    char *w1[6] = {"abc", "deq", "mee", "aqq", "dkd", "ccc"};
    int n = 0;
    char **res = findAndReplacePattern(w1, 6, "abb", &n);
    CHECK_EQ_INT(n, 2);
    CHECK_STR_EQ(res[0], "mee");
    CHECK_STR_EQ(res[1], "aqq");

    char *w2[3] = {"a", "b", "c"};
    char **r2 = findAndReplacePattern(w2, 3, "a", &n);
    CHECK_EQ_INT(n, 3);
    CHECK_STR_EQ(r2[0], "a");
    CHECK_STR_EQ(r2[2], "c");
    puts("890. Find and Replace Pattern: OK");
    return 0;
}