#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    CHECK_STR_EQ(numberToWords(0), "Zero");
    CHECK_STR_EQ(numberToWords(100), "One Hundred");
    CHECK_STR_EQ(numberToWords(123), "One Hundred Twenty Three");
    CHECK_STR_EQ(numberToWords(12345), "Twelve Thousand Three Hundred Forty Five");
    CHECK_STR_EQ(numberToWords(1234567),
                 "One Million Two Hundred Thirty Four Thousand Five Hundred Sixty Seven");
    CHECK_STR_EQ(numberToWords(1000000), "One Million");
    CHECK_STR_EQ(numberToWords(1000000000), "One Billion");
    CHECK_STR_EQ(numberToWords(2147483647),
                 "Two Billion One Hundred Forty Seven Million Four Hundred Eighty Three Thousand Six Hundred Forty Seven");
    puts("273. Integer to English Words: OK");
    return 0;
}