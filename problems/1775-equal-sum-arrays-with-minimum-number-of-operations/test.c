#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minOperationsEqualSum(int *nums1, int nums1Size,
                          int *nums2, int nums2Size);

int main(void)
{
    int a1[] = {1, 2, 3, 4, 5, 6};
    int b1[] = {1, 1, 2, 2, 2, 2};
    CHECK_EQ_INT(minOperationsEqualSum(a1, 6, b1, 6), 3);

    int a2[] = {1, 1, 1, 1, 1, 1, 1};
    int b2[] = {6};
    CHECK_EQ_INT(minOperationsEqualSum(a2, 7, b2, 1), -1);

    int a3[] = {6, 6};
    int b3[] = {1};
    CHECK_EQ_INT(minOperationsEqualSum(a3, 2, b3, 1), 3);

    int a4[] = {5, 6};
    int b4[] = {1, 1};
    CHECK_EQ_INT(minOperationsEqualSum(a4, 2, b4, 2), 2);

    int a5[] = {1, 1, 1};
    int b5[] = {1, 1, 1};
    CHECK_EQ_INT(minOperationsEqualSum(a5, 3, b5, 3), 0);

    puts("1775. Equal Sum Arrays With Minimum Number of Operations: OK");
    return 0;
}
