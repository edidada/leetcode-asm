#include "test_util.h"

void nextPermutation(int *nums, int numsSize);

static void check_one(int *in, int n, const int *expect)
{
    int a[8];
    for (int i = 0; i < n; i++) {
        a[i] = in[i];
    }
    nextPermutation(a, n);
    CHECK_INT_ARRAY(a, expect, n);
}

/* 多重集合的全排列（字典序） */
static int perms[720][8];
static int pcount;
static int plen;

static void gen(const int *s, int n, int *used, int *cur, int depth)
{
    if (depth == n) {
        for (int i = 0; i < n; i++) {
            perms[pcount][i] = cur[i];
        }
        pcount++;
        return;
    }
    for (int i = 0; i < n; i++) {
        if (used[i]) {
            continue;
        }
        if (i > 0 && s[i] == s[i - 1] && !used[i - 1]) {
            continue;
        }
        used[i] = 1;
        cur[depth] = s[i];
        gen(s, n, used, cur, depth + 1);
        used[i] = 0;
    }
}

int main(void)
{
    int c1[] = {1, 2, 3};
    int e1[] = {1, 3, 2};
    check_one(c1, 3, e1);

    int c2[] = {3, 2, 1};
    int e2[] = {1, 2, 3};
    check_one(c2, 3, e2);

    int c3[] = {1, 1, 5};
    int e3[] = {1, 5, 1};
    check_one(c3, 3, e3);

    int c4[] = {1};
    int e4[] = {1};
    check_one(c4, 1, e4);

    int c5[] = {1, 3, 2};
    int e5[] = {2, 1, 3};
    check_one(c5, 3, e5);

    int c6[] = {2, 3, 1};
    int e6[] = {3, 1, 2};
    check_one(c6, 3, e6);

    int c7[] = {1, 5, 1};
    int e7[] = {5, 1, 1};
    check_one(c7, 3, e7);

    int c8[] = {1, 1};
    int e8[] = {1, 1};
    check_one(c8, 2, e8);

    int c9[] = {4, 3, 5, 2, 1};
    int e9[] = {4, 5, 1, 2, 3};
    check_one(c9, 5, e9);

    /* 随机对拍：与「多重集合全排列表」比较 */
    unsigned seed = 7u;
    for (int it = 0; it < 300; it++) {
        seed = seed * 1103515245u + 12345u;
        int n = 1 + (int)((seed >> 16) % 6);
        int a[8];
        for (int i = 0; i < n; i++) {
            seed = seed * 1103515245u + 12345u;
            a[i] = (int)((seed >> 16) % 4);
        }

        int s[8];
        for (int i = 0; i < n; i++) {
            s[i] = a[i];
        }
        for (int i = 1; i < n; i++) { /* 插入排序 */
            int key = s[i];
            int k = i - 1;
            while (k >= 0 && s[k] > key) {
                s[k + 1] = s[k];
                k--;
            }
            s[k + 1] = key;
        }

        pcount = 0;
        plen = n;
        int used[8] = {0};
        int cur[8];
        gen(s, n, used, cur, 0);

        int pos = -1;
        for (int p = 0; p < pcount; p++) {
            int same = 1;
            for (int i = 0; i < n; i++) {
                if (perms[p][i] != a[i]) {
                    same = 0;
                    break;
                }
            }
            if (same) {
                pos = p;
                break;
            }
        }
        CHECK(pos >= 0);
        const int *expect = (pos + 1 < pcount) ? perms[pos + 1] : perms[0];

        int b[8];
        for (int i = 0; i < n; i++) {
            b[i] = a[i];
        }
        nextPermutation(b, n);
        for (int i = 0; i < n; i++) {
            if (b[i] != expect[i]) {
                fprintf(stderr,
                        "FAIL random it=%d n=%d index %d: expected %d, got %d\n", it,
                        n, i, expect[i], b[i]);
                exit(EXIT_FAILURE);
            }
        }
    }

    puts("31. Next Permutation: OK");
    return 0;
}
