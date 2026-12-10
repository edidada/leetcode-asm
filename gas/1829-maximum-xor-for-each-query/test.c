#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *getMaximumXor(int *nums, int numsSize, int maximumBit, int *returnSize);

int main(void)
{
    int a1[] = {0, 1, 1, 3};
    int e1[] = {0, 3, 2, 3};
    int rs1 = -1;
    int *r1 = getMaximumXor(a1, 4, 2, &rs1);
    CHECK_EQ_INT(rs1, 4);
    CHECK_INT_ARRAY(r1, e1, 4);

    int a2[] = {2, 3, 4, 7};
    int e2[] = {5, 2, 6, 5};
    int rs2 = -1;
    int *r2 = getMaximumXor(a2, 4, 3, &rs2);
    CHECK_EQ_INT(rs2, 4);
    CHECK_INT_ARRAY(r2, e2, 4);

    int a3[] = {0};
    int e3[] = {1};
    int rs3 = -1;
    int *r3 = getMaximumXor(a3, 1, 1, &rs3);
    CHECK_EQ_INT(rs3, 1);
    CHECK_INT_ARRAY(r3, e3, 1);

    int a4[] = {1};
    int e4[] = {0};
    int rs4 = -1;
    int *r4 = getMaximumXor(a4, 1, 1, &rs4);
    CHECK_EQ_INT(rs4, 1);
    CHECK_INT_ARRAY(r4, e4, 1);

    int a5[] = {0, 0};
    int e5[] = {1, 1};
    int rs5 = -1;
    int *r5 = getMaximumXor(a5, 2, 1, &rs5);
    CHECK_EQ_INT(rs5, 2);
    CHECK_INT_ARRAY(r5, e5, 2);

    puts("1829. Maximum XOR for Each Query: OK");
    return 0;
}
