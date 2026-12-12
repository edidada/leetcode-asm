#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countPrefixSuffixPairs(char **words, int wordsSize);

int main(void)
{
    char a1[] = "a";
    char a2[] = "aba";
    char a3[] = "ababa";
    char a4[] = "aa";
    char *w1[] = {a1, a2, a3, a4};
    CHECK_EQ_INT(countPrefixSuffixPairs(w1, 4), 4);

    char b1[] = "pa";
    char b2[] = "papa";
    char b3[] = "ma";
    char b4[] = "mama";
    char *w2[] = {b1, b2, b3, b4};
    CHECK_EQ_INT(countPrefixSuffixPairs(w2, 4), 2);

    char c1[] = "abab";
    char c2[] = "ab";
    char *w3[] = {c1, c2};
    CHECK_EQ_INT(countPrefixSuffixPairs(w3, 2), 0);

    char d1[] = "a";
    char d2[] = "a";
    char *w4[] = {d1, d2};
    CHECK_EQ_INT(countPrefixSuffixPairs(w4, 2), 1);

    puts("3042. Count Prefix and Suffix Pairs I: OK");
    return 0;
}
