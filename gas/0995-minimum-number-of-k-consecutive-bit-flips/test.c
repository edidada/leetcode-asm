#include "test_util.h"

int minKBitFlips(int *nums, int numsSize, int k);

int main(void)
{
    int a[3] = {0, 1, 0};
    CHECK_EQ_INT(minKBitFlips(a, 3, 1), 2);
    int b[8] = {0, 0, 0, 1, 0, 1, 1, 0};
    CHECK_EQ_INT(minKBitFlips(b, 8, 3), 3);
    int c[3] = {1, 1, 0};
    CHECK_EQ_INT(minKBitFlips(c, 3, 2), -1);
    int d[5] = {0, 1, 0, 1, 1};
    CHECK_EQ_INT(minKBitFlips(d, 5, 2), 2);
    int e[4] = {1, 1, 1, 1};
    CHECK_EQ_INT(minKBitFlips(e, 4, 4), 0);
    puts("995. Minimum Number of K Consecutive Bit Flips: OK");
    return 0;
}