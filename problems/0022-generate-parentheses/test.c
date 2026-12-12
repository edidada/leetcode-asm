#include "test_util.h"

char **generateParenthesis(int n, int *returnSize);

/* 参考枚举：同样先 '('/后 ')' 的字典序，逐项字符串比较 */
static void ref_gen(int n, char *buf, int open, int close, int depth, char **out, int *cnt)
{
    if (depth == 2 * n) {
        buf[depth] = '\0';
        out[*cnt] = (char *)malloc((size_t)depth + 1);
        memcpy(out[*cnt], buf, (size_t)depth + 1);
        (*cnt)++;
        return;
    }
    if (open < n) {
        buf[depth] = '(';
        ref_gen(n, buf, open + 1, close, depth + 1, out, cnt);
    }
    if (close < open) {
        buf[depth] = ')';
        ref_gen(n, buf, open, close + 1, depth + 1, out, cnt);
    }
}

static int check_case(int n)
{
    int got_n = -1;
    char **got = generateParenthesis(n, &got_n);

    char buf[64];
    char *exp[2048];
    int exp_n = 0;
    ref_gen(n, buf, 0, 0, 0, exp, &exp_n);

    if (got_n != exp_n) {
        fprintf(stderr, "FAIL n=%d: count %d expected %d\n", n, got_n, exp_n);
        return 0;
    }
    for (int i = 0; i < exp_n; i++) {
        if (strcmp(got[i], exp[i]) != 0) {
            fprintf(stderr, "FAIL n=%d at %d: got \"%s\" expected \"%s\"\n", n, i, got[i],
                    exp[i]);
            return 0;
        }
        /* 顺带校验合法性：前缀平衡、括号总数 2n */
        int bal = 0;
        for (const char *q = got[i]; *q; q++) {
            bal += (*q == '(') ? 1 : -1;
            if (bal < 0) {
                return 0;
            }
        }
        if (bal != 0 || (int)strlen(got[i]) != 2 * n) {
            return 0;
        }
    }
    for (int i = 0; i < exp_n; i++) {
        free(exp[i]);
    }
    return 1;
}

int main(void)
{
    for (int n = 1; n <= 8; n++) {
        CHECK(check_case(n));
    }

    int cnt = -1;
    char **r = generateParenthesis(3, &cnt);
    CHECK_EQ_INT(cnt, 5);
    CHECK_STR_EQ(r[0], "((()))");
    CHECK_STR_EQ(r[4], "()()()");

    puts("22. Generate Parentheses: OK");
    return 0;
}
