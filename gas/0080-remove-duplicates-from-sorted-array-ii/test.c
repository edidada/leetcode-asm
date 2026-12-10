#include "test_util.h"

int removeDuplicates2(int *nums, int numsSize);

static void check(int *a, int n, int expect_len, int *expect)
{
    int len = removeDuplicates2(a, n);
    CHECK_EQ_INT(len, expect_len);
    for (int i = 0; i < expect_len; ++i) {
        CHECK_EQ_INT(a[i], expect[i]);
    }
}

int main(void)
{
    int a1[] = {1, 1, 1, 2, 2, 3};
    int e1[] = {1, 1, 2, 2, 3};
    check(a1, 6, 5, e1);

    int a2[] = {0, 0, 1, 1, 1, 1, 2, 3, 3};
    int e2[] = {0, 0, 1, 1, 2, 3, 3};
    check(a2, 9, 7, e2);

    int a3[] = {1, 2, 3};
    int e3[] = {1, 2, 3};
    check(a3, 3, 3, e3);

    int a4[] = {1, 1};
    int e4[] = {1, 1};
    check(a4, 2, 2, e4);

    puts("80. Remove Duplicates from Sorted Array II: OK");
    return 0;
}
