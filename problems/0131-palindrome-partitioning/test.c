#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "test_util.h"

char ***partition(char *s, int *returnSize, int **returnColumnSizes);

static int cmp_str(const void *a, const void *b)
{
    return strcmp(*(const char *const *)a, *(const char *const *)b);
}

static char *join(char ***res, int n, int *cols)
{
    char **rows = (char **)malloc(sizeof(char *) * (size_t)(n > 0 ? n : 1));
    for (int i = 0; i < n; i++) {
        size_t total = 1;
        for (int j = 0; j < cols[i]; j++) {
            total += strlen(res[i][j]) + 1;
        }
        char *one = (char *)malloc(total + 1);
        one[0] = 0;
        for (int j = 0; j < cols[i]; j++) {
            if (j) {
                strcat(one, ",");
            }
            strcat(one, res[i][j]);
        }
        rows[i] = one;
    }
    qsort(rows, (size_t)n, sizeof(char *), cmp_str);
    size_t total = 1;
    for (int i = 0; i < n; i++) {
        total += strlen(rows[i]) + 1;
    }
    char *out = (char *)malloc(total + 1);
    out[0] = 0;
    for (int i = 0; i < n; i++) {
        if (i) {
            strcat(out, ";");
        }
        strcat(out, rows[i]);
        free(rows[i]);
    }
    free(rows);
    return out;
}

static char *join_expect(const char *const *items, int n)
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
    int *cols = NULL;
    char ***got = partition(in, &rc, &cols);
    char *g = join(got, rc, cols);
    char *e = join_expect(expect, en);
    CHECK_EQ_INT(rc, en);
    CHECK_STR_EQ(g, e);
    free(g);
    free(e);
    free(in);
}

int main(void)
{
    {
        const char *e[] = {"a,a,b", "aa,b"};
        check_case("aab", e, 2);
    }
    {
        const char *e[] = {"a"};
        check_case("a", e, 1);
    }
    {
        const char *e[] = {"a,b"};
        check_case("ab", e, 1);
    }
    {
        const char *e[] = {"a,a,a", "a,aa", "aa,a", "aaa"};
        check_case("aaa", e, 4);
    }
    puts("131. Palindrome Partitioning: OK");
    return 0;
}