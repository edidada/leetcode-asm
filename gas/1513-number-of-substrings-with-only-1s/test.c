#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numSub(char *s);

int main(void)
{
    char s1[] = "0110111";
    CHECK_EQ_INT(numSub(s1), 9);

    char s2[] = "101";
    CHECK_EQ_INT(numSub(s2), 2);

    char s3[] = "111111";
    CHECK_EQ_INT(numSub(s3), 21);

    char s4[] = "000";
    CHECK_EQ_INT(numSub(s4), 0);

    char s5[] = "1";
    CHECK_EQ_INT(numSub(s5), 1);

    char s6[] = "1111111111";
    CHECK_EQ_INT(numSub(s6), 55);

    puts("1513. Number of Substrings With Only 1s: OK");
    return 0;
}
