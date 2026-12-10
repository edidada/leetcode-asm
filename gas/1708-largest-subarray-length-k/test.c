#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *largestSubarray(int *nums, int numsSize, int k, int *returnSize);

int main(void)
{
    int size1 = 0;
    int a1[] = {1, 4, 5, 2, 3};
    int *r1 = largestSubarray(a1, 5, 3, &size1);
    int e1[] = {5, 2, 3};
    CHECK_EQ_INT(size1, 3);
    CHECK_INT_ARRAY(r1, e1, 3);

    int size2 = 0;
    int a2[] = {2, 2, 2, 2};
    int *r2 = largestSubarray(a2, 4, 2, &size2);
    int e2[] = {2, 2};
    CHECK_EQ_INT(size2, 2);
    CHECK_INT_ARRAY(r2, e2, 2);

    int size3 = 0;
    int a3[] = {1};
    int *r3 = largestSubarray(a3, 1, 1, &size3);
    int e3[] = {1};
    CHECK_EQ_INT(size3, 1);
    CHECK_INT_ARRAY(r3, e3, 1);

    int size4 = 0;
    int a4[] = {1, 3, 2, 5, 4};
    int *r4 = largestSubarray(a4, 5, 2, &size4);
    int e4[] = {5, 4};
    CHECK_EQ_INT(size4, 2);
    CHECK_INT_ARRAY(r4, e4, 2);

    puts("1708. Largest Subarray Length K: OK");
    return 0;
}
