#include "test_util.h"

int minPatches(int *nums, int numsSize, int n);

int main(void)
{
    {
        int a[] = {1, 3};
        CHECK_EQ_INT(minPatches(a, 2, 6), 1);
    }
    {
        int a[] = {1, 5, 10};
        CHECK_EQ_INT(minPatches(a, 3, 20), 2);
    }
    {
        int a[] = {1, 2, 2};
        CHECK_EQ_INT(minPatches(a, 3, 5), 0);
    }
    {
        int a[] = {1, 2, 31, 33};
        CHECK_EQ_INT(minPatches(a, 4, 2147483647), 28);
    }

    puts("330. Patching Array: OK");
    return 0;
}