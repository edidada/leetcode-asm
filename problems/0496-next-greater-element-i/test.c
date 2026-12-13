#include "leetcode.h"
#include "test_util.h"

int *nextGreaterElement(int *nums1, int nums1Size, int *nums2, int nums2Size,
                        int *returnSize);

int main(void)
{
    int n1[] = {4, 1, 2};
    int n2[] = {1, 3, 4, 2};
    int sz = 0;
    int *r = nextGreaterElement(n1, 3, n2, 4, &sz);
    CHECK_EQ_INT(sz, 3);
    int e[] = {-1, 3, -1};
    CHECK_INT_ARRAY(r, e, 3);

    int n3[] = {2, 4};
    int n4[] = {1, 2, 3, 4};
    int sz2 = 0;
    int *r2 = nextGreaterElement(n3, 2, n4, 4, &sz2);
    int e2[] = {3, -1};
    CHECK_INT_ARRAY(r2, e2, 2);

    puts("496. Next Greater Element I: OK");
    return 0;
}
