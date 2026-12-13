#include "test_util.h"

int maxRotateFunction(int *nums, int numsSize);

int main(void)
{
    {
        int a[] = {4, 3, 2, 6};
        CHECK_EQ_INT(maxRotateFunction(a, 4), 26);
    }
    {
        int a[] = {100};
        CHECK_EQ_INT(maxRotateFunction(a, 1), 0);
    }
    {
        int a[] = {1, 2, 3};
        CHECK_EQ_INT(maxRotateFunction(a, 3), 8);
    }
    puts("396. Rotate Function: OK");
    return 0;
}