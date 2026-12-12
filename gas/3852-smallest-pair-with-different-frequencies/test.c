#include <stdbool.h>
#include "test_util.h"

int *minDistinctFreqPair(int *nums, int numsSize, int *returnSize);

int main(void)
{
    int a[] = {1, 2, 2, 3, 3, 3};
    int n1 = 0;
    int *r1 = minDistinctFreqPair(a, 6, &n1);
    int e1[] = {1, 2};
    CHECK_EQ_INT(n1, 2);
    CHECK_INT_ARRAY(r1, e1, 2);

    int b[] = {1, 1, 2, 2};
    int n2 = 0;
    int *r2 = minDistinctFreqPair(b, 4, &n2);
    int e2[] = {-1, -1};
    CHECK_EQ_INT(n2, 2);
    CHECK_INT_ARRAY(r2, e2, 2);

    int c[] = {4, 4, 5, 5, 6};
    int n3 = 0;
    int *r3 = minDistinctFreqPair(c, 5, &n3);
    int e3[] = {4, 6};
    CHECK_EQ_INT(n3, 2);
    CHECK_INT_ARRAY(r3, e3, 2);

    int d[] = {2, 2, 3, 3, 3};
    int n4 = 0;
    int *r4 = minDistinctFreqPair(d, 5, &n4);
    int e4[] = {2, 3};
    CHECK_EQ_INT(n4, 2);
    CHECK_INT_ARRAY(r4, e4, 2);

    puts("3852. Smallest Pair With Different Frequencies: OK");
    return 0;
}