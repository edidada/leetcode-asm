#include "test_util.h"

int **combinationSum(int *candidates, int candidatesSize, int target, int *returnSize,
                     int **returnColumnSizes);

static int g_cand[64];
static int g_n;
static int g_path[64];
static int g_flat[1024][24];
static int g_dep[1024];
static int g_cnt;

static void rec(int start, int rem, int depth)
{
    if (rem == 0) {
        memcpy(g_flat[g_cnt], g_path, sizeof(int) * (size_t)depth);
        g_dep[g_cnt] = depth;
        g_cnt++;
        return;
    }
    for (int i = start; i < g_n; i++) {
        if (g_cand[i] > rem) {
            continue;
        }
        g_path[depth] = g_cand[i];
        rec(i, rem - g_cand[i], depth + 1);
    }
}

static void check_case(int *cand, int n, int target)
{
    int *in = (int *)malloc(sizeof(int) * (size_t)n);
    memcpy(in, cand, sizeof(int) * (size_t)n);

    int size = -1;
    int *cols = NULL;
    int **got = combinationSum(in, n, target, &size, &cols);
    for (int i = 0; i < n; i++) {
        CHECK_EQ_INT(in[i], cand[i]);
    }

    memcpy(g_cand, cand, sizeof(int) * (size_t)n);
    g_n = n;
    g_cnt = 0;
    rec(0, target, 0);

    CHECK_EQ_INT(size, g_cnt);
    for (int i = 0; i < size; i++) {
        CHECK_EQ_INT(cols[i], g_dep[i]);
        int sum = 0;
        for (int k = 0; k < cols[i]; k++) {
            sum += got[i][k];
        }
        CHECK_EQ_INT(sum, target);
        CHECK_INT_ARRAY(got[i], g_flat[i], g_dep[i]);
    }
}

int main(void)
{
    {
        int c[] = {2, 3, 6, 7};
        check_case(c, 4, 7);
    }
    {
        int c[] = {2, 3, 5};
        check_case(c, 3, 8);
    }
    {
        int c[] = {2};
        check_case(c, 1, 1);
    }
    {
        int c[] = {8, 2, 4, 6};
        check_case(c, 4, 6);
    }
    {
        int c[] = {7, 3, 2};
        check_case(c, 3, 12);
    }

    int size = -1;
    int *cols = NULL;
    int c[] = {2, 3, 6, 7};
    int **r = combinationSum(c, 4, 7, &size, &cols);
    CHECK_EQ_INT(size, 2);
    int e0[] = {2, 2, 3};
    int e1[] = {7};
    CHECK_INT_ARRAY(r[0], e0, 3);
    CHECK_INT_ARRAY(r[1], e1, 1);

    puts("39. Combination Sum: OK");
    return 0;
}
