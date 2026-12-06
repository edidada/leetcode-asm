#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minSteps(char *s, char *t);

int main(void)
{
    char s1[] = "bab";
    char t1[] = "aba";
    CHECK_EQ_INT(minSteps(s1, t1), 1);

    char s2[] = "leetcode";
    char t2[] = "practice";
    CHECK_EQ_INT(minSteps(s2, t2), 5);

    char s3[] = "anagram";
    char t3[] = "mangaar";
    CHECK_EQ_INT(minSteps(s3, t3), 0);

    char s4[] = "xxyyzz";
    char t4[] = "xxyyzz";
    CHECK_EQ_INT(minSteps(s4, t4), 0);

    char s5[] = "a";
    char t5[] = "a";
    CHECK_EQ_INT(minSteps(s5, t5), 0);

    char s6[] = "abc";
    char t6[] = "def";
    CHECK_EQ_INT(minSteps(s6, t6), 3);

    puts("1347. Minimum Number of Steps to Make Two Strings Anagram: OK");
    return 0;
}
