#include "test_util.h"

int findPeakElement(int *nums, int numsSize);

int main(void)
{
    int a[] = {1, 2, 3, 1};
    CHECK_EQ_INT(findPeakElement(a, 4), 2);

    int b[] = {3, 2, 1};
    CHECK_EQ_INT(findPeakElement(b, 3), 0);

    int c[] = {1};
    CHECK_EQ_INT(findPeakElement(c, 1), 0);

    int d[] = {1, 2};
    CHECK_EQ_INT(findPeakElement(d, 2), 1);

    puts("162. Find Peak Element: OK");
    return 0;
}
