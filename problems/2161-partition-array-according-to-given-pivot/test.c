#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *pivotArray(int *nums, int numsSize, int pivot, int *returnSize);

int main(void)
{
    int a1[] = {9, 12, 5, 10, 14, 3, 10};
    int e1[] = {9, 5, 3, 10, 10, 12, 14};
    int rs = -1;
    int *r = pivotArray(a1, 7, 10, &rs);
    CHECK_EQ_INT(rs, 7);
    CHECK_INT_ARRAY(r, e1, 7);

    int a2[] = {-3, 4, 5, 2, -7};
    int e2[] = {-3, 2, -7, 5, 4};
    r = pivotArray(a2, 5, 3, &rs);
    CHECK_EQ_INT(rs, 5);
    CHECK_INT_ARRAY(r, e2, 5);

    int a3[] = {1, 2, 3};
    int e3[] = {1, 2, 3};
    r = pivotArray(a3, 3, 1, &rs);
    CHECK_EQ_INT(rs, 3);
    CHECK_INT_ARRAY(r, e3, 3);

    int a4[] = {2, 2, 2};
    int e4[] = {2, 2, 2};
    r = pivotArray(a4, 3, 2, &rs);
    CHECK_EQ_INT(rs, 3);
    CHECK_INT_ARRAY(r, e4, 3);

    int a5[] = {5, 4, 3};
    int e5[] = {5, 4, 3};
    r = pivotArray(a5, 3, 10, &rs);
    CHECK_EQ_INT(rs, 3);
    CHECK_INT_ARRAY(r, e5, 3);

    int a6[] = {1, 1, 1};
    int e6[] = {1, 1, 1};
    r = pivotArray(a6, 3, 1, &rs);
    CHECK_EQ_INT(rs, 3);
    CHECK_INT_ARRAY(r, e6, 3);

    puts("2161. Partition Array According to Given Pivot: OK");
    return 0;
}
