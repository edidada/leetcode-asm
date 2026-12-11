#include "test_util.h"

int getMaxLen(int *nums, int numsSize);

int main(void)
{
    int a[] = {1, -2, -3, 4};
    CHECK_EQ_INT(getMaxLen(a, 4), 4);
    int b[] = {0, 1, -2, -3, -4};
    CHECK_EQ_INT(getMaxLen(b, 5), 3);
    int c[] = {-1, -2, -3, 0, 1};
    CHECK_EQ_INT(getMaxLen(c, 5), 2);
    int d[] = {-1, 2};
    CHECK_EQ_INT(getMaxLen(d, 2), 1);
    int e[] = {1, 2, 3, 5, -6, 4, 0, 10};
    CHECK_EQ_INT(getMaxLen(e, 8), 4);
    puts("1567. Maximum Length of Subarray With Positive Product: OK");
    return 0;
}
