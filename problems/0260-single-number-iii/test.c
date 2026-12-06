#include "test_util.h"

int *singleNumber(int *nums, int numsSize, int *returnSize);

int main(void)
{
    int a1[] = {1, 2, 1, 3, 2, 5};
    int size = 0;
    int e1[] = {3, 5};
    int *r = singleNumber(a1, 6, &size);
    CHECK_EQ_INT(size, 2);
    CHECK_INT_ARRAY(r, e1, 2);

    int a2[] = {-1, 0};
    int e2[] = {-1, 0};
    r = singleNumber(a2, 2, &size);
    CHECK_INT_ARRAY(r, e2, 2);

    int a3[] = {0, 1};
    int e3[] = {1, 0};
    r = singleNumber(a3, 2, &size);
    CHECK_INT_ARRAY(r, e3, 2);

    puts("260. Single Number III: OK");
    return 0;
}
