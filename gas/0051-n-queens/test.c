#include "test_util.h"

char ***solveNQueens(int n, int *returnSize, int **returnColumnSizes);

static int cmp_str(const void *a, const void *b)
{
    return strcmp(*(const char *const *)a, *(const char *const *)b);
}

static char *canon(char ***boards, int n, int *cols)
{
    char **items = (char **)malloc(sizeof(char *) * (size_t)(n > 0 ? n : 1));
    for (int i = 0; i < n; i++) {
        size_t len = 1;
        for (int j = 0; j < cols[i]; j++) {
            len += strlen(boards[i][j]) + 1;
        }
        char *s = (char *)malloc(len + 1);
        s[0] = 0;
        for (int j = 0; j < cols[i]; j++) {
            if (j) {
                strcat(s, "/");
            }
            strcat(s, boards[i][j]);
        }
        items[i] = s;
    }
    qsort(items, (size_t)n, sizeof(char *), cmp_str);
    size_t total = 1;
    for (int i = 0; i < n; i++) {
        total += strlen(items[i]) + 1;
    }
    char *out = (char *)malloc(total + 1);
    out[0] = 0;
    for (int i = 0; i < n; i++) {
        if (i) {
            strcat(out, "|");
        }
        strcat(out, items[i]);
        free(items[i]);
    }
    free(items);
    return out;
}

static void check_case(int n, char ***eb, int *ecols, int ecount, int expect_count)
{
    int rc = 0;
    int *cols = NULL;
    char ***got = solveNQueens(n, &rc, &cols);
    CHECK_EQ_INT(rc, expect_count);
    if (ecount > 0) {
        char *gc = canon(got, rc, cols);
        char *ec = canon(eb, ecount, ecols);
        CHECK_STR_EQ(gc, ec);
        free(gc);
        free(ec);
        for (int i = 0; i < rc; i++) {
            for (int j = 0; j < cols[i]; j++) {
                free(got[i][j]);
            }
            free(got[i]);
        }
    }
    free(got);
    free(cols);
}

int main(void)
{
    {
        char *b1[] = {"Q"};
        char **eb[] = {b1};
        int ec[] = {1};
        check_case(1, eb, ec, 1, 1);
    }
    check_case(2, NULL, NULL, 0, 0);
    check_case(3, NULL, NULL, 0, 0);
    {
        char *b1[] = {".Q..", "...Q", "Q...", "..Q."};
        char *b2[] = {"..Q.", "Q...", "...Q", ".Q.."};
        char **eb[] = {b1, b2};
        int ec[] = {4, 4};
        check_case(4, eb, ec, 2, 2);
    }
    check_case(6, NULL, NULL, 0, 4);

    puts("51. N-Queens: OK");
    return 0;
}
