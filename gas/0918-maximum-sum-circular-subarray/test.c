#include "test_util.h"

int maxSubarraySumCircular(int *nums, int numsSize);

int main(void)
{
    int a[] = {1, -2, 3, -2};
    CHECK_EQ_INT(maxSubarraySumCircular(a, 4), 3);
    int b[] = {5, -3, 5};
    CHECK_EQ_INT(maxSubarraySumCircular(b, 3), 10);
    int c[] = {-3, -2, -3};
    CHECK_EQ_INT(maxSubarraySumCircular(c, 3), -2);
    int d[] = {3, -1, 2, -1};
    CHECK_EQ_INT(maxSubarraySumCircular(d, 4), 4);
    puts("918. Maximum Sum Circular Subarray: OK");
    return 0;
}