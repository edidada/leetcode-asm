#include "test_util.h"

int maxBalancedSubarray(int *nums, int numsSize);

int main(void)
{
    int a1[] = {3, 1, 3, 2, 0};
    CHECK_EQ_INT(maxBalancedSubarray(a1, 5), 4);

    int a2[] = {3, 2, 8, 5, 4, 14, 9, 15};
    CHECK_EQ_INT(maxBalancedSubarray(a2, 8), 8);

    int a3[] = {0};
    CHECK_EQ_INT(maxBalancedSubarray(a3, 1), 0);

    puts("3755. Find Maximum Balanced XOR Subarray Length: OK");
    return 0;
}
