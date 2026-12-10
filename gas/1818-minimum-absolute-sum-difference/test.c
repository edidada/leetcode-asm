#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minAbsoluteSumDiff(int *nums1, int *nums2, int n);

int main(void)
{
    int a1[] = {1, 7, 5};
    int b1[] = {2, 3, 5};
    CHECK_EQ_INT(minAbsoluteSumDiff(a1, b1, 3), 3);

    int a2[] = {2, 4, 6, 8, 10};
    int b2[] = {2, 4, 6, 8, 10};
    CHECK_EQ_INT(minAbsoluteSumDiff(a2, b2, 5), 0);

    int a3[] = {1, 10, 4, 4, 2, 7};
    int b3[] = {9, 3, 5, 1, 7, 4};
    CHECK_EQ_INT(minAbsoluteSumDiff(a3, b3, 6), 20);

    int a4[] = {5};
    int b4[] = {3};
    CHECK_EQ_INT(minAbsoluteSumDiff(a4, b4, 1), 2);

    int a5[] = {1, 1};
    int b5[] = {1, 1};
    CHECK_EQ_INT(minAbsoluteSumDiff(a5, b5, 2), 0);

    puts("1818. Minimum Absolute Sum Difference: OK");
    return 0;
}
