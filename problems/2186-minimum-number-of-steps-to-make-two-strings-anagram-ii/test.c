#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minSteps(char *s, char *t);

int main(void)
{
    char a1[] = "leetcode";
    char b1[] = "coats";
    CHECK_EQ_INT(minSteps(a1, b1), 7);

    char a2[] = "night";
    char b2[] = "thing";
    CHECK_EQ_INT(minSteps(a2, b2), 0);

    char a3[] = "a";
    char b3[] = "a";
    CHECK_EQ_INT(minSteps(a3, b3), 0);

    char a4[] = "a";
    char b4[] = "b";
    CHECK_EQ_INT(minSteps(a4, b4), 2);

    char a5[] = "abc";
    char b5[] = "";
    CHECK_EQ_INT(minSteps(a5, b5), 3);

    char a6[] = "ab";
    char b6[] = "cd";
    CHECK_EQ_INT(minSteps(a6, b6), 4);

    puts("2186. Minimum Number of Steps to Make Two Strings Anagram II: OK");
    return 0;
}
