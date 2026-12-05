#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *targetIndices(int *nums, int numsSize, int target, int *returnSize);

int main(void)
{
    int size1 = 0;
    int a1[] = {1, 2, 5, 2, 3};
    int *r1 = targetIndices(a1, 5, 2, &size1);
    int e1[] = {1, 2};
    CHECK_EQ_INT(size1, 2);
    CHECK_INT_ARRAY(r1, e1, 2);

    int size2 = 0;
    int a2[] = {1, 2, 5, 2, 3};
    int *r2 = targetIndices(a2, 5, 3, &size2);
    int e2[] = {3};
    CHECK_EQ_INT(size2, 1);
    CHECK_INT_ARRAY(r2, e2, 1);

    int size3 = 0;
    int a3[] = {1, 2, 5, 2, 3};
    int *r3 = targetIndices(a3, 5, 5, &size3);
    int e3[] = {4};
    CHECK_EQ_INT(size3, 1);
    CHECK_INT_ARRAY(r3, e3, 1);

    int size4 = 0;
    int a4[] = {1, 1, 1};
    int *r4 = targetIndices(a4, 3, 1, &size4);
    int e4[] = {0, 1, 2};
    CHECK_EQ_INT(size4, 3);
    CHECK_INT_ARRAY(r4, e4, 3);

    int size5 = 0;
    int a5[] = {1, 2, 3};
    int *r5 = targetIndices(a5, 3, 4, &size5);
    CHECK_EQ_INT(size5, 0);
    (void)r5;

    puts("2089. Find Target Indices After Sorting Array: OK");
    return 0;
}
