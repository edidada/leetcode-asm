#include "test_util.h"

int findMaximumXOR(int *nums, int numsSize);

int main(void)
{
    {
        int a[] = {3, 10, 5, 25, 2, 8};
        CHECK_EQ_INT(findMaximumXOR(a, 6), 28);
    }
    {
        int a[] = {14, 70, 53, 83, 49, 91, 36, 80, 92, 51, 66, 70};
        CHECK_EQ_INT(findMaximumXOR(a, 12), 127);
    }
    {
        int a[] = {0};
        CHECK_EQ_INT(findMaximumXOR(a, 1), 0);
    }

    puts("421. Maximum XOR of Two Numbers in an Array: OK");
    return 0;
}