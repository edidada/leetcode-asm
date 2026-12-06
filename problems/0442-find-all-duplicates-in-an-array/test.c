#include "test_util.h"

int *findDuplicates(int *nums, int numsSize, int *returnSize);

int main(void)
{
    int a1[] = {4, 3, 2, 7, 8, 2, 3, 1};
    int size = 0;
    int e1a[] = {2, 3};
    int e1b[] = {3, 2};
    int *r = findDuplicates(a1, 8, &size);
    CHECK_EQ_INT(size, 2);
    CHECK((r[0] == e1a[0] && r[1] == e1a[1]) || (r[0] == e1b[0] && r[1] == e1b[1]));

    int a2[] = {1, 1, 2};
    r = findDuplicates(a2, 3, &size);
    CHECK_EQ_INT(size, 1);
    CHECK_EQ_INT(r[0], 1);

    int a3[] = {1};
    r = findDuplicates(a3, 1, &size);
    CHECK_EQ_INT(size, 0);

    puts("442. Find All Duplicates in an Array: OK");
    return 0;
}
