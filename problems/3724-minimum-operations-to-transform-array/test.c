#include "test_util.h"

long long minOperations(int *nums1, int nums1Size, int *nums2, int *nums2Size);

int main(void)
{
    int a1[] = {2, 8};
    int b1[] = {1, 7, 3};
    CHECK_EQ_INT(minOperations(a1, 2, b1, 3), 4);

    int a2[] = {1, 3, 6};
    int b2[] = {2, 4, 5, 3};
    CHECK_EQ_INT(minOperations(a2, 3, b2, 4), 4);

    int a3[] = {2};
    int b3[] = {3, 4};
    CHECK_EQ_INT(minOperations(a3, 1, b3, 2), 3);

    int a4[] = {0, 0};
    int b4[] = {0, 0, 0};
    CHECK_EQ_INT(minOperations(a4, 2, b4, 3), 1);

    puts("3724. Minimum Operations to Transform Array: OK");
    return 0;
}
