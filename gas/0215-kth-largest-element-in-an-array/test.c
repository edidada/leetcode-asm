#include "test_util.h"

int findKthLargest(int *nums, int numsSize, int k);

int main(void)
{
    int a[] = {3, 2, 1, 5, 6, 4};
    CHECK_EQ_INT(findKthLargest(a, 6, 2), 5);
    CHECK_EQ_INT(findKthLargest(a, 6, 1), 6);
    CHECK_EQ_INT(findKthLargest(a, 6, 6), 1);

    int b[] = {3, 2, 3, 1, 2, 4, 5, 5, 6};
    CHECK_EQ_INT(findKthLargest(b, 9, 4), 4);

    int c[] = {1};
    CHECK_EQ_INT(findKthLargest(c, 1, 1), 1);

    puts("215. Kth Largest Element in an Array: OK");
    return 0;
}
