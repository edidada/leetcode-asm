#include "test_util.h"

int **threeSum(int *nums, int numsSize, int *returnSize, int **returnColumnSizes);

static int cmp_int(const void *a, const void *b)
{
    int x = *(const int *)a, y = *(const int *)b;
    return (x > y) - (x < y);
}

/* 与解法同算法的参考实现，结果写入平铺的 int 缓冲，返回组数 */
static int ref_three(int *nums, int n, int *flat)
{
    int a[3000];
    memcpy(a, nums, sizeof(int) * (size_t)n);
    qsort(a, (size_t)n, sizeof(int), cmp_int);
    int cnt = 0;
    for (int i = 0; i + 2 < n; i++) {
        if (i > 0 && a[i] == a[i - 1]) {
            continue;
        }
        int l = i + 1, r = n - 1;
        while (l < r) {
            int s = a[i] + a[l] + a[r];
            if (s < 0) {
                l++;
            } else if (s > 0) {
                r--;
            } else {
                flat[cnt * 3 + 0] = a[i];
                flat[cnt * 3 + 1] = a[l];
                flat[cnt * 3 + 2] = a[r];
                cnt++;
                l++;
                r--;
                while (l < r && a[l] == a[l - 1]) {
                    l++;
                }
                while (l < r && a[r] == a[r + 1]) {
                    r--;
                }
            }
        }
    }
    return cnt;
}

static void check_case(int *nums, int n, int expect_cnt)
{
    int *in = (int *)malloc(sizeof(int) * (size_t)n);
    memcpy(in, nums, sizeof(int) * (size_t)n);

    int size = -1;
    int *cols = NULL;
    int **got = threeSum(in, n, &size, &cols);
    for (int i = 0; i < n; i++) {
        CHECK_EQ_INT(in[i], nums[i]); /* 不得修改调用方数组 */
    }

    static int flat[3000 * 3];
    int exp_n = ref_three(nums, n, flat);
    if (expect_cnt >= 0) {
        CHECK_EQ_INT(exp_n, expect_cnt);
    }
    CHECK_EQ_INT(size, exp_n);
    for (int i = 0; i < size; i++) {
        CHECK_EQ_INT(cols[i], 3);
        CHECK_INT_ARRAY(got[i], flat + i * 3, 3);
    }
}

int main(void)
{
    {
        int a[] = {-1, 0, 1, 2, -1, -4};
        check_case(a, 6, 2);
    }
    {
        int a[] = {0, 1, 1};
        check_case(a, 3, 0);
    }
    {
        int a[] = {0, 0, 0, 0};
        check_case(a, 4, 1);
    }
    {
        int a[] = {-2, 0, 1, 1, 2};
        check_case(a, 5, 2);
    }
    {
        int a[] = {1, 2};
        int size = -1, *cols = NULL;
        int **got = threeSum(a, 2, &size, &cols);
        CHECK_EQ_INT(size, 0);
        CHECK(got != NULL);
    }

    unsigned seed = 13579u;
    for (int it = 0; it < 300; it++) {
        seed = seed * 1103515245u + 12345u;
        int n = (int)((seed >> 16) % 12);
        int a[12];
        for (int i = 0; i < n; i++) {
            seed = seed * 1103515245u + 12345u;
            a[i] = (int)((seed >> 16) % 9) - 4;
        }
        check_case(a, n, -1);
    }

    puts("15. 3Sum: OK");
    return 0;
}
