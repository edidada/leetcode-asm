#include <stdio.h>
#include "test_util.h"

int longestSubstring(char *s, int k);

int main(void)
{
    CHECK_EQ_INT(longestSubstring("aaabb", 3), 3);
    CHECK_EQ_INT(longestSubstring("ababbc", 2), 5);
    CHECK_EQ_INT(longestSubstring("a", 1), 1);
    CHECK_EQ_INT(longestSubstring("abc", 2), 0);
    CHECK_EQ_INT(longestSubstring("bbaaacbd", 3), 3);
    puts("395. Longest Substring with At Least K Repeating Characters: OK");
    return 0;
}