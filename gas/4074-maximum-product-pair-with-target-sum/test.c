#include <stdbool.h>
#include "test_util.h"

int *maxProductPair(int *nums, int numsSize, int target, int *returnSize);

int main(void)
{
    int a[] = {1, 4, 5, 2};
    int rs = 0;
    int *r = maxProductPair(a, 4, 6, &rs);
    CHECK_EQ_INT(rs, 2);
    CHECK_EQ_INT(r[0], 1);
    CHECK_EQ_INT(r[1], 3);

    int b[] = {3, 3};
    int rs2 = 0;
    int *r2 = maxProductPair(b, 2, 6, &rs2);
    CHECK_EQ_INT(r2[0], -1);
    CHECK_EQ_INT(r2[1], -1);

    int c[] = {1, 2, 3, 4};
    int rs3 = 0;
    int *r3 = maxProductPair(c, 4, 5, &rs3);
    CHECK_EQ_INT(r3[0], 2);
    CHECK_EQ_INT(r3[1], 1);

    int d[] = {10, -2, 8, 4};
    int rs4 = 0;
    int *r4 = maxProductPair(d, 4, 8, &rs4);
    CHECK_EQ_INT(r4[0], 0);
    CHECK_EQ_INT(r4[1], 1);

    (void)rs2;
    (void)rs3;
    (void)rs4;

    puts("4074. Maximum Product Pair With Target Sum: OK");
    return 0;
}