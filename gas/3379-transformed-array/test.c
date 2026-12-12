#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *constructTransformedArray(int *nums, int numsSize, int *returnSize);

int main(void)
{
    int a1[] = {3, -2, 1, 1};
    int sz = 0;
    int *r1 = constructTransformedArray(a1, 4, &sz);
    int e1[] = {1, 1, 1, 3};
    CHECK_EQ_INT(sz, 4);
    CHECK_INT_ARRAY(r1, e1, 4);

    int a2[] = {-1, 4, -1};
    int *r2 = constructTransformedArray(a2, 3, &sz);
    int e2[] = {-1, -1, 4};
    CHECK_EQ_INT(sz, 3);
    CHECK_INT_ARRAY(r2, e2, 3);

    int a3[] = {0};
    int *r3 = constructTransformedArray(a3, 1, &sz);
    int e3[] = {0};
    CHECK_EQ_INT(sz, 1);
    CHECK_INT_ARRAY(r3, e3, 1);

    int a4[] = {2, 3};
    int *r4 = constructTransformedArray(a4, 2, &sz);
    int e4[] = {2, 2};
    CHECK_EQ_INT(sz, 2);
    CHECK_INT_ARRAY(r4, e4, 2);

    int a5[] = {1};
    int *r5 = constructTransformedArray(a5, 1, &sz);
    int e5[] = {1};
    CHECK_EQ_INT(sz, 1);
    CHECK_INT_ARRAY(r5, e5, 1);

    int a6[] = {-5, 2, 0, 7};
    int *r6 = constructTransformedArray(a6, 4, &sz);
    int e6[] = {7, 7, 0, 0};
    CHECK_EQ_INT(sz, 4);
    CHECK_INT_ARRAY(r6, e6, 4);

    puts("3379. Transformed Array: OK");
    return 0;
}
