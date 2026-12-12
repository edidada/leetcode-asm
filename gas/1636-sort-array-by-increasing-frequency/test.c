#include "test_util.h"

int *frequencySort(int *nums, int numsSize, int *returnSize);

int main(void)
{
    int a[] = {1, 1, 2, 2, 2, 3};
    int sz = 0;
    int *o1 = frequencySort(a, 6, &sz);
    int e1[] = {3, 1, 1, 2, 2, 2};
    CHECK_EQ_INT(sz, 6);
    CHECK_INT_ARRAY(o1, e1, 6);

    int b[] = {2, 3, 1, 3, 2};
    int *o2 = frequencySort(b, 5, &sz);
    int e2[] = {1, 3, 3, 2, 2};
    CHECK_INT_ARRAY(o2, e2, 5);

    int c[] = {-1, 1, -6, 4, 5, -6, 1, 4, 1};
    int *o3 = frequencySort(c, 9, &sz);
    int e3[] = {5, -1, 4, 4, -6, -6, 1, 1, 1};
    CHECK_INT_ARRAY(o3, e3, 9);

    puts("1636. Sort Array by Increasing Frequency: OK");
    return 0;
}
