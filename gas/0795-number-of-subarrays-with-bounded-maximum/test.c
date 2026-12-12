#include "test_util.h"

int numSubarrayBoundedMax(int *nums, int numsSize, int left, int right);

int main(void)
{
    int a1[] = {2, 1, 4, 3};
    CHECK_EQ_INT(numSubarrayBoundedMax(a1, 4, 2, 3), 3);
    int a2[] = {2, 9, 2, 5, 6};
    CHECK_EQ_INT(numSubarrayBoundedMax(a2, 5, 2, 8), 7);
    int a3[] = {73, 55, 36, 5, 55, 14, 9, 7, 72, 52};
    CHECK_EQ_INT(numSubarrayBoundedMax(a3, 10, 32, 69), 22);
    puts("795. Number of Subarrays with Bounded Maximum: OK");
    return 0;
}