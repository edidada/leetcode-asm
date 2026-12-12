#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

long long *findMaxSum(int *nums1, int nums1Size, int *nums2, int nums2Size,
                      int k, int *returnSize);

static void check(int *n1, int *n2, int n, int k, const long long *expect)
{
    int size = 0;
    long long *r = findMaxSum(n1, n, n2, n, k, &size);
    CHECK_EQ_INT(size, n);
    for (int i = 0; i < n; ++i)
        CHECK_EQ_INT(r[i], expect[i]);
}

int main(void)
{
    int a1[] = {4, 2, 1, 5, 3};
    int b1[] = {10, 20, 30, 40, 50};
    long long x1[] = {80, 30, 0, 80, 50};
    check(a1, b1, 5, 2, x1);

    int a2[] = {2, 2, 2, 2};
    int b2[] = {3, 1, 2, 3};
    long long x2[] = {0, 0, 0, 0};
    check(a2, b2, 4, 1, x2);

    int a3[] = {1, 2, 3};
    int b3[] = {10, 20, 30};
    long long x3[] = {0, 10, 20};
    check(a3, b3, 3, 1, x3);

    int a4[] = {1, 2};
    int b4[] = {5, 6};
    long long x4[] = {0, 5};
    check(a4, b4, 2, 5, x4);

    puts("3478. Choose K Elements With Maximum Sum: OK");
    return 0;
}
