#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int longestSubsequence(char *s, int k);

int main(void)
{
    char s1[] = "1001010";
    CHECK_EQ_INT(longestSubsequence(s1, 5), 5);

    char s2[] = "00101001";
    CHECK_EQ_INT(longestSubsequence(s2, 1), 6);

    char s3[] = "0";
    CHECK_EQ_INT(longestSubsequence(s3, 0), 1);

    char s4[] = "1";
    CHECK_EQ_INT(longestSubsequence(s4, 0), 0);

    char s5[] = "1";
    CHECK_EQ_INT(longestSubsequence(s5, 1), 1);

    char s6[] = "111";
    CHECK_EQ_INT(longestSubsequence(s6, 2), 1);

    char s7[] = "0000";
    CHECK_EQ_INT(longestSubsequence(s7, 0), 4);

    puts("2311. Longest Binary Subsequence Less Than or Equal to K: OK");
    return 0;
}
