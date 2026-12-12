#include "leetcode.h"
#include "test_util.h"

int findMin(int *nums, int numsSize);

int main(void)
{
    int a[] = {3, 4, 5, 1, 2};
    CHECK_EQ_INT(findMin(a, 5), 1);

    int b[] = {4, 5, 6, 7, 0, 1, 2};
    CHECK_EQ_INT(findMin(b, 7), 0);

    int c[] = {11, 13, 15, 17};
    CHECK_EQ_INT(findMin(c, 4), 11);

    int d[] = {2, 1};
    CHECK_EQ_INT(findMin(d, 2), 1);

    puts("153. Find Minimum in Rotated Sorted Array: OK");
    return 0;
}