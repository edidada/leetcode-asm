#include "test_util.h"

int minValidStrings(char **words, int wordsSize, char *target);

int main(void)
{
    char *w1[] = {"abc", "aaaaa", "bcdef"};
    char t1[] = "aabcdabc";
    CHECK_EQ_INT(minValidStrings(w1, 3, t1), 3);

    char *w2[] = {"abababab", "ab"};
    char t2[] = "ababaababa";
    CHECK_EQ_INT(minValidStrings(w2, 2, t2), 2);

    char *w3[] = {"a"};
    char t3[] = "aaa";
    CHECK_EQ_INT(minValidStrings(w3, 1, t3), 3);

    char *w4[] = {"ab"};
    char t4[] = "ba";
    CHECK_EQ_INT(minValidStrings(w4, 1, t4), -1);

    puts("3291. Minimum Number of Valid Strings to Form Target I: OK");
    return 0;
}
