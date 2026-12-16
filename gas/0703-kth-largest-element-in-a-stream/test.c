#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int nums[] = {4, 5, 8, 2};
    KthLargest *k = kthLargestCreate(3, nums, 4);
    CHECK_EQ_INT(kthLargestAdd(k, 3), 4);
    CHECK_EQ_INT(kthLargestAdd(k, 5), 5);
    CHECK_EQ_INT(kthLargestAdd(k, 10), 5);
    CHECK_EQ_INT(kthLargestAdd(k, 9), 8);
    CHECK_EQ_INT(kthLargestAdd(k, 4), 8);

    /* k = 1 即最大值 */
    int n2[] = {-5, 1};
    KthLargest *k1 = kthLargestCreate(1, n2, 2);
    CHECK_EQ_INT(kthLargestAdd(k1, 3), 3);
    CHECK_EQ_INT(kthLargestAdd(k1, -2), 3);
    CHECK_EQ_INT(kthLargestAdd(k1, 0), 3);

    /* 初始为空 */
    KthLargest *k3 = kthLargestCreate(2, 0, 0);
    CHECK_EQ_INT(kthLargestAdd(k3, 5), 5);
    CHECK_EQ_INT(kthLargestAdd(k3, 1), 1);
    CHECK_EQ_INT(kthLargestAdd(k3, 9), 5);
    CHECK_EQ_INT(kthLargestAdd(k3, 3), 5);

    /* k = 全部元素 */
    int n4[] = {3, 1, 2};
    KthLargest *kall = kthLargestCreate(3, n4, 3);
    CHECK_EQ_INT(kthLargestAdd(kall, 0), 1);
    CHECK_EQ_INT(kthLargestAdd(kall, -1), 1);

    puts("703. Kth Largest Element in a Stream: OK");
    return 0;
}