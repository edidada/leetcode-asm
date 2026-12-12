#include "test_util.h"

int subarraysDivByK(int *nums, int numsSize, int k);

int main(void)
{
    int a[] = {4, 5, 0, -2, -3, 1};
    CHECK_EQ_INT(subarraysDivByK(a, 6, 5), 7);
    int b[] = {5};
    CHECK_EQ_INT(subarraysDivByK(b, 1, 9), 0);
    int c[] = {-1, 2, 9};
    CHECK_EQ_INT(subarraysDivByK(c, 3, 2), 2);
    puts("974. Subarray Sums Divisible by K: OK");
    return 0;
}