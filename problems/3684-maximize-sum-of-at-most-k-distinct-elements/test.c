#include <stdbool.h>
#include "test_util.h"

int *maxKDistinct(int *nums, int numsSize, int k, int *returnSize);

int main(void)
{
    int a[] = {84, 93, 100, 77, 90};
    int n1 = 0;
    int *r1 = maxKDistinct(a, 5, 3, &n1);
    int e1[] = {100, 93, 90};
    CHECK_EQ_INT(n1, 3);
    CHECK_INT_ARRAY(r1, e1, 3);

    int b[] = {84, 93, 100, 77, 93};
    int n2 = 0;
    int *r2 = maxKDistinct(b, 5, 3, &n2);
    int e2[] = {100, 93, 84};
    CHECK_EQ_INT(n2, 3);
    CHECK_INT_ARRAY(r2, e2, 3);

    int c[] = {1, 1, 1, 2, 2, 2};
    int n3 = 0;
    int *r3 = maxKDistinct(c, 6, 6, &n3);
    int e3[] = {2, 1};
    CHECK_EQ_INT(n3, 2);
    CHECK_INT_ARRAY(r3, e3, 2);

    int d[] = {5};
    int n4 = 0;
    int *r4 = maxKDistinct(d, 1, 1, &n4);
    int e4[] = {5};
    CHECK_EQ_INT(n4, 1);
    CHECK_INT_ARRAY(r4, e4, 1);

    puts("3684. Maximize Sum of At Most K Distinct Elements: OK");
    return 0;
}
