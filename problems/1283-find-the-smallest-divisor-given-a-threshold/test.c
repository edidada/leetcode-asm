#include "test_util.h"

int smallestDivisor(int *nums, int numsSize, int threshold);

int main(void)
{
    int a[] = {1, 2, 5, 9};
    CHECK_EQ_INT(smallestDivisor(a, 4, 6), 5);
    int b[] = {2, 3, 5, 7, 11};
    CHECK_EQ_INT(smallestDivisor(b, 5, 11), 3);
    int c[] = {19, 14, 2, 7};
    CHECK_EQ_INT(smallestDivisor(c, 4, 30), 2);
    puts("1283. Find the Smallest Divisor Given a Threshold: OK");
    return 0;
}