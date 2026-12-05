#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxScore(char *s);

int main(void)
{
    char s1[] = "011101";
    CHECK_EQ_INT(maxScore(s1), 5);

    char s2[] = "00111";
    CHECK_EQ_INT(maxScore(s2), 5);

    char s3[] = "1111";
    CHECK_EQ_INT(maxScore(s3), 3);

    char s4[] = "00";
    CHECK_EQ_INT(maxScore(s4), 1);

    char s5[] = "01";
    CHECK_EQ_INT(maxScore(s5), 2);

    char s6[] = "10";
    CHECK_EQ_INT(maxScore(s6), 0);

    char s7[] = "01001";
    CHECK_EQ_INT(maxScore(s7), 4);

    puts("1422. Maximum Score After Splitting a String: OK");
    return 0;
}
