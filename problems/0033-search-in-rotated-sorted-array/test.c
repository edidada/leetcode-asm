#include "test_util.h"

int search(int *nums, int numsSize, int target);

int main(void)
{
    int a[] = {4, 5, 6, 7, 0, 1, 2};
    CHECK_EQ_INT(search(a, 7, 0), 4);
    CHECK_EQ_INT(search(a, 7, 3), -1);
    CHECK_EQ_INT(search(a, 7, 4), 0);
    CHECK_EQ_INT(search(a, 7, 2), 6);

    int b[] = {1};
    CHECK_EQ_INT(search(b, 1, 0), -1);
    CHECK_EQ_INT(search(b, 1, 1), 0);

    int c[] = {1, 3};
    CHECK_EQ_INT(search(c, 2, 3), 1);

    puts("33. Search in Rotated Sorted Array: OK");
    return 0;
}
