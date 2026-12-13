#include "test_util.h"

int splitArray(int *nums, int numsSize, int k);

int main(void)
{
    {
        int a[] = {7, 2, 5, 10, 8};
        CHECK_EQ_INT(splitArray(a, 5, 2), 18);
    }
    {
        int a[] = {1, 2, 3, 4, 5};
        CHECK_EQ_INT(splitArray(a, 5, 2), 9);
    }
    {
        int a[] = {1, 4, 4};
        CHECK_EQ_INT(splitArray(a, 3, 3), 4);
    }

    puts("410. Split Array Largest Sum: OK");
    return 0;
}