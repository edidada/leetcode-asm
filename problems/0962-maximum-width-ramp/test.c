#include "test_util.h"

int maxWidthRamp(int *nums, int numsSize);

int main(void)
{
    int a[] = {6, 0, 8, 2, 1, 5};
    CHECK_EQ_INT(maxWidthRamp(a, 6), 4);
    int b[] = {9, 8, 1, 0, 1, 9, 4, 0, 4, 1};
    CHECK_EQ_INT(maxWidthRamp(b, 10), 7);
    int c[] = {1};
    CHECK_EQ_INT(maxWidthRamp(c, 1), 0);
    puts("962. Maximum Width Ramp: OK");
    return 0;
}