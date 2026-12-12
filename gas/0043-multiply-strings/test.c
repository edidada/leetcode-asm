#include "test_util.h"

char *multiply(char *num1, char *num2);

static void ref_mul(const char *a, const char *b, char *out)
{
    int la = (int)strlen(a), lb = (int)strlen(b);
    int res[256] = {0};
    for (int i = la - 1; i >= 0; i--) {
        for (int j = lb - 1; j >= 0; j--) {
            res[i + j + 1] += (a[i] - '0') * (b[j] - '0');
        }
    }
    for (int k = la + lb - 1; k > 0; k--) {
        res[k - 1] += res[k] / 10;
        res[k] %= 10;
    }
    int p = 0;
    while (p < la + lb - 1 && res[p] == 0) {
        p++;
    }
    int o = 0;
    for (; p < la + lb; p++) {
        out[o++] = (char)('0' + res[p]);
    }
    out[o] = '\0';
}

static void check_case(const char *a, const char *b)
{
    char expect[256];
    ref_mul(a, b, expect);

    char *x = (char *)malloc(strlen(a) + 1);
    char *y = (char *)malloc(strlen(b) + 1);
    strcpy(x, a);
    strcpy(y, b);
    char *got = multiply(x, y);
    CHECK_STR_EQ(x, a);
    CHECK_STR_EQ(y, b);
    CHECK_STR_EQ(got, expect);
    free(got);
    free(x);
    free(y);
}

int main(void)
{
    check_case("2", "3");
    check_case("123", "456");
    check_case("0", "0");
    check_case("0", "12345");
    check_case("9", "9");
    check_case("99", "99");
    check_case("123456789", "987654321");
    check_case("1000000000", "1000000000");
    check_case("1111", "1111");
    check_case("99999999999999999999", "88888888888888888888");

    puts("43. Multiply Strings: OK");
    return 0;
}
