#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximumNumberOfStringPairs(char **words, int wordsSize);

int main(void)
{
    char *w1[] = {"cd", "ac", "dc", "ca", "zz"};
    CHECK_EQ_INT(maximumNumberOfStringPairs(w1, 5), 2);

    char *w2[] = {"ab", "ba", "cc"};
    CHECK_EQ_INT(maximumNumberOfStringPairs(w2, 3), 1);

    char *w3[] = {"aa", "aa"};
    CHECK_EQ_INT(maximumNumberOfStringPairs(w3, 2), 1);

    char *w4[] = {"ab", "ba", "ab", "ba"};
    CHECK_EQ_INT(maximumNumberOfStringPairs(w4, 4), 4);

    char *w5[] = {"ab", "cd"};
    CHECK_EQ_INT(maximumNumberOfStringPairs(w5, 2), 0);

    char *w6[] = {"zz"};
    CHECK_EQ_INT(maximumNumberOfStringPairs(w6, 1), 0);

    puts("2744. Find Maximum Number of String Pairs: OK");
    return 0;
}
