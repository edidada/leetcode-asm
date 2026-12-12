#include <stdbool.h>
#include <stdlib.h>
#include "test_util.h"

long long *rangeWeightedSum(int *nums, int n, int **queries, int queriesSize,
                            int *queriesColSize, int *returnSize);

static int cols[4] = {3, 3, 3, 3};

#define BIG_N 200
#define BIG_Q 300

static int big_nums[BIG_N];
static int big_rows[BIG_Q][3];
static int *big_qrow[BIG_Q];

int main(void)
{
    int a[] = {1, 2, 3, 4, 5};
    int q1[] = {2, 0, 2};
    int q2[] = {1, 2, 6};
    int q3[] = {2, 1, 3};
    int q4[] = {2, 3, 4};
    int *qa[] = {q1, q2, q3, q4};
    int n = 0;
    long long *r = rangeWeightedSum(a, 5, qa, 4, cols, &n);
    CHECK_EQ_INT(n, 3);
    CHECK_EQ_INT(r[0], 14);
    CHECK_EQ_INT(r[1], 26);
    CHECK_EQ_INT(r[2], 14);

    int b[] = {10, 20};
    int u1[] = {1, 0, 5};
    int u2[] = {1, 1, 15};
    int *qb[] = {u1, u2};
    n = 0;
    r = rangeWeightedSum(b, 2, qb, 2, cols, &n);
    CHECK_EQ_INT(n, 0);

    int c[] = {2, 3, 3, 6};
    int v1[] = {2, 0, 3};
    int v2[] = {2, 3, 3};
    int v3[] = {1, 3, 4};
    int v4[] = {2, 0, 3};
    int v5[] = {2, 1, 3};
    int *qc[] = {v1, v2, v3, v4, v5};
    n = 0;
    r = rangeWeightedSum(c, 4, qc, 5, cols, &n);
    CHECK_EQ_INT(n, 4);
    CHECK_EQ_INT(r[0], 41);
    CHECK_EQ_INT(r[1], 6);
    CHECK_EQ_INT(r[2], 33);
    CHECK_EQ_INT(r[3], 21);

    /* 与暴力实现交叉验证 */
    {
        static int brute[BIG_N];
        static long long expect[BIG_Q];
        unsigned seed = 12345u;
        int expectCnt = 0;

        for (int i = 0; i < BIG_N; i++) {
            seed = seed * 1103515245u + 12345u;
            big_nums[i] = (int)((seed >> 16) % 100000u) + 1;
            brute[i] = big_nums[i];
        }

        for (int i = 0; i < BIG_Q; i++) {
            seed = seed * 1103515245u + 12345u;
            unsigned w = seed;
            seed = seed * 1103515245u + 12345u;
            unsigned v = seed;
            if (i % 3 == 0) {
                int idx = (int)(w % BIG_N);
                int val = (int)(v % 100000u) + 1;
                big_rows[i][0] = 1;
                big_rows[i][1] = idx;
                big_rows[i][2] = val;
                brute[idx] = val;
            } else {
                int l = (int)(w % BIG_N);
                int rr = (int)(v % BIG_N);
                long long sum = 0;
                if (l > rr) {
                    int t = l;
                    l = rr;
                    rr = t;
                }
                big_rows[i][0] = 2;
                big_rows[i][1] = l;
                big_rows[i][2] = rr;
                for (int j = l; j <= rr; j++) {
                    sum += (long long)(j - l + 1) * brute[j];
                }
                expect[expectCnt++] = sum;
            }
            big_qrow[i] = big_rows[i];
        }

        n = 0;
        r = rangeWeightedSum(big_nums, BIG_N, big_qrow, BIG_Q, cols, &n);
        CHECK_EQ_INT(n, expectCnt);
        for (int i = 0; i < expectCnt; i++) {
            CHECK_EQ_INT(r[i], expect[i]);
        }
    }

    puts("4128. Weighted Range Sum Queries: OK");
    return 0;
}
