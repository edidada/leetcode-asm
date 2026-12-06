#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numSteps(char *s);

int main(void)
{
    char s1[] = "1";
    CHECK_EQ_INT(numSteps(s1), 0);

    char s2[] = "10";
    CHECK_EQ_INT(numSteps(s2), 1);

    char s3[] = "11";
    CHECK_EQ_INT(numSteps(s3), 3);

    char s4[] = "1101";
    CHECK_EQ_INT(numSteps(s4), 6);

    char s5[] = "111";
    CHECK_EQ_INT(numSteps(s5), 4);

    char s6[] = "1000";
    CHECK_EQ_INT(numSteps(s6), 3);

    char s7[] = "1010";
    CHECK_EQ_INT(numSteps(s7), 6);

    puts("1404. Number of Steps to Reduce a Number in Binary Representation to One: OK");
    return 0;
}
