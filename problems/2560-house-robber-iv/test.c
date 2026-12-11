#include "test_util.h"

int minCapability(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {2, 3, 5, 9};
    CHECK_EQ_INT(minCapability(a1, 4, 2), 5);

    int a2[] = {2, 7, 9, 3, 1};
    CHECK_EQ_INT(minCapability(a2, 5, 2), 2);

    int a3[] = {4};
    CHECK_EQ_INT(minCapability(a3, 1, 1), 4);

    puts("2560. House Robber IV: OK");
    return 0;
}
