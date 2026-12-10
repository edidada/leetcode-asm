#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countQuadruples(char *firstString, char *secondString);

int main(void)
{
    char s1[] = "abcd";
    char t1[] = "bccda";
    CHECK_EQ_INT(countQuadruples(s1, t1), 1);

    char s2[] = "ab";
    char t2[] = "cd";
    CHECK_EQ_INT(countQuadruples(s2, t2), 0);

    char s3[] = "a";
    char t3[] = "a";
    CHECK_EQ_INT(countQuadruples(s3, t3), 1);

    char s4[] = "aa";
    char t4[] = "aa";
    CHECK_EQ_INT(countQuadruples(s4, t4), 1);

    char s5[] = "abc";
    char t5[] = "abc";
    CHECK_EQ_INT(countQuadruples(s5, t5), 3);

    char s6[] = "aaa";
    char t6[] = "b";
    CHECK_EQ_INT(countQuadruples(s6, t6), 0);

    puts("1794. Count Pairs of Equal Substrings With Minimum Difference: OK");
    return 0;
}
