#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

char *largestPalindromic(char *num);

int main(void)
{
    char a1[] = "444947137";
    CHECK_STR_EQ(largestPalindromic(a1), "7449447");

    char a2[] = "00009";
    CHECK_STR_EQ(largestPalindromic(a2), "9");

    char a3[] = "0";
    CHECK_STR_EQ(largestPalindromic(a3), "0");

    char a4[] = "00";
    CHECK_STR_EQ(largestPalindromic(a4), "0");

    char a5[] = "10";
    CHECK_STR_EQ(largestPalindromic(a5), "1");

    char a6[] = "999";
    CHECK_STR_EQ(largestPalindromic(a6), "999");

    char a7[] = "123";
    CHECK_STR_EQ(largestPalindromic(a7), "3");

    char a8[] = "090";
    CHECK_STR_EQ(largestPalindromic(a8), "9");

    puts("2384. Largest Palindromic Number: OK");
    return 0;
}
