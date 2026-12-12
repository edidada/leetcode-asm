#include "test_util.h"

int **combinationSum2(int *candidates, int candidatesSize, int target,
                      int *returnSize, int **returnColumnSizes);

static int cmp_int(const void *a, const void *b)
{
    int x = *(const int *)a, y = *(const int *)b;
    return (x > y) - (x < y);
}

static int ra[64], rn, rtarget, rcnt;
static int rpath[64], rflat[512 * 16];

static void rrec(int start, int rem, int depth)
{
    if (rem == 0) {
        memcpy(rflat + rcnt * 16, rpath, sizeof(int) * (size_t)depth);
        rcnt++;
        return;
    }
    for (int i = start; i < rn; i++) {
        if (i > start && ra[i] == ra[i - 1]) {
            continue;
        }
        if (ra[i] > rem) {
            break;
        }
        rpath[depth] = ra[i];
        rrec(i + 1, rem - ra[i], depth + 1);
    }
}

static void check_case(int *cand, int n, int target, int expect)
{
    int in[64];
    memcpy(in, cand, sizeof(int) * (size_t)n);

    rn = n;
    memcpy(ra, cand, sizeof(int) * (size_t)n);
    qsort(ra, (size_t)n, sizeof(int), cmp_int);
    rtarget = target;
    rcnt = 0;
    rrec(0, target, 0);
    if (expect >= 0) {
        CHECK_EQ_INT(rcnt, expect);
    }

    int size = -1;
    int *cols = NULL;
    int **got = combinationSum2(in, n, target, &size, &cols);

    for (int i = 0; i < n; i++) {
        CHECK_EQ_INT(in[i], cand[i]);
    }
    CHECK_EQ_INT(size, rcnt);
    for (int i = 0; i < size; i++) {
        CHECK_INT_ARRAY(got[i], rflat + i * 16, cols[i]);
    }
}

int main(void)
{
    {
        int a[] = {10, 1, 2, 7, 6, 1, 5};
        check_case(a, 7, 8, 4);
    }
    {
        int a[] = {2, 5, 2, 1, 2};
        check_case(a, 5, 5, 2);
    }
    {
        int a[] = {1, 1, 1};
        check_case(a, 3, 3, 1);
    }
    {
        int a[] = {3};
        check_case(a, 1, 1, 0);
    }

    unsigned seed = 8642u;
    for (int it = 0; it < 40; it++) {
        seed = seed * 1103515245u + 12345u;
        int n = (int)((seed >> 16) % 8) + 1;
        int v[8];
        for (int i = 0; i < n; i++) {
            seed = seed * 1103515245u + 12345u;
            v[i] = (int)((seed >> 16) % 7) + 1;
        }
        seed = seed * 1103515245u + 12345u;
        int target = (int)((seed >> 16) % 15) + 1;
        check_case(v, n, target, -1);
    }

    puts("40. Combination Sum II: OK");
    return 0;
}
