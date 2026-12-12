#include <stdbool.h>
#include "test_util.h"

int *concatWithReverse(int *nums, int numsSize, int *returnSize);

int main(void)
{
    int a[] = {1, 2, 3};
    int n1 = 0;
    int *r1 = concatWithReverse(a, 3, &n1);
    int e1[] = {1, 2, 3, 3, 2, 1};
    CHECK_EQ_INT(n1, 6);
    CHECK_INT_ARRAY(r1, e1, 6);

    int b[] = {5};
    int n2 = 0;
    int *r2 = concatWithReverse(b, 1, &n2);
    int e2[] = {5, 5};
    CHECK_EQ_INT(n2, 2);
    CHECK_INT_ARRAY(r2, e2, 2);

    puts("3925. Concatenate Array With Reverse: OK");
    return 0;
}