#include "test_util.h"

int *getStrongest(int *arr, int arrSize, int k, int *returnSize);

int main(void)
{
    int a[] = {1, 2, 3, 4, 5};
    int sz = 0;
    int *o1 = getStrongest(a, 5, 2, &sz);
    int e1[] = {5, 1};
    CHECK_EQ_INT(sz, 2);
    CHECK_INT_ARRAY(o1, e1, 2);

    int b[] = {1, 1, 3, 5, 5};
    int *o2 = getStrongest(b, 5, 2, &sz);
    int e2[] = {5, 5};
    CHECK_EQ_INT(sz, 2);
    CHECK_INT_ARRAY(o2, e2, 2);

    int c[] = {6, 7, 11, 7, 6, 8};
    int *o3 = getStrongest(c, 6, 5, &sz);
    int e3[] = {11, 8, 6, 6, 7};
    CHECK_EQ_INT(sz, 5);
    CHECK_INT_ARRAY(o3, e3, 5);

    int d[] = {2};
    int *o4 = getStrongest(d, 1, 1, &sz);
    CHECK_EQ_INT(sz, 1);
    CHECK_EQ_INT(o4[0], 2);

    puts("1471. The k Strongest Values in an Array: OK");
    return 0;
}
