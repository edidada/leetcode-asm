#include "test_util.h"

int absDifference(int *nums, int numsSize, int k);

int main(void)
{
    int a[] = {5, 2, 2, 4};
    int b[] = {100};
    int c[] = {1, 2, 3, 4, 5};

    CHECK_EQ_INT(absDifference(a, 4, 2), 5);
    CHECK_EQ_INT(absDifference(b, 1, 1), 0);
    CHECK_EQ_INT(absDifference(c, 5, 2), 7);

    puts("3774. Absolute Difference Between Maximum and Minimum K Elements: OK");
    return 0;
}
