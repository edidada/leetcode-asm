#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numWays(char *s);

int main(void)
{
    char s1[] = "10101";
    CHECK_EQ_INT(numWays(s1), 4);

    char s2[] = "1001";
    CHECK_EQ_INT(numWays(s2), 0);

    char s3[] = "0000";
    CHECK_EQ_INT(numWays(s3), 3);

    char s4[] = "111";
    CHECK_EQ_INT(numWays(s4), 1);

    char s5[] = "000000";
    CHECK_EQ_INT(numWays(s5), 10);

    char s6[] = "101010";
    CHECK_EQ_INT(numWays(s6), 4);

    char s7[] = "1";
    CHECK_EQ_INT(numWays(s7), 0);

    puts("1573. Number of Ways to Split a String: OK");
    return 0;
}
