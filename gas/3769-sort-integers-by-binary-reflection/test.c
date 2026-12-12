#include <stdbool.h>
#include "test_util.h"

int *sortByReflection(int *nums, int numsSize, int *returnSize);

int main(void)
{
    int a[] = {4, 5, 4};
    int n1 = 0;
    int *r1 = sortByReflection(a, 3, &n1);
    int e1[] = {4, 4, 5};
    CHECK_EQ_INT(n1, 3);
    CHECK_INT_ARRAY(r1, e1, 3);

    int b[] = {3, 6, 5, 8};
    int n2 = 0;
    int *r2 = sortByReflection(b, 4, &n2);
    int e2[] = {8, 3, 6, 5};
    CHECK_EQ_INT(n2, 4);
    CHECK_INT_ARRAY(r2, e2, 4);

    int c[] = {1};
    int n3 = 0;
    int *r3 = sortByReflection(c, 1, &n3);
    int e3[] = {1};
    CHECK_EQ_INT(n3, 1);
    CHECK_INT_ARRAY(r3, e3, 1);

    int d[] = {2, 1};
    int n4 = 0;
    int *r4 = sortByReflection(d, 2, &n4);
    int e4[] = {1, 2};
    CHECK_EQ_INT(n4, 2);
    CHECK_INT_ARRAY(r4, e4, 2);

    puts("3769. Sort Integers by Binary Reflection: OK");
    return 0;
}