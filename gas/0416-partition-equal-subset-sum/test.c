#include <stdbool.h>
#include "test_util.h"

bool canPartition(int *nums, int numsSize);

int main(void)
{
    {
        int a[] = {1, 5, 11, 5};
        CHECK(canPartition(a, 4));
    }
    {
        int a[] = {1, 2, 3, 5};
        CHECK(!canPartition(a, 4));
    }
    {
        int a[] = {1, 1};
        CHECK(canPartition(a, 2));
    }
    {
        int a[] = {2, 2, 3, 5};
        CHECK(!canPartition(a, 4));
    }

    puts("416. Partition Equal Subset Sum: OK");
    return 0;
}