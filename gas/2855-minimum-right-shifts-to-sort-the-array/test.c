#include "test_util.h"

int minimumRightShifts(int *nums, int numsSize);

int main(void)
{
    int a1[] = {3, 4, 5, 1, 2};
    CHECK_EQ_INT(minimumRightShifts(a1, 5), 2);

    int a2[] = {1, 3, 5};
    CHECK_EQ_INT(minimumRightShifts(a2, 3), 0);

    int a3[] = {2, 1, 4};
    CHECK_EQ_INT(minimumRightShifts(a3, 3), -1);

    puts("2855. Minimum Right Shifts to Sort the Array: OK");
    return 0;
}
