#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "test_util.h"

char **restoreIpAddresses(char *s, int *returnSize);

static int cmp_str(const void *a, const void *b)
{
    return strcmp(*(const char *const *)a, *(const char *const *)b);
}

static char *join(char **items, int n)
{
    char **copy = (char **)malloc(sizeof(char *) * (size_t)(n > 0 ? n : 1));
    for (int i = 0; i < n; i++) {
        copy[i] = (char *)malloc(strlen(items[i]) + 1);
        strcpy(copy[i], items[i]);
    }
    qsort(copy, (size_t)n, sizeof(char *), cmp_str);
    size_t total = 1;
    for (int i = 0; i < n; i++) {
        total += strlen(copy[i]) + 1;
    }
    char *out = (char *)malloc(total + 1);
    out[0] = 0;
    for (int i = 0; i < n; i++) {
        if (i) {
            strcat(out, ";");
        }
        strcat(out, copy[i]);
        free(copy[i]);
    }
    free(copy);
    return out;
}

static void check_case(const char *s, const char *const *expect, int en)
{
    char *in = (char *)malloc(strlen(s) + 1);
    strcpy(in, s);
    int rc = -1;
    char **got = restoreIpAddresses(in, &rc);
    char **ex = (char **)malloc(sizeof(char *) * (size_t)(en > 0 ? en : 1));
    for (int i = 0; i < en; i++) {
        ex[i] = (char *)expect[i];
    }
    char *gc = join(got, rc);
    char *ec = join(ex, en);
    CHECK_EQ_INT(rc, en);
    CHECK_STR_EQ(gc, ec);
    free(gc);
    free(ec);
    free(ex);
    free(in);
}

int main(void)
{
    {
        const char *e[] = {"255.255.11.135", "255.255.111.35"};
        check_case("25525511135", e, 2);
    }
    {
        const char *e[] = {"0.0.0.0"};
        check_case("0000", e, 1);
    }
    {
        const char *e[] = {"1.1.1.1"};
        check_case("1111", e, 1);
    }
    {
        const char *e[] = {"1.0.10.23", "1.0.102.3", "10.1.0.23",
                           "10.10.2.3", "101.0.2.3"};
        check_case("101023", e, 5);
    }
    check_case("111111111111111111111", NULL, 0);
    check_case("123", NULL, 0);
    {
        const char *e[] = {"0.10.0.10", "0.100.1.0"};
        check_case("010010", e, 2);
    }

    puts("93. Restore IP Addresses: OK");
    return 0;
}
