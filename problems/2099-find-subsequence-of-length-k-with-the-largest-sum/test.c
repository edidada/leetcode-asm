#include "test_util.h"

int *maxSubsequence(int *nums, int numsSize, int k, int *returnSize);

int main(void)
{
    int a[] = {2, 1, 3, 3};
    int n = 0;
    int *o = maxSubsequence(a, 4, 2, &n);
    int e1[] = {3, 3};
    CHECK_EQ_INT(n, 2);
    CHECK_INT_ARRAY(o, e1, 2);

    int b[] = {-1, -2, 3, 4};
    o = maxSubsequence(b, 4, 3, &n);
    int e2[] = {-1, 3, 4};
    CHECK_EQ_INT(n, 3);
    CHECK_INT_ARRAY(o, e2, 3);

    int c[] = {3, 4, 3, 3};
    o = maxSubsequence(c, 4, 2, &n);
    int e3[] = {3, 4};
    CHECK_EQ_INT(n, 2);
    CHECK_INT_ARRAY(o, e3, 2);

    puts("2099. Find Subsequence of Length K With the Largest Sum: OK");
    return 0;
}
