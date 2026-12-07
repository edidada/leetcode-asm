#include "test_util.h"

int *topKFrequent(int *nums, int n, int k, int *returnSize);

int main(void)
{
    int sz = 0;
    int a[] = {1, 1, 1, 2, 2, 3};
    int e1[] = {1, 2};
    int *r = topKFrequent(a, 6, 2, &sz);
    CHECK_EQ_INT(sz, 2);
    CHECK_INT_ARRAY(r, e1, 2);

    int b[] = {1};
    int e2[] = {1};
    r = topKFrequent(b, 1, 1, &sz);
    CHECK_EQ_INT(sz, 1);
    CHECK_INT_ARRAY(r, e2, 1);

    int c[] = {4, 4, 5, 5, 5, 6};
    int e3[] = {5, 4};
    r = topKFrequent(c, 6, 2, &sz);
    CHECK_EQ_INT(sz, 2);
    CHECK_INT_ARRAY(r, e3, 2);

    puts("347. Top K Frequent Elements: OK");
    return 0;
}
