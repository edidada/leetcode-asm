#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countWords(char **words1, int words1Size, char **words2, int words2Size);

int main(void)
{
    char *w1[] = {"leetcode", "is", "amazing", "as", "is"};
    char *w2[] = {"amazing", "leetcode", "is"};
    CHECK_EQ_INT(countWords(w1, 5, w2, 3), 2);

    char *w3[] = {"b", "bb", "bbb"};
    char *w4[] = {"a", "aa", "aaa"};
    CHECK_EQ_INT(countWords(w3, 3, w4, 3), 0);

    char *w5[] = {"a", "ab"};
    char *w6[] = {"a", "a", "a", "ab", "abc"};
    CHECK_EQ_INT(countWords(w5, 2, w6, 5), 1);

    char *w7[] = {"a", "a"};
    char *w8[] = {"a"};
    CHECK_EQ_INT(countWords(w7, 2, w8, 1), 0);

    char *w9[] = {"x"};
    char *w10[] = {"x"};
    CHECK_EQ_INT(countWords(w9, 1, w10, 1), 1);

    puts("2085. Count Common Words With One Occurrence: OK");
    return 0;
}
