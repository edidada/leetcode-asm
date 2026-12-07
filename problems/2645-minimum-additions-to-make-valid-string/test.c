#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int addMinimum(char *word);

int main(void)
{
    char s1[] = "b";
    CHECK_EQ_INT(addMinimum(s1), 2);

    char s2[] = "aaa";
    CHECK_EQ_INT(addMinimum(s2), 6);

    char s3[] = "abc";
    CHECK_EQ_INT(addMinimum(s3), 0);

    char s4[] = "abcabc";
    CHECK_EQ_INT(addMinimum(s4), 0);

    char s5[] = "a";
    CHECK_EQ_INT(addMinimum(s5), 2);

    char s6[] = "c";
    CHECK_EQ_INT(addMinimum(s6), 2);

    char s7[] = "ab";
    CHECK_EQ_INT(addMinimum(s7), 1);

    char s8[] = "ca";
    CHECK_EQ_INT(addMinimum(s8), 4);

    puts("2645. Minimum Additions to Make Valid String: OK");
    return 0;
}
