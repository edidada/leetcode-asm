#include "test_util.h"

int lengthOfLongestSubstring(char *s);

int main(void)
{
    CHECK_EQ_INT(lengthOfLongestSubstring("abcabcbb"), 3);
    CHECK_EQ_INT(lengthOfLongestSubstring("bbbbb"), 1);
    CHECK_EQ_INT(lengthOfLongestSubstring("pwwkew"), 3);
    CHECK_EQ_INT(lengthOfLongestSubstring(""), 0);
    CHECK_EQ_INT(lengthOfLongestSubstring(" "), 1);
    CHECK_EQ_INT(lengthOfLongestSubstring("dvdf"), 3);
    CHECK_EQ_INT(lengthOfLongestSubstring("abba"), 2);
    CHECK_EQ_INT(lengthOfLongestSubstring("tmmzuxt"), 5);
    CHECK_EQ_INT(lengthOfLongestSubstring("au"), 2);

    /* 10^5 长度的循环字母串：最长窗口只有 26 */
    static char big[100001];
    for (int i = 0; i < 100000; i++) {
        big[i] = (char)('a' + i % 26);
    }
    CHECK_EQ_INT(lengthOfLongestSubstring(big), 26);

    puts("3. Longest Substring Without Repeating Characters: OK");
    return 0;
}
