#include "test_util.h"

int *nextGreaterElement(int *nums1, int nums1Size, int *nums2, int nums2Size, int *returnSize);

int main(void)
{
    {
        int a[] = {4, 1, 2};
        int b[] = {1, 3, 4, 2};
        int n = 0;
        int *r = nextGreaterElement(a, 3, b, 4, &n);
        CHECK_EQ_INT(n, 3);
        int expect[] = {-1, 3, -1}; CHECK_INT_ARRAY(r, expect, 3);
        free(r);
    }
    {
        int a[] = {2, 4};
        int b[] = {1, 2, 3, 4};
        int n = 0;
        int *r = nextGreaterElement(a, 2, b, 4, &n);
        CHECK_EQ_INT(n, 2);
        int expect[] = {3, -1}; CHECK_INT_ARRAY(r, expect, 2);
        free(r);
    }
    {
        int a[] = {1};
        int b[] = {1};
        int n = 0;
        int *r = nextGreaterElement(a, 1, b, 1, &n);
        CHECK_EQ_INT(n, 1);
        int expect[] = {-1}; CHECK_INT_ARRAY(r, expect, 1);
        free(r);
    }

    puts("496. Next Greater Element I: OK");
    return 0;
}