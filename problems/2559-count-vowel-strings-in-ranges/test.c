#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *vowelStrings(char **words, int wordsSize, int **queries,
                  int queriesSize, int *queriesColSize, int *returnSize);

int main(void)
{
    char *w1[] = {"aba", "bcb", "ece", "aa", "e"};
    int q1a[] = {0, 2};
    int q1b[] = {1, 4};
    int q1c[] = {1, 1};
    int *q1[] = {q1a, q1b, q1c};
    int col1[] = {2, 2, 2};
    int e1[] = {2, 3, 0};
    int sz = 0;
    int *r = vowelStrings(w1, 5, q1, 3, col1, &sz);
    CHECK_EQ_INT(sz, 3);
    CHECK_INT_ARRAY(r, e1, 3);

    char *w2[] = {"a", "e", "i"};
    int q2a[] = {0, 2};
    int q2b[] = {0, 1};
    int q2c[] = {2, 2};
    int *q2[] = {q2a, q2b, q2c};
    int col2[] = {2, 2, 2};
    int e2[] = {3, 2, 1};
    r = vowelStrings(w2, 3, q2, 3, col2, &sz);
    CHECK_EQ_INT(sz, 3);
    CHECK_INT_ARRAY(r, e2, 3);

    puts("2559. Count Vowel Strings in Ranges: OK");
    return 0;
}
