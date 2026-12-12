#include <stdbool.h>
#include "test_util.h"

int *rotateElements(int *nums, int numsSize, int k, int *returnSize);

int main(void)
{
    int a[] = {1, -2, 3, -4};
    int n1 = 0;
    int *r1 = rotateElements(a, 4, 3, &n1);
    int e1[] = {3, -2, 1, -4};
    CHECK_EQ_INT(n1, 4);
    CHECK_INT_ARRAY(r1, e1, 4);

    int b[] = {-3, -2, 7};
    int n2 = 0;
    int *r2 = rotateElements(b, 3, 1, &n2);
    int e2[] = {-3, -2, 7};
    CHECK_EQ_INT(n2, 3);
    CHECK_INT_ARRAY(r2, e2, 3);

    int c[] = {1, 2, 3, 4};
    int n3 = 0;
    int *r3 = rotateElements(c, 4, 1, &n3);
    int e3[] = {2, 3, 4, 1};
    CHECK_EQ_INT(n3, 4);
    CHECK_INT_ARRAY(r3, e3, 4);

    int d[] = {-1, -2};
    int n4 = 0;
    int *r4 = rotateElements(d, 2, 5, &n4);
    int e4[] = {-1, -2};
    CHECK_EQ_INT(n4, 2);
    CHECK_INT_ARRAY(r4, e4, 2);

    puts("3819. Rotate Non Negative Elements: OK");
    return 0;
}