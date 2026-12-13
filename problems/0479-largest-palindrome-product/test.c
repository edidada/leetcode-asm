#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    CHECK_EQ_INT(largestPalindrome(1), 9);
    CHECK_EQ_INT(largestPalindrome(2), 987);
    CHECK_EQ_INT(largestPalindrome(3), 123);
    CHECK_EQ_INT(largestPalindrome(4), 597);
    CHECK_EQ_INT(largestPalindrome(5), 677);
    CHECK_EQ_INT(largestPalindrome(6), 1218);
    CHECK_EQ_INT(largestPalindrome(7), 877);
    CHECK_EQ_INT(largestPalindrome(8), 475);
    puts("479. Largest Palindrome Product: OK");
    return 0;
}