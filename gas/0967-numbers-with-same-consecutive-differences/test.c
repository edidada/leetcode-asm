#include "test_util.h"

int *numsSameConsecDiff(int n, int k, int *returnSize);

int main(void)
{
    int n = 0;
    int *r = numsSameConsecDiff(3, 7, &n);
    int e1[] = {181, 292, 707, 818, 929};
    CHECK_EQ_INT(n, 5);
    CHECK_INT_ARRAY(r, e1, 5);

    int *r2 = numsSameConsecDiff(2, 1, &n);
    int e2[] = {10, 12, 21, 23, 32, 34, 43, 45, 54, 56, 65, 67, 76, 78, 87, 89, 98};
    CHECK_EQ_INT(n, 17);
    CHECK_INT_ARRAY(r2, e2, 17);

    int *r3 = numsSameConsecDiff(2, 0, &n);
    int e3[] = {11, 22, 33, 44, 55, 66, 77, 88, 99};
    CHECK_EQ_INT(n, 9);
    CHECK_INT_ARRAY(r3, e3, 9);
    puts("967. Numbers With Same Consecutive Differences: OK");
    return 0;
}