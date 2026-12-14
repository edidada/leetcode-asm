#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_INT(countPalindromicSubsequences("bccb"), 6);
    CHECK_EQ_INT(countPalindromicSubsequences("a"), 1);
    CHECK_EQ_INT(countPalindromicSubsequences("aaa"), 3);
    CHECK_EQ_INT(countPalindromicSubsequences("abcd"), 4);
    CHECK_EQ_INT(countPalindromicSubsequences(
        "abcdabcdabcdabcdabcdabcdabcdabcddcbadcbadcbadcbadcbadcbadcbadcba"),
        104860361);
    puts("730. Count Different Palindromic Subsequences: OK");
    return 0;
}
