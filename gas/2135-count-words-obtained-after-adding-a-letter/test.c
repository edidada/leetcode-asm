#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int wordCount(char **startWords, int startWordsSize,
              char **targetWords, int targetWordsSize);

int main(void)
{
    char *s1[] = {"ant", "act", "tack"};
    char *t1[] = {"tack", "act", "acti"};
    CHECK_EQ_INT(wordCount(s1, 3, t1, 3), 2);

    char *s2[] = {"ab", "a"};
    char *t2[] = {"abc", "abcd"};
    CHECK_EQ_INT(wordCount(s2, 2, t2, 2), 1);

    char *s3[] = {"a"};
    char *t3[] = {"a"};
    CHECK_EQ_INT(wordCount(s3, 1, t3, 1), 0);

    char *s4[] = {"abc"};
    char *t4[] = {"abcd", "abce", "abcf"};
    CHECK_EQ_INT(wordCount(s4, 1, t4, 3), 3);

    char *s5[] = {"a", "b"};
    char *t5[] = {"ab", "ba", "abc"};
    CHECK_EQ_INT(wordCount(s5, 2, t5, 3), 2);

    char *s6[] = {"abcd"};
    char *t6[] = {"abcde", "bcdef"};
    CHECK_EQ_INT(wordCount(s6, 1, t6, 2), 1);

    puts("2135. Count Words Obtained After Adding a Letter: OK");
    return 0;
}
