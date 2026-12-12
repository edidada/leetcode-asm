#include "test_util.h"

int isMatch(char *s, char *p);

/* 与解法同结构的 C 参考 DP，用来随机对拍 */
static int ref_is_match(const char *s, const char *p)
{
    int n = (int)strlen(s);
    int m = (int)strlen(p);
    int dp[21][21] = {0};
    dp[0][0] = 1;
    for (int j = 1; j <= m; j++) {
        if (p[j - 1] == '*' && j >= 2) {
            dp[0][j] = dp[0][j - 2];
        }
    }
    for (int i = 1; i <= n; i++) {
        for (int j = 1; j <= m; j++) {
            if (p[j - 1] == '*' && j >= 2) {
                dp[i][j] = dp[i][j - 2] ||
                           (dp[i - 1][j] && (p[j - 2] == '.' || p[j - 2] == s[i - 1]));
            } else {
                dp[i][j] = dp[i - 1][j - 1] &&
                           (p[j - 1] == '.' || p[j - 1] == s[i - 1]);
            }
        }
    }
    return dp[n][m];
}

int main(void)
{
    CHECK_EQ_INT(isMatch("aa", "a"), 0);
    CHECK_EQ_INT(isMatch("aa", "a*"), 1);
    CHECK_EQ_INT(isMatch("ab", ".*"), 1);
    CHECK_EQ_INT(isMatch("aab", "c*a*b"), 1);
    CHECK_EQ_INT(isMatch("mississippi", "mis*is*p*."), 0);
    CHECK_EQ_INT(isMatch("", ""), 1);
    CHECK_EQ_INT(isMatch("", "a*"), 1);
    CHECK_EQ_INT(isMatch("", "."), 0);
    CHECK_EQ_INT(isMatch("a", ""), 0);
    CHECK_EQ_INT(isMatch("abc", ".*c"), 1);
    CHECK_EQ_INT(isMatch("aaa", "a*a"), 1);
    CHECK_EQ_INT(isMatch("aaa", "ab*a*c*a"), 1);

    /* 随机对拍：字母表 {a,b}，模式里随机插入 '*' */
    static const char alpha[] = "ab";
    unsigned seed = 1234567u;
    for (int it = 0; it < 3000; it++) {
        char s[9], p[9];
        seed = seed * 1103515245u + 12345u;
        int n = (int)((seed >> 16) % 5);
        for (int i = 0; i < n; i++) {
            seed = seed * 1103515245u + 12345u;
            s[i] = alpha[(seed >> 16) % 2];
        }
        s[n] = '\0';

        int m = 0;
        seed = seed * 1103515245u + 12345u;
        int plen = 1 + (int)((seed >> 16) % 5);
        for (int i = 0; i < plen && m < 8; i++) {
            seed = seed * 1103515245u + 12345u;
            char c = ((seed >> 16) % 3 == 0) ? '.' : alpha[(seed >> 16) % 2];
            p[m++] = c;
            seed = seed * 1103515245u + 12345u;
            if ((seed >> 16) % 2 == 1 && m < 8) {
                p[m++] = '*';
            }
        }
        p[m] = '\0';

        int got = isMatch(s, p);
        int exp = ref_is_match(s, p);
        if (got != exp) {
            fprintf(stderr, "FAIL it=%d s=\"%s\" p=\"%s\": got %d expected %d\n", it, s, p,
                    got, exp);
            exit(EXIT_FAILURE);
        }
    }

    puts("10. Regular Expression Matching: OK");
    return 0;
}
