#include "test_util.h"

int constrainedSubsetSum(int *nums, int numsSize, int k);

int main(void)
{
    int a[] = {10, 2, -10, 5, 20};
    CHECK_EQ_INT(constrainedSubsetSum(a, 5, 2), 37);
    int b[] = {-1, -2, -3};
    CHECK_EQ_INT(constrainedSubsetSum(b, 3, 1), -1);
    int c[] = {10, -2, -10, -5, 20};
    CHECK_EQ_INT(constrainedSubsetSum(c, 5, 2), 23);
    int d[] = {1, -3, 5, -2, 9};
    CHECK_EQ_INT(constrainedSubsetSum(d, 5, 3), 15);
    puts("1425. Constrained Subsequence Sum: OK");
    return 0;
}
