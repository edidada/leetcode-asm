#include "test_util.h"

int *twoSum(int *numbers, int numbersSize, int target, int *returnSize);

int main(void)
{
    int a1[] = {2, 7, 11, 15};
    int size = 0;
    int *r = twoSum(a1, 4, 9, &size);
    int e1[] = {1, 2};
    CHECK_EQ_INT(size, 2);
    CHECK_INT_ARRAY(r, e1, 2);

    int a2[] = {2, 3, 4};
    r = twoSum(a2, 3, 6, &size);
    int e2[] = {1, 3};
    CHECK_INT_ARRAY(r, e2, 2);

    int a3[] = {-1, 0};
    r = twoSum(a3, 2, -1, &size);
    int e3[] = {1, 2};
    CHECK_INT_ARRAY(r, e3, 2);

    int a4[] = {1, 2, 3, 4, 4, 9, 56, 90};
    r = twoSum(a4, 8, 8, &size);
    int e4[] = {4, 5};
    CHECK_INT_ARRAY(r, e4, 2);

    puts("167. Two Sum II - Input Array Is Sorted: OK");
    return 0;
}
