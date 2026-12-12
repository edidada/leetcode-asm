#include "test_util.h"

int **permuteUnique(int *nums, int numsSize, int *returnSize, int **returnColumnSizes);

static int cmp_int(const void *a, const void *b)
{
    int x = *(const int *)a, y = *(const int *)b;
    return (x > y) - (x < y);
}

static int ref_n, ref_cnt;
static int ref_a[8], ref_path[8], ref_used[8];
static int ref_flat[40320 * 8];

static void ref_rec(int d)
{
    if (d == ref_n) {
        memcpy(ref_flat + ref_cnt * 8, ref_path, sizeof(int) * (size_t)ref_n);
        ref_cnt++;
        return;
    }
    for (int i = 0; i < ref_n; i++) {
        if (ref_used[i]) {
            continue;
        }
        if (i > 0 && ref_a[i] == ref_a[i - 1] && !ref_used[i - 1]) {
            continue;
        }
        ref_used[i] = 1;
        ref_path[d] = ref_a[i];
        ref_rec(d + 1);
        ref_used[i] = 0;
    }
}

static void check_case(int *nums, int n, int expect)
{
    int in[8];
    memcpy(in, nums, sizeof(int) * (size_t)n);

    ref_n = n;
    memcpy(ref_a, nums, sizeof(int) * (size_t)n);
    qsort(ref_a, (size_t)n, sizeof(int), cmp_int);
    ref_cnt = 0;
    memset(ref_used, 0, sizeof(ref_used));
    ref_rec(0);
    if (expect >= 0) {
        CHECK_EQ_INT(ref_cnt, expect);
    }

    int size = -1;
    int *cols = NULL;
    int **got = permuteUnique(in, n, &size, &cols);

    for (int i = 0; i < n; i++) {
        CHECK_EQ_INT(in[i], nums[i]);
    }
    CHECK_EQ_INT(size, ref_cnt);
    for (int i = 0; i < size; i++) {
        CHECK_EQ_INT(cols[i], n);
        CHECK_INT_ARRAY(got[i], ref_flat + i * 8, n);
    }
}

int main(void)
{
    int a[] = {1, 1, 2};
    check_case(a, 3, 3);
    int b[] = {1, 2, 3};
    check_case(b, 3, 6);
    int c[] = {1};
    check_case(c, 1, 1);
    int d[] = {1, 1, 1, 1};
    check_case(d, 4, 1);
    int e[] = {0, 1, 0, 1};
    check_case(e, 4, 6);
    int f[] = {-1, 2, -1, 2, 0};
    check_case(f, 5, 30);

    unsigned seed = 13579u;
    for (int it = 0; it < 60; it++) {
        seed = seed * 1103515245u + 12345u;
        int n = (int)((seed >> 16) % 6) + 1;
        int v[6];
        for (int i = 0; i < n; i++) {
            seed = seed * 1103515245u + 12345u;
            v[i] = (int)((seed >> 16) % 4) - 2;
        }
        check_case(v, n, -1);
    }

    puts("47. Permutations II: OK");
    return 0;
}
