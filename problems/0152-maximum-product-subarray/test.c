#include "leetcode.h"
#include "test_util.h"

int maxProduct(int *nums, int numsSize);

int main(void)
{
    int a[] = {2, 3, -2, 4};
    CHECK_EQ_INT(maxProduct(a, 4), 6);

    int b[] = {-2, 0, -1};
    CHECK_EQ_INT(maxProduct(b, 3), 0);

    int c[] = {-2, 3, -4};
    CHECK_EQ_INT(maxProduct(c, 3), 24);

    int d[] = {-2};
    CHECK_EQ_INT(maxProduct(d, 1), -2);

    puts("152. Maximum Product Subarray: OK");
    return 0;
}