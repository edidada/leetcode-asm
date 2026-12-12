#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "test_util.h"

int **subsetsWithDup(int *nums, int numsSize, int *returnSize, int **returnColumnSizes);

#define MAXS 2048

static int rref[MAXS][16];
static int rrefc[MAXS];
static int rrefn;
static int cur[16];
static int curn;

static int cmp_int(const void *a, const void *b)
{
    int x = *(const int *)a, y = *(const int *)b;
    return (x > y) - (x < y);
}

static int cmp_str(const void *a, const void *b)
{
    return strcmp(*(const char *const *)a, *(const char *const *)b);
}

static void rec(int *a, int n, int start)
{
    memcpy(rref[rrefn], cur, sizeof(int) * (size_t)curn);
    rrefc[rrefn] = curn;
    rrefn++;
    for (int i = start; i < n; i++) {
        if (i > start && a[i] == a[i - 1]) {
            continue;
        }
        cur[curn++] = a[i];
        rec(a, n, i + 1);
        curn--;
    }
}

static char *join_sets(int **rows, int *cols, int n)
{
    char **lines = (char **)malloc(sizeof(char *) * (size_t)(n > 0 ? n : 1));
    for (int i = 0; i < n; i++) {
        lines[i] = (char *)malloc((size_t)cols[i] * 13 + 1);
        lines[i][0] = 0;
        for (int j = 0; j < cols[i]; j++) {
            char t[24];
            snprintf(t, sizeof(t), "%d,", rows[i][j]);
            strcat(lines[i], t);
        }
    }
    qsort(lines, (size_t)n, sizeof(char *), cmp_str);
    size_t total = 1;
    for (int i = 0; i < n; i++) {
        total += strlen(lines[i]) + 1;
    }
    char *out = (char *)malloc(total + 1);
    out[0] = 0;
    for (int i = 0; i < n; i++) {
        if (i) {
            strcat(out, ";");
        }
        strcat(out, lines[i]);
        free(lines[i]);
    }
    free(lines);
    return out;
}

static void check_case(int *nums, int n)
{
    int *sorted = (int *)malloc(sizeof(int) * (size_t)(n > 0 ? n : 1));
    memcpy(sorted, nums, sizeof(int) * (size_t)n);
    qsort(sorted, (size_t)n, sizeof(int), cmp_int);
    rrefn = 0;
    curn = 0;
    rec(sorted, n, 0);

    int *in = (int *)malloc(sizeof(int) * (size_t)(n > 0 ? n : 1));
    memcpy(in, nums, sizeof(int) * (size_t)n);
    int size = -1;
    int *cols = NULL;
    int **got = subsetsWithDup(in, n, &size, &cols);

    int **rows = (int **)malloc(sizeof(int *) * (size_t)(rrefn > 0 ? rrefn : 1));
    for (int i = 0; i < rrefn; i++) {
        rows[i] = rref[i];
    }
    char *gc = join_sets(got, cols, size);
    char *ec = join_sets(rows, rrefc, rrefn);
    CHECK_STR_EQ(gc, ec);
    free(gc);
    free(ec);
    free(rows);
    free(in);
    free(sorted);
}

int main(void)
{
    {
        int a[] = {1, 2, 2};
        check_case(a, 3);
    }
    {
        int a[] = {0};
        check_case(a, 1);
    }
    {
        int a[] = {4, 4, 4, 1, 4};
        check_case(a, 5);
    }
    {
        int a[] = {1, 2, 3};
        check_case(a, 3);
    }

    unsigned seed = 24680u;
    for (int it = 0; it < 30; it++) {
        seed = seed * 1103515245u + 12345u;
        int n = (int)((seed >> 16) % 7);
        int v[7];
        for (int i = 0; i < n; i++) {
            seed = seed * 1103515245u + 12345u;
            v[i] = (int)((seed >> 16) % 4) - 1;
        }
        check_case(v, n);
    }

    puts("90. Subsets II: OK");
    return 0;
}
