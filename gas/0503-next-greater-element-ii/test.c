#include "test_util.h"

int *nextGreaterElements(int *nums, int numsSize, int *returnSize);

int main(void)
{
    {
        int a[] = {1, 2, 1};
        int n = 0;
        int *r = nextGreaterElements(a, 3, &n);
        CHECK_EQ_INT(n, 3);
        int expect[] = {2, -1, 2}; CHECK_INT_ARRAY(r, expect, 3);
        free(r);
    }
    {
        int a[] = {1, 2, 3, 4, 3};
        int n = 0;
        int *r = nextGreaterElements(a, 5, &n);
        CHECK_EQ_INT(n, 5);
        int expect[] = {2, 3, 4, -1, 4}; CHECK_INT_ARRAY(r, expect, 5);
        free(r);
    }
    {
        int a[] = {5, 5, 5};
        int n = 0;
        int *r = nextGreaterElements(a, 3, &n);
        CHECK_EQ_INT(n, 3);
        int expect[] = {-1, -1, -1}; CHECK_INT_ARRAY(r, expect, 3);
        free(r);
    }

    puts("503. Next Greater Element II: OK");
    return 0;
}