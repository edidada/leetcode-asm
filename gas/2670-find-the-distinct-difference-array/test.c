#include "test_util.h"

int *distinctDifferenceArray(int *nums, int numsSize, int *returnSize);

int main(void)
{
    int a1[] = {1, 2, 3, 4, 5};
    int size = 0;
    int e1[] = {-3, -1, 1, 3, 5};
    int *r = distinctDifferenceArray(a1, 5, &size);
    CHECK_EQ_INT(size, 5);
    CHECK_INT_ARRAY(r, e1, 5);

    int a2[] = {3, 2, 3, 4, 2};
    int e2[] = {-2, -1, 0, 2, 3};
    r = distinctDifferenceArray(a2, 5, &size);
    CHECK_INT_ARRAY(r, e2, 5);

    puts("2670. Find the Distinct Difference Array: OK");
    return 0;
}
