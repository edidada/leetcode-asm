#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int getLucky(char *s, int k);

int main(void)
{
    char s1[] = "iiii";
    CHECK_EQ_INT(getLucky(s1, 1), 36);

    char s2[] = "zbax";
    CHECK_EQ_INT(getLucky(s2, 1), 17);

    char s3[] = "zbax";
    CHECK_EQ_INT(getLucky(s3, 2), 8);

    char s4[] = "leetcode";
    CHECK_EQ_INT(getLucky(s4, 2), 6);

    char s5[] = "a";
    CHECK_EQ_INT(getLucky(s5, 1), 1);

    char s6[] = "x";
    CHECK_EQ_INT(getLucky(s6, 1), 6);

    char s7[] = "iiii";
    CHECK_EQ_INT(getLucky(s7, 2), 9);

    puts("1945. Sum of Digits of String After Convert: OK");
    return 0;
}
