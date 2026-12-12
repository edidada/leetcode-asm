#include "test_util.h"

int longestMirrorSubsequence(int *nums, int n);

/* 暴力：枚举所有子集，再枚举前半/后半的分界 */
static int brute(const int *a, int n)
{
    int best = 1;
    for (int mask = 1; mask < (1 << n); mask++) {
        int idx[16];
        int m = 0;
        for (int i = 0; i < n; i++) {
            if (mask >> i & 1) {
                idx[m++] = i;
            }
        }
        for (int h = 1; 2 * h <= m; h++) {
            int s1 = 0;
            int s2 = 0;
            for (int t = 0; t < h; t++) {
                s1 += a[idx[t]];
            }
            for (int t = m - h; t < m; t++) {
                s2 += a[idx[t]];
            }
            if (s1 == s2) {
                int len = (m == 2 * h) ? 2 * h : 2 * h + 1;
                if (len > best) {
                    best = len;
                }
            }
        }
    }
    return best;
}

int main(void)
{
    int a[] = {4, -5, 9, 2, 3, -4};
    CHECK_EQ_INT(longestMirrorSubsequence(a, 6), 5);

    int b[] = {1, 2, 1, 2};
    CHECK_EQ_INT(longestMirrorSubsequence(b, 4), 4);

    int c[] = {1, 2, 3};
    CHECK_EQ_INT(longestMirrorSubsequence(c, 3), 1);

    int d[] = {5};
    CHECK_EQ_INT(longestMirrorSubsequence(d, 1), 1);

    int e[] = {-1, -1};
    CHECK_EQ_INT(longestMirrorSubsequence(e, 2), 2);

    int f[] = {0, 0, 0};
    CHECK_EQ_INT(longestMirrorSubsequence(f, 3), 3);

    /* 与暴力实现随机交叉验证 */
    {
        static int r[12];
        unsigned seed = 20261212u;
        for (int iter = 0; iter < 60; iter++) {
            seed = seed * 1103515245u + 12345u;
            int n = (int)((seed >> 16) % 9u) + 1;
            for (int i = 0; i < n; i++) {
                seed = seed * 1103515245u + 12345u;
                r[i] = (int)((seed >> 16) % 5u) - 2;
            }
            int want = brute(r, n);
            int got = longestMirrorSubsequence(r, n);
            if (got != want) {
                fprintf(stderr, "rand case n=%d nums=[", n);
                for (int i = 0; i < n; i++) {
                    fprintf(stderr, "%d%s", r[i], i + 1 == n ? "" : ",");
                }
                fprintf(stderr, "] expected %d got %d\n", want, got);
            }
            CHECK_EQ_INT(got, want);
        }
    }

    /* 规模压力：n = 50，全 20 */
    {
        static int big[50];
        for (int i = 0; i < 50; i++) {
            big[i] = 20;
        }
        CHECK_EQ_INT(longestMirrorSubsequence(big, 50), 50);
    }

    puts("4133. Longest Mirror Subsequence: OK");
    return 0;
}
