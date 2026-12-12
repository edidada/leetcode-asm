#include "test_util.h"

char ***groupAnagrams(char **strs, int strsSize, int *returnSize, int **returnColumnSizes);

static int cmp_str(const void *a, const void *b)
{
    return strcmp(*(const char *const *)a, *(const char *const *)b);
}

static char *canon(char ***groups, int n, int *cols)
{
    char **g = (char **)malloc(sizeof(char *) * (size_t)(n > 0 ? n : 1));
    for (int i = 0; i < n; i++) {
        int m = cols[i];
        char **items = (char **)malloc(sizeof(char *) * (size_t)(m > 0 ? m : 1));
        for (int j = 0; j < m; j++) {
            items[j] = groups[i][j];
        }
        qsort(items, (size_t)m, sizeof(char *), cmp_str);
        size_t len = 1;
        for (int j = 0; j < m; j++) {
            len += strlen(items[j]) + 1;
        }
        char *s = (char *)malloc(len + 1);
        s[0] = 0;
        for (int j = 0; j < m; j++) {
            if (j) {
                strcat(s, ",");
            }
            strcat(s, items[j]);
        }
        g[i] = s;
        free(items);
    }
    qsort(g, (size_t)n, sizeof(char *), cmp_str);
    size_t total = 1;
    for (int i = 0; i < n; i++) {
        total += strlen(g[i]) + 1;
    }
    char *out = (char *)malloc(total + 1);
    out[0] = 0;
    for (int i = 0; i < n; i++) {
        if (i) {
            strcat(out, ";");
        }
        strcat(out, g[i]);
        free(g[i]);
    }
    free(g);
    return out;
}

static void check_case(char **strs, int n, char ***eg, int *ecols, int ecount)
{
    char **copy = (char **)malloc(sizeof(char *) * (size_t)n);
    for (int i = 0; i < n; i++) {
        copy[i] = (char *)malloc(strlen(strs[i]) + 1);
        strcpy(copy[i], strs[i]);
    }
    int rc = 0;
    int *cols = NULL;
    char ***got = groupAnagrams(copy, n, &rc, &cols);
    CHECK(got != NULL);
    char *gc = canon(got, rc, cols);
    char *ec = canon(eg, ecount, ecols);
    CHECK_STR_EQ(gc, ec);
    free(gc);
    free(ec);
    for (int i = 0; i < rc; i++) {
        free(got[i]);
    }
    free(got);
    free(cols);
    for (int i = 0; i < n; i++) {
        free(copy[i]);
    }
    free(copy);
}

int main(void)
{
    {
        char *strs[] = {"eat", "tea", "tan", "ate", "nat", "bat"};
        char *g1[] = {"eat", "tea", "ate"};
        char *g2[] = {"tan", "nat"};
        char *g3[] = {"bat"};
        char **eg[] = {g1, g2, g3};
        int ec[] = {3, 2, 1};
        check_case(strs, 6, eg, ec, 3);
    }
    {
        char *strs[] = {""};
        char *g1[] = {""};
        char **eg[] = {g1};
        int ec[] = {1};
        check_case(strs, 1, eg, ec, 1);
    }
    {
        char *strs[] = {"a"};
        char *g1[] = {"a"};
        char **eg[] = {g1};
        int ec[] = {1};
        check_case(strs, 1, eg, ec, 1);
    }
    {
        char *strs[] = {"abc", "bca", "cab", "xyz", "zyx", "yyx"};
        char *g1[] = {"abc", "bca", "cab"};
        char *g2[] = {"xyz", "zyx"};
        char *g3[] = {"yyx"};
        char **eg[] = {g1, g2, g3};
        int ec[] = {3, 2, 1};
        check_case(strs, 6, eg, ec, 3);
    }

    puts("49. Group Anagrams: OK");
    return 0;
}
