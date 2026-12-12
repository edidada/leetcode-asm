#include "test_util.h"

int maxEqualFreq(int *nums, int numsSize);

int main(void)
{
    int a[8] = {2, 2, 1, 1, 5, 3, 3, 5};
    CHECK_EQ_INT(maxEqualFreq(a, 8), 7);

    int b[13] = {1, 1, 1, 2, 2, 2, 3, 3, 3, 4, 4, 4, 5};
    CHECK_EQ_INT(maxEqualFreq(b, 13), 13);

    int c[6] = {1, 1, 1, 2, 2, 2};
    CHECK_EQ_INT(maxEqualFreq(c, 6), 5);

    int d[1] = {7};
    CHECK_EQ_INT(maxEqualFreq(d, 1), 1);
    puts("1224. Maximum Equal Frequency: OK");
    return 0;
}