#include "test_util.h"

long long minSum(int *nums1, int nums1Size, int *nums2, int nums2Size);

int main(void)
{
    int a1[] = {3, 2, 0, 1, 0};
    int b1[] = {6, 5, 0};
    CHECK_EQ_INT(minSum(a1, 5, b1, 3), 12);

    int a2[] = {2, 0, 2, 0};
    int b2[] = {1, 4};
    CHECK_EQ_INT(minSum(a2, 4, b2, 2), -1);

    int a3[] = {0, 0};
    int b3[] = {0, 0};
    CHECK_EQ_INT(minSum(a3, 2, b3, 2), 2);

    int a4[] = {1, 2};
    int b4[] = {3, 4};
    CHECK_EQ_INT(minSum(a4, 2, b4, 2), -1);

    int a5[] = {1, 0};
    int b5[] = {3, 4};
    CHECK_EQ_INT(minSum(a5, 2, b5, 2), 7);

    puts("2918. Minimum Equal Sum of Two Arrays After Replacing Zeros: OK");
    return 0;
}
