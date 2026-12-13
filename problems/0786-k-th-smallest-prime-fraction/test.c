#include "leetcode.h"
#include "test_util.h"

int *kthSmallestPrimeFraction(int *arr, int arrSize, int k, int *returnSize);

int main(void)
{
    int rs = 0;
    int a1[] = {1, 2, 3, 5};
    int *r1 = kthSmallestPrimeFraction(a1, 4, 3, &rs);
    int e1[] = {2, 5};
    CHECK_EQ_INT(rs, 2);
    CHECK_INT_ARRAY(r1, e1, 2);

    int a2[] = {1, 7};
    int *r2 = kthSmallestPrimeFraction(a2, 2, 1, &rs);
    int e2[] = {1, 7};
    CHECK_EQ_INT(rs, 2);
    CHECK_INT_ARRAY(r2, e2, 2);

    int a3[] = {1, 2, 3};
    int *r3 = kthSmallestPrimeFraction(a3, 3, 2, &rs);
    int e3[] = {1, 2};
    CHECK_INT_ARRAY(r3, e3, 2);

    puts("786. K-th Smallest Prime Fraction: OK");
    return 0;
}