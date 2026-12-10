#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {-2, 1, -3, 4, -1, 2, 1, -5, 4};
    CHECK_EQ_INT(maxSubArray(a1, 9), 6);

    int a2[] = {1};
    CHECK_EQ_INT(maxSubArray(a2, 1), 1);

    int a3[] = {5, 4, -1, 7, 8};
    CHECK_EQ_INT(maxSubArray(a3, 5), 23);

    int a4[] = {-8, -3, -6, -2, -5, -4};
    CHECK_EQ_INT(maxSubArray(a4, 6), -2);

    int a5[] = {-2, -1};
    CHECK_EQ_INT(maxSubArray(a5, 2), -1);

    int a6[] = {-1, 2, -1, 2, -1, 2};
    CHECK_EQ_INT(maxSubArray(a6, 6), 4);

    puts("53. Maximum Subarray: OK");
    return 0;
}
