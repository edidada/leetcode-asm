#include "test_util.h"

int maxSumTwoNoOverlap(int *nums, int numsSize, int firstLen, int secondLen);

int main(void)
{
    int a[9] = {0, 6, 5, 2, 2, 5, 1, 9, 4};
    CHECK_EQ_INT(maxSumTwoNoOverlap(a, 9, 1, 2), 20);
    int b[9] = {3, 8, 1, 3, 2, 1, 8, 9, 0};
    CHECK_EQ_INT(maxSumTwoNoOverlap(b, 9, 3, 2), 29);
    int c[10] = {2, 1, 5, 6, 0, 9, 5, 0, 3, 8};
    CHECK_EQ_INT(maxSumTwoNoOverlap(c, 10, 4, 3), 31);
    int d[6] = {1, 2, 3, 4, 5, 6};
    CHECK_EQ_INT(maxSumTwoNoOverlap(d, 6, 1, 1), 11);
    puts("1031. Maximum Sum of Two Non-Overlapping Subarrays: OK");
    return 0;
}