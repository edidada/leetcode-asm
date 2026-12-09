#include <stdbool.h>
#include "test_util.h"

int *findValidElements(int *nums, int numsSize, int *returnSize);

int main(void)
{
    int a[] = {1, 2, 4, 2, 3, 2};
    int n1 = 0;
    int *r1 = findValidElements(a, 6, &n1);
    int e1[] = {1, 2, 4, 3, 2};
    CHECK_EQ_INT(n1, 5);
    CHECK_INT_ARRAY(r1, e1, 5);

    int b[] = {5};
    int n2 = 0;
    int *r2 = findValidElements(b, 1, &n2);
    int e2[] = {5};
    CHECK_EQ_INT(n2, 1);
    CHECK_INT_ARRAY(r2, e2, 1);

    int c[] = {1, 2, 3};
    int n3 = 0;
    int *r3 = findValidElements(c, 3, &n3);
    int e3[] = {1, 2, 3};
    CHECK_EQ_INT(n3, 3);
    CHECK_INT_ARRAY(r3, e3, 3);

    puts("3912. Valid Elements in an Array: OK");
    return 0;
}