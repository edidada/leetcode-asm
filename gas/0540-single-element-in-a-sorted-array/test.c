#include "test_util.h"

int singleNonDuplicate(int *nums, int numsSize);

int main(void)
{
    {
        int a[] = {1, 1, 2, 3, 3, 4, 4, 8, 8};
        CHECK_EQ_INT(singleNonDuplicate(a, 9), 2);
    }
    {
        int a[] = {3, 3, 7, 7, 10, 11, 11};
        CHECK_EQ_INT(singleNonDuplicate(a, 7), 10);
    }
    {
        int a[] = {1};
        CHECK_EQ_INT(singleNonDuplicate(a, 1), 1);
    }
    {
        int a[] = {1, 1, 2};
        CHECK_EQ_INT(singleNonDuplicate(a, 3), 2);
    }

    puts("540. Single Element in a Sorted Array: OK");
    return 0;
}