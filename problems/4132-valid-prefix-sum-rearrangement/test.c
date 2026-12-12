#include <string.h>
#include "test_util.h"

int *rearrangeArray(int *nums, int n, long long k, int *returnSize);

static int cmp_int(const void *a, const void *b)
{
    int x = *(const int *)a;
    int y = *(const int *)b;
    return (x > y) - (x < y);
}

/* expectEmpty = 1 表示该用例无解（返回空数组） */
static void check_case(int *nums, int n, long long k, int expectEmpty)
{
    int a[64];
    int copy[64];
    memcpy(a, nums, sizeof(int) * n);
    memcpy(copy, nums, sizeof(int) * n);

    int size = -1;
    int *r = rearrangeArray(a, n, k, &size);

    /* 不能改动调用方数组 */
    CHECK_INT_ARRAY(a, copy, n);

    if (expectEmpty) {
        CHECK_EQ_INT(size, 0);
        return;
    }

    CHECK_EQ_INT(size, n);

    /* 结果必须是原数组的一个排列 */
    int s1[64];
    int s2[64];
    memcpy(s1, nums, sizeof(int) * n);
    memcpy(s2, r, sizeof(int) * n);
    qsort(s1, n, sizeof(int), cmp_int);
    qsort(s2, n, sizeof(int), cmp_int);
    CHECK_INT_ARRAY(s2, s1, n);

    /* 任何前缀和都不能等于 k */
    long long pre = 0;
    for (int i = 0; i < n; i++) {
        pre += r[i];
        CHECK(pre != k);
    }
}

int main(void)
{
    int a[] = {3, 1, 4, 2};
    check_case(a, 4, 5, 0);

    int b[] = {1, 2, 3};
    check_case(b, 3, 6, 1);

    int c[] = {4, 5, 5};
    check_case(c, 3, 9, 0);

    int d[] = {1, 1};
    check_case(d, 2, 1, 1);

    int e[] = {5, 5};
    check_case(e, 2, 5, 1);

    int f[] = {1, 1, 7};
    check_case(f, 3, 1, 0);

    int g[] = {3, 3, 3};
    check_case(g, 3, 6, 1);

    int h[] = {2, 2, 2};
    check_case(h, 3, 4, 1);

    int i1[] = {1, 1, 1};
    check_case(i1, 3, 1, 1);
    int i2[] = {1, 1, 1};
    check_case(i2, 3, 2, 1);

    int j[] = {7};
    check_case(j, 1, 7, 1);
    int k1[] = {7};
    check_case(k1, 1, 3, 0);

    int l[] = {2, 2, 3};
    check_case(l, 3, 4, 0);

    int m[] = {1, 2, 3};
    check_case(m, 3, 3, 0);

    int n1[] = {1, 3, 5, 7, 9, 11, 13};
    check_case(n1, 7, 16, 0);

    /* 规模压力：全 2 求 k = 3，任何前缀和都是偶数 */
    {
        static int big[100000];
        static int bigcopy[100000];
        for (int i = 0; i < 100000; i++) {
            big[i] = 2;
            bigcopy[i] = 2;
        }
        int size = -1;
        int *r = rearrangeArray(big, 100000, 3, &size);
        for (int i = 0; i < 100000; i++) {
            CHECK_EQ_INT(big[i], bigcopy[i]);
        }
        CHECK_EQ_INT(size, 100000);
        long long pre = 0;
        for (int i = 0; i < 100000; i++) {
            pre += r[i];
            CHECK(pre != 3);
        }
    }

    /* 规模压力：全 1，k = 50000 时必然撞上 */
    {
        static int big[100000];
        for (int i = 0; i < 100000; i++) {
            big[i] = 1;
        }
        int size = -1;
        rearrangeArray(big, 100000, 50000, &size);
        CHECK_EQ_INT(size, 0);
    }

    puts("4132. Valid Prefix Sum Rearrangement: OK");
    return 0;
}
