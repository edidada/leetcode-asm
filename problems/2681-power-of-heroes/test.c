#include "test_util.h"

int sumOfPower(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 1, 4};
    CHECK_EQ_INT(sumOfPower(a1, 3), 141);

    int a2[] = {1, 1, 1};
    CHECK_EQ_INT(sumOfPower(a2, 3), 7);

    int a3[] = {5};
    CHECK_EQ_INT(sumOfPower(a3, 1), 125);

    puts("2681. Power of Heroes: OK");
    return 0;
}
