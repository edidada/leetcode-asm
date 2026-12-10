#include "test_util.h"

int numMatchingSubseq(char *s, char **words, int wordsSize);

int main(void)
{
    char *w1[] = {"a", "bb", "acd", "ace"};
    CHECK_EQ_INT(numMatchingSubseq("abcde", w1, 4), 3);
    char *w2[] = {"ahjpjau", "ja", "ahbwzgqnuk", "tnmlanowax"};
    CHECK_EQ_INT(numMatchingSubseq("dsahjpjauf", w2, 4), 2);
    char *w3[] = {"abc"};
    CHECK_EQ_INT(numMatchingSubseq("abc", w3, 1), 1);
    puts("792. Number of Matching Subsequences: OK");
    return 0;
}