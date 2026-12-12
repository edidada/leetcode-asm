#include "test_util.h"

int *pancakeSort(int *arr, int arrSize, int *returnSize);

static int apply(int *a, int n, int *ops, int cnt)
{
    for (int i = 0; i < cnt; i++) {
        int k = ops[i];
        if (k < 1 || k > n) return 0;
        for (int l = 0, r = k - 1; l < r; l++, r--) {
            int t = a[l];
            a[l] = a[r];
            a[r] = t;
        }
    }
    for (int i = 1; i < n; i++)
        if (a[i - 1] > a[i]) return 0;
    return 1;
}

int main(void)
{
    int a[] = {3, 2, 4, 1};
    int b[4];
    for (int i = 0; i < 4; i++) b[i] = a[i];
    int n = 0;
    int *ops = pancakeSort(a, 4, &n);
    CHECK_EQ_INT(apply(b, 4, ops, n), 1);
    CHECK_EQ_INT(n <= 20, 1);

    int c[] = {1, 2, 3};
    int d[3];
    for (int i = 0; i < 3; i++) d[i] = c[i];
    int n2 = 0;
    int *ops2 = pancakeSort(c, 3, &n2);
    CHECK_EQ_INT(apply(d, 3, ops2, n2), 1);
    puts("969. Pancake Sorting: OK");
    return 0;
}