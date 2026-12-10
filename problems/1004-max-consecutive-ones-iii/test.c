#include "test_util.h"

int longestOnes(int *nums, int numsSize, int k);

int main(void)
{
    int a[11] = {1, 1, 1, 0, 0, 0, 1, 1, 1, 1, 0};
    CHECK_EQ_INT(longestOnes(a, 11, 2), 6);
    int b[19] = {0, 0, 1, 1, 0, 0, 1, 1, 1, 0, 1, 1, 0, 0, 0, 1, 1, 1, 1};
    CHECK_EQ_INT(longestOnes(b, 19, 3), 10);
    int c[5] = {0, 0, 0, 0, 0};
    CHECK_EQ_INT(longestOnes(c, 5, 5), 5);
    int d[3] = {1, 0, 1};
    CHECK_EQ_INT(longestOnes(d, 3, 0), 1);
    puts("1004. Max Consecutive Ones III: OK");
    return 0;
}