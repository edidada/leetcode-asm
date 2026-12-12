#include "test_util.h"

int longestValidParentheses(char *s);

static int ref_longest(const char *s)
{
    int n = (int)strlen(s);
    int *stk = (int *)malloc(sizeof(int) * (size_t)(n + 2));
    int top = 0;
    int ans = 0;
    stk[top++] = -1;
    for (int i = 0; i < n; i++) {
        if (s[i] == '(') {
            stk[top++] = i;
        } else {
            top--;
            if (top == 0) {
                stk[top++] = i;
            } else if (i - stk[top - 1] > ans) {
                ans = i - stk[top - 1];
            }
        }
    }
    free(stk);
    return ans;
}

int main(void)
{
    const char *cases[] = {"(()", ")()())", "", "(", ")", "()(()", "()(())",
                           "(()())", "()()", "((()))", ")((()))(", "(()(((()"};
    for (int i = 0; i < (int)(sizeof(cases) / sizeof(cases[0])); i++) {
        CHECK_EQ_INT(longestValidParentheses((char *)cases[i]), ref_longest(cases[i]));
    }

    CHECK_EQ_INT(longestValidParentheses("(()"), 2);
    CHECK_EQ_INT(longestValidParentheses(")()())"), 4);
    CHECK_EQ_INT(longestValidParentheses(""), 0);

    /* 长度 30000 的最坏串：交替 "()" 全是合法，答案 30000 */
    static char big[30001];
    for (int i = 0; i < 30000; i++) {
        big[i] = (i % 2 == 0) ? '(' : ')';
    }
    CHECK_EQ_INT(longestValidParentheses(big), 30000);

    /* 30000 个 '('：答案 0，也是栈最深的情况 */
    memset(big, '(', 30000);
    CHECK_EQ_INT(longestValidParentheses(big), 0);

    /* 随机对拍 */
    unsigned seed = 987654321u;
    static char s[201];
    for (int it = 0; it < 2000; it++) {
        seed = seed * 1103515245u + 12345u;
        int n = (int)((seed >> 16) % 40);
        for (int i = 0; i < n; i++) {
            seed = seed * 1103515245u + 12345u;
            s[i] = ((seed >> 16) & 1) ? '(' : ')';
        }
        s[n] = '\0';
        int got = longestValidParentheses(s);
        int exp = ref_longest(s);
        if (got != exp) {
            fprintf(stderr, "FAIL it=%d \"%s\": got %d expected %d\n", it, s, got, exp);
            exit(EXIT_FAILURE);
        }
    }

    puts("32. Longest Valid Parentheses: OK");
    return 0;
}
