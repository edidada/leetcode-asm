#include "leetcode.h"
#include "test_util.h"

int maxProductSub(int *nums, int numsSize);

int main(void)
{
    int a[] = {2, 3, -2, 4};
    CHECK_EQ_INT(maxProductSub(a, 4), 6);

    int b[] = {-2, 0, -1};
    CHECK_EQ_INT(maxProductSub(b, 3), 0);

    int c[] = {-2, 3, -4};
    CHECK_EQ_INT(maxProductSub(c, 3), 24);

    int d[] = {-2};
    CHECK_EQ_INT(maxProductSub(d, 1), -2);

    puts("152. Maximum Product Subarray: OK");
    return 0;
}