#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxPower(char *s);

int main(void)
{
    char s1[] = "leetcode";
    CHECK_EQ_INT(maxPower(s1), 2);

    char s2[] = "abbcccddddeeeeedcba";
    CHECK_EQ_INT(maxPower(s2), 5);

    char s3[] = "abcd";
    CHECK_EQ_INT(maxPower(s3), 1);

    char s4[] = "aaaa";
    CHECK_EQ_INT(maxPower(s4), 4);

    char s5[] = "a";
    CHECK_EQ_INT(maxPower(s5), 1);

    char s6[] = "aabbbccccdd";
    CHECK_EQ_INT(maxPower(s6), 4);

    puts("1446. Consecutive Characters: OK");
    return 0;
}
