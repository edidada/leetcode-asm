#include "test_util.h"

int *sortByAbsoluteValue(int *nums, int numsSize, int *returnSize);

static void check_abs_sorted(int *a, int n)
{
    int i;
    for (i = 1; i < n; i++) {
        int p = a[i - 1] < 0 ? -a[i - 1] : a[i - 1];
        int q = a[i] < 0 ? -a[i] : a[i];
        CHECK(p <= q);
    }
}

int main(void)
{
    int a[] = {3, -1, -4, 1, 5};
    int b[] = {-100, 100};
    int c[] = {0, -1, 2, -3};
    int rs = 0;
    int *r;

    r = sortByAbsoluteValue(a, 5, &rs);
    CHECK_EQ_INT(rs, 5);
    check_abs_sorted(r, 5);

    r = sortByAbsoluteValue(b, 2, &rs);
    CHECK_EQ_INT(rs, 2);
    check_abs_sorted(r, 2);

    r = sortByAbsoluteValue(c, 4, &rs);
    CHECK_EQ_INT(rs, 4);
    check_abs_sorted(r, 4);

    puts("3667. Sort Array By Absolute Value: OK");
    return 0;
}
