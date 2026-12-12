#include "test_util.h"

int **fourSum(int *nums, int numsSize, int target, int *returnSize, int **returnColumnSizes);

static int cmp_int(const void *a, const void *b)
{
    int x = *(const int *)a, y = *(const int *)b;
    return (x > y) - (x < y);
}

static int ref_four(int *nums, int n, int target, int *flat)
{
    int a[200];
    memcpy(a, nums, sizeof(int) * (size_t)n);
    qsort(a, (size_t)n, sizeof(int), cmp_int);
    int cnt = 0;
    for (int i = 0; i + 3 < n; i++) {
        if (i > 0 && a[i] == a[i - 1]) {
            continue;
        }
        for (int j = i + 1; j + 2 < n; j++) {
            if (j > i + 1 && a[j] == a[j - 1]) {
                continue;
            }
            int k = j + 1, l = n - 1;
            while (k < l) {
                long long s = (long long)a[i] + a[j] + a[k] + a[l];
                if (s < target) {
                    k++;
                } else if (s > target) {
                    l--;
                } else {
                    flat[cnt * 4 + 0] = a[i];
                    flat[cnt * 4 + 1] = a[j];
                    flat[cnt * 4 + 2] = a[k];
                    flat[cnt * 4 + 3] = a[l];
                    cnt++;
                    k++;
                    l--;
                    while (k < l && a[k] == a[k - 1]) {
                        k++;
                    }
                    while (k < l && a[l] == a[l + 1]) {
                        l--;
                    }
                }
            }
        }
    }
    return cnt;
}

static void check_case(int *nums, int n, int target, int expect_cnt)
{
    int *in = (int *)malloc(sizeof(int) * (size_t)n);
    memcpy(in, nums, sizeof(int) * (size_t)n);

    int size = -1;
    int *cols = NULL;
    int **got = fourSum(in, n, target, &size, &cols);
    for (int i = 0; i < n; i++) {
        CHECK_EQ_INT(in[i], nums[i]);
    }

    static int flat[200 * 4 * 8];
    int exp_n = ref_four(nums, n, target, flat);
    if (expect_cnt >= 0) {
        CHECK_EQ_INT(exp_n, expect_cnt);
    }
    CHECK_EQ_INT(size, exp_n);
    for (int i = 0; i < size; i++) {
        CHECK_EQ_INT(cols[i], 4);
        CHECK_INT_ARRAY(got[i], flat + i * 4, 4);
    }
}

int main(void)
{
    {
        int a[] = {1, 0, -1, 0, -2, 2};
        check_case(a, 6, 0, 3);
    }
    {
        int a[] = {2, 2, 2, 2, 2};
        check_case(a, 5, 8, 1);
    }
    {
        int a[] = {1000000000, 1000000000, 1000000000, 1000000000};
        check_case(a, 4, -294967296, 0);
    }
    {
        int a[] = {-3, -2, -1, 0, 0, 1, 2, 3};
        check_case(a, 8, 0, -1);
    }

    unsigned seed = 24680u;
    for (int it = 0; it < 200; it++) {
        seed = seed * 1103515245u + 12345u;
        int n = (int)((seed >> 16) % 9);
        int a[9];
        for (int i = 0; i < n; i++) {
            seed = seed * 1103515245u + 12345u;
            a[i] = (int)((seed >> 16) % 9) - 4;
        }
        seed = seed * 1103515245u + 12345u;
        int target = (int)((seed >> 16) % 11) - 5;
        check_case(a, n, target, -1);
    }

    puts("18. 4Sum: OK");
    return 0;
}
