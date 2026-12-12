#include "test_util.h"

int **combine(int n, int k, int *returnSize, int **returnColumnSizes);

static int rn, rk, rcnt;
static int rpath[20];
static int rflat[20000 * 20];

static void rrec(int start, int depth)
{
    if (depth == rk) {
        memcpy(rflat + rcnt * 20, rpath, sizeof(int) * (size_t)rk);
        rcnt++;
        return;
    }
    for (int v = start; v <= rn; v++) {
        rpath[depth] = v;
        rrec(v + 1, depth + 1);
    }
}

static void check_case(int n, int k, int expect)
{
    rn = n;
    rk = k;
    rcnt = 0;
    rrec(1, 0);
    if (expect >= 0) {
        CHECK_EQ_INT(rcnt, expect);
    }

    int size = -1;
    int *cols = NULL;
    int **got = combine(n, k, &size, &cols);
    CHECK_EQ_INT(size, rcnt);
    for (int i = 0; i < size; i++) {
        CHECK_EQ_INT(cols[i], k);
        CHECK_INT_ARRAY(got[i], rflat + i * 20, k);
    }
}

int main(void)
{
    check_case(4, 2, 6);
    check_case(1, 1, 1);
    check_case(5, 3, 10);
    check_case(6, 6, 1);
    check_case(10, 5, 252);

    unsigned seed = 2468u;
    for (int it = 0; it < 40; it++) {
        seed = seed * 1103515245u + 12345u;
        int n = (int)((seed >> 16) % 8) + 1;
        seed = seed * 1103515245u + 12345u;
        int k = (int)((seed >> 16) % n) + 1;
        check_case(n, k, -1);
    }

    puts("77. Combinations: OK");
    return 0;
}
