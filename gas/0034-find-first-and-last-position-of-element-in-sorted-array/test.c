#include "test_util.h"

int *searchRange(int *nums, int numsSize, int target, int *returnSize);

int main(void)
{
    int sz = 0;
    int a[] = {5, 7, 7, 8, 8, 10};
    int *r = searchRange(a, 6, 8, &sz);
    CHECK_EQ_INT(sz, 2);
    CHECK_EQ_INT(r[0], 3);
    CHECK_EQ_INT(r[1], 4);

    r = searchRange(a, 6, 6, &sz);
    CHECK_EQ_INT(r[0], -1);
    CHECK_EQ_INT(r[1], -1);

    r = searchRange(NULL, 0, 0, &sz);
    CHECK_EQ_INT(sz, 2);
    CHECK_EQ_INT(r[0], -1);
    CHECK_EQ_INT(r[1], -1);

    int b[] = {1, 1, 1, 1};
    r = searchRange(b, 4, 1, &sz);
    CHECK_EQ_INT(r[0], 0);
    CHECK_EQ_INT(r[1], 3);

    puts("34. Find First and Last Position of Element in Sorted Array: OK");
    return 0;
}
