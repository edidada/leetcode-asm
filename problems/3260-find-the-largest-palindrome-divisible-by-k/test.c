#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *largestPalindrome(int n, int k);

int main(void)
{
    CHECK_STR_EQ(largestPalindrome(1, 1), "9");
    CHECK_STR_EQ(largestPalindrome(1, 2), "8");
    CHECK_STR_EQ(largestPalindrome(1, 3), "9");
    CHECK_STR_EQ(largestPalindrome(1, 4), "8");
    CHECK_STR_EQ(largestPalindrome(1, 5), "5");
    CHECK_STR_EQ(largestPalindrome(1, 6), "6");
    CHECK_STR_EQ(largestPalindrome(1, 7), "7");
    CHECK_STR_EQ(largestPalindrome(1, 8), "8");
    CHECK_STR_EQ(largestPalindrome(1, 9), "9");

    CHECK_STR_EQ(largestPalindrome(2, 2), "88");
    CHECK_STR_EQ(largestPalindrome(2, 4), "88");
    CHECK_STR_EQ(largestPalindrome(2, 5), "55");
    CHECK_STR_EQ(largestPalindrome(2, 6), "66");
    CHECK_STR_EQ(largestPalindrome(2, 7), "77");
    CHECK_STR_EQ(largestPalindrome(2, 8), "88");

    CHECK_STR_EQ(largestPalindrome(3, 2), "898");
    CHECK_STR_EQ(largestPalindrome(3, 4), "888");
    CHECK_STR_EQ(largestPalindrome(3, 5), "595");
    CHECK_STR_EQ(largestPalindrome(3, 6), "888");
    CHECK_STR_EQ(largestPalindrome(3, 7), "959");
    CHECK_STR_EQ(largestPalindrome(3, 8), "888");

    CHECK_STR_EQ(largestPalindrome(4, 7), "9779");
    CHECK_STR_EQ(largestPalindrome(5, 6), "89898");
    CHECK_STR_EQ(largestPalindrome(6, 6), "897798");
    CHECK_STR_EQ(largestPalindrome(6, 8), "888888");

    puts("3260. Find the Largest Palindrome Divisible by K: OK");
    return 0;
}
