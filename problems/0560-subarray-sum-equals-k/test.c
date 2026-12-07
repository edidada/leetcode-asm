#include "test_util.h"

int subarraySum(int *nums, int n, int k);

int main(void)
{
    int a[] = {1, 1, 1};
    CHECK_EQ_INT(subarraySum(a, 3, 2), 2);

    int b[] = {1, 2, 3};
    CHECK_EQ_INT(subarraySum(b, 3, 3), 2);

    int c[] = {1};
    CHECK_EQ_INT(subarraySum(c, 1, 0), 0);

    int d[] = {3, 4, 7, 2, -3, 1, 4, 2};
    CHECK_EQ_INT(subarraySum(d, 8, 7), 4);

    puts("560. Subarray Sum Equals K: OK");
    return 0;
}
