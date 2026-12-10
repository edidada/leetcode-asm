#include "test_util.h"

void sortColors(int *nums, int numsSize);

static void check(int *a, int n, int *expect)
{
    sortColors(a, n);
    for (int i = 0; i < n; ++i) {
        CHECK_EQ_INT(a[i], expect[i]);
    }
}

int main(void)
{
    int a1[] = {2, 0, 2, 1, 1, 0};
    int e1[] = {0, 0, 1, 1, 2, 2};
    check(a1, 6, e1);

    int a2[] = {2, 0, 1};
    int e2[] = {0, 1, 2};
    check(a2, 3, e2);

    int a3[] = {0};
    int e3[] = {0};
    check(a3, 1, e3);

    int a4[] = {2, 2, 0, 0};
    int e4[] = {0, 0, 2, 2};
    check(a4, 4, e4);

    puts("75. Sort Colors: OK");
    return 0;
}
