#include "test_util.h"

int **subsets(int *nums, int numsSize, int *returnSize, int **returnColumnSizes);

static int rn;
static int rflat[1024 * 10];
static int rcols[1024];

static int build_ref(int *nums)
{
    int total = 1 << rn;
    int idx = 0;
    for (int mask = 0; mask < total; mask++) {
        int c = 0;
        for (int i = 0; i < rn; i++) {
            if (mask & (1 << i)) {
                rflat[idx * 10 + c] = nums[i];
                c++;
            }
        }
        rcols[idx] = c;
        idx++;
    }
    return total;
}

static void check_case(int *nums, int n, int expect)
{
    int in[10];
    memcpy(in, nums, sizeof(int) * (size_t)n);
    rn = n;
    int refn = build_ref(nums);
    if (expect >= 0) {
        CHECK_EQ_INT(refn, expect);
    }

    int size = -1;
    int *cols = NULL;
    int **got = subsets(in, n, &size, &cols);

    for (int i = 0; i < n; i++) {
        CHECK_EQ_INT(in[i], nums[i]);
    }
    CHECK_EQ_INT(size, refn);
    for (int i = 0; i < size; i++) {
        CHECK_EQ_INT(cols[i], rcols[i]);
        CHECK_INT_ARRAY(got[i], rflat + i * 10, rcols[i]);
    }
}

int main(void)
{
    int a[] = {1, 2, 3};
    check_case(a, 3, 8);
    int b[] = {0};
    check_case(b, 1, 2);
    check_case(b, 0, 1);
    int c[] = {5, -1, 3, 7};
    check_case(c, 4, 16);

    unsigned seed = 97531u;
    for (int it = 0; it < 40; it++) {
        seed = seed * 1103515245u + 12345u;
        int n = (int)((seed >> 16) % 9);
        int v[9];
        for (int i = 0; i < n; i++) {
            seed = seed * 1103515245u + 12345u;
            v[i] = (int)((seed >> 16) % 11) - 5;
        }
        check_case(v, n, -1);
    }

    puts("78. Subsets: OK");
    return 0;
}
