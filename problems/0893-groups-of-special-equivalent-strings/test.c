#include "test_util.h"

int numSpecialEquivGroups(char **words, int wordsSize);

int main(void)
{
    char *w1[6] = {"abcd", "cdab", "cbad", "xyzz", "zzxy", "zzyx"};
    CHECK_EQ_INT(numSpecialEquivGroups(w1, 6), 3);
    char *w2[6] = {"abc", "acb", "bac", "bca", "cab", "cba"};
    CHECK_EQ_INT(numSpecialEquivGroups(w2, 6), 3);
    char *w3[1] = {"aa"};
    CHECK_EQ_INT(numSpecialEquivGroups(w3, 1), 1);
    puts("893. Groups of Special-Equivalent Strings: OK");
    return 0;
}