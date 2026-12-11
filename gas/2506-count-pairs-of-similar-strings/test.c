#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int similarPairs(char **words, int wordsSize);

int main(void)
{
    char *w1[] = {"aba", "aabb", "abcd", "bac", "aabc"};
    CHECK_EQ_INT(similarPairs(w1, 5), 2);

    char *w2[] = {"aabb", "ab", "ba"};
    CHECK_EQ_INT(similarPairs(w2, 3), 3);

    char *w3[] = {"nba", "cba", "dba"};
    CHECK_EQ_INT(similarPairs(w3, 3), 0);

    char *w4[] = {"a", "a", "a"};
    CHECK_EQ_INT(similarPairs(w4, 3), 3);

    puts("2506. Count Pairs Of Similar Strings: OK");
    return 0;
}
