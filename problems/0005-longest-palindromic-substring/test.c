#include "test_util.h"

char *longestPalindrome(char *s);

/* 与解法同规则的参考实现：只在严格更长时更新 → 最早出现的最长回文 */
static void ref_longest(const char *s, char *out)
{
    int n = (int)strlen(s);
    int bs = 0, bl = 0;
    for (int c = 0; c < n; c++) {
        for (int mode = 0; mode < 2; mode++) {
            int l = c;
            int r = mode == 0 ? c : c + 1;
            while (l >= 0 && r < n && s[l] == s[r]) {
                l--;
                r++;
            }
            int st = l + 1;
            int len = r - l - 1;
            if (len > bl) {
                bl = len;
                bs = st;
            }
        }
    }
    for (int i = 0; i < bl; i++) {
        out[i] = s[bs + i];
    }
    out[bl] = '\0';
}

static int is_pal(const char *s, int len)
{
    for (int i = 0, j = len - 1; i < j; i++, j--) {
        if (s[i] != s[j]) {
            return 0;
        }
    }
    return 1;
}

int main(void)
{
    char expect[1024];
    const char *cases[] = {"babad", "cbbd", "a", "ac", "aaaa", "abacdfgdcaba",
                           "abcda", "forgeeksskeegfor", "", "abb"};
    for (int i = 0; i < (int)(sizeof(cases) / sizeof(cases[0])); i++) {
        ref_longest(cases[i], expect);
        CHECK_STR_EQ(longestPalindrome((char *)cases[i]), expect);
    }

    char *r = longestPalindrome("babad");
    CHECK_EQ_INT((int)strlen(r), 3);
    CHECK(is_pal(r, (int)strlen(r)));

    /* 长度 1000 全同字符：答案就是整串 */
    static char big[1001];
    memset(big, 'a', 1000);
    CHECK_EQ_INT((int)strlen(longestPalindrome(big)), 1000);

    puts("5. Longest Palindromic Substring: OK");
    return 0;
}
