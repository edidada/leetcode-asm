#include "test_util.h"

char **letterCombinations(char *digits, int *returnSize);

static const char *const M[] = {"abc", "def", "ghi", "jkl", "mno", "pqrs", "tuv", "wxyz"};

static void ref_gen(const char *d, int depth, int n, char *buf, char **out, int *cnt)
{
    if (depth == n) {
        buf[depth] = '\0';
        out[*cnt] = (char *)malloc((size_t)depth + 1);
        memcpy(out[*cnt], buf, (size_t)depth + 1);
        (*cnt)++;
        return;
    }
    const char *m = M[d[depth] - '2'];
    for (int i = 0; m[i]; i++) {
        buf[depth] = m[i];
        ref_gen(d, depth + 1, n, buf, out, cnt);
    }
}

static void check_case(const char *digits)
{
    int n = (int)strlen(digits);
    char *d = (char *)malloc((size_t)n + 1);
    memcpy(d, digits, (size_t)n + 1);

    int size = -1;
    char **got = letterCombinations(d, &size);
    CHECK_STR_EQ(d, digits); /* 不得修改入参 */

    char buf[16];
    char *exp[4096];
    int exp_n = 0;
    if (n > 0) {
        ref_gen(digits, 0, n, buf, exp, &exp_n);
    }
    CHECK_EQ_INT(size, exp_n);
    for (int i = 0; i < exp_n; i++) {
        CHECK_STR_EQ(got[i], exp[i]);
        free(exp[i]);
    }
    free(d);
}

int main(void)
{
    check_case("23");
    check_case("2");
    check_case("");
    check_case("79");
    check_case("234");
    check_case("9999");
    check_case("2345");

    int size = -1;
    char **r = letterCombinations((char *)"23", &size);
    CHECK_EQ_INT(size, 9);
    CHECK_STR_EQ(r[0], "ad");
    CHECK_STR_EQ(r[8], "cf");

    puts("17. Letter Combinations of a Phone Number: OK");
    return 0;
}
