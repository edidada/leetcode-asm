#include "test_util.h"

int **permute(int *nums, int numsSize, int *returnSize, int **returnColumnSizes);

static int g_n;
static int g_nums[8];
static int g_out[8];
static int g_used[8];
static int g_res[40320][8];
static int g_cnt;

static void rec(int depth)
{
    if (depth == g_n) {
        memcpy(g_res[g_cnt], g_out, sizeof(int) * (size_t)g_n);
        g_cnt++;
        return;
    }
    for (int i = 0; i < g_n; i++) {
        if (g_used[i] || (i > 0 && g_nums[i] == g_nums[i - 1] && !g_used[i - 1])) {
            continue;
        }
        g_used[i] = 1;
        g_out[depth] = g_nums[i];
        rec(depth + 1);
        g_used[i] = 0;
    }
}

static int contains(int (*res)[8], int cnt, const int *v, int n)
{
    for (int i = 0; i < cnt; i++) {
        if (memcmp(res[i], v, sizeof(int) * (size_t)n) == 0) {
            return i;
        }
    }
    return -1;
}

static void check_case(int *nums, int n)
{
    int *cols = NULL;
    int size = -1;
    int **got = permute(nums, n, &size, &cols);

    g_n = n;
    memcpy(g_nums, nums, sizeof(int) * (size_t)n);
    memset(g_used, 0, sizeof(g_used));
    g_cnt = 0;
    rec(0);

    CHECK_EQ_INT(size, g_cnt);
    for (int i = 0; i < size; i++) {
        CHECK_EQ_INT(cols[i], n);
    }
    /* 每个结果必须是原数组的重排，且两两不重复 */
    static int seen[40320][8];
    for (int i = 0; i < size; i++) {
        int cnt[16] = {0};
        for (int j = 0; j < n; j++) {
            cnt[got[i][j] + 8]++;
        }
        for (int j = 0; j < n; j++) {
            cnt[nums[j] + 8]--;
        }
        for (int k = 0; k < 16; k++) {
            CHECK_EQ_INT(cnt[k], 0);
        }
        CHECK(contains(seen, i, got[i], n) < 0);
        memcpy(seen[i], got[i], sizeof(int) * (size_t)n);
        CHECK(contains(g_res, g_cnt, got[i], n) >= 0);
    }
}

int main(void)
{
    int a1[] = {1};
    check_case(a1, 1);

    int a2[] = {0, 1};
    check_case(a2, 2);

    int a3[] = {1, 2, 3};
    check_case(a3, 3);
    {
        int size = -1, *cols = NULL;
        int **r = permute(a3, 3, &size, &cols);
        CHECK_EQ_INT(size, 6);
        CHECK_EQ_INT(cols[0], 3);
        CHECK_INT_ARRAY(r[0], a3, 3);
    }

    int a4[] = {-1, 2, 0, 3};
    check_case(a4, 4);

    int a5[] = {5, 4, 3, 2, 1, 0};
    check_case(a5, 6);

    puts("46. Permutations: OK");
    return 0;
}
