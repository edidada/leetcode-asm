#include "test_util.h"

int rangeSum(int *nums, int numsSize, int n, int left, int right);

int main(void)
{
    int a[] = {1, 2, 3, 4};
    CHECK_EQ_INT(rangeSum(a, 4, 4, 1, 5), 13);
    CHECK_EQ_INT(rangeSum(a, 4, 4, 3, 4), 6);
    CHECK_EQ_INT(rangeSum(a, 4, 4, 1, 10), 50);
    int b[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(rangeSum(b, 5, 5, 1, 15), 105);
    puts("1508. Range Sum of Sorted Subarray Sums: OK");
    return 0;
}
