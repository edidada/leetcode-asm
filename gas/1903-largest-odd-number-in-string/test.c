#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

char *largestOddNumber(char *num);

int main(void)
{
    char a1[] = "52";
    CHECK_STR_EQ(largestOddNumber(a1), "5");

    char a2[] = "4206";
    CHECK_STR_EQ(largestOddNumber(a2), "");

    char a3[] = "35427";
    CHECK_STR_EQ(largestOddNumber(a3), "35427");

    char a4[] = "3542";
    CHECK_STR_EQ(largestOddNumber(a4), "35");

    char a5[] = "1";
    CHECK_STR_EQ(largestOddNumber(a5), "1");

    char a6[] = "10";
    CHECK_STR_EQ(largestOddNumber(a6), "1");

    char a7[] = "0";
    CHECK_STR_EQ(largestOddNumber(a7), "");

    char a8[] = "111";
    CHECK_STR_EQ(largestOddNumber(a8), "111");

    char a9[] = "2468";
    CHECK_STR_EQ(largestOddNumber(a9), "");

    char a10[] = "24681";
    CHECK_STR_EQ(largestOddNumber(a10), "24681");

    char a11[] = "1000000002";
    CHECK_STR_EQ(largestOddNumber(a11), "1");

    char a12[] = "9999999998";
    CHECK_STR_EQ(largestOddNumber(a12), "999999999");

    puts("1903. Largest Odd Number in String: OK");
    return 0;
}
