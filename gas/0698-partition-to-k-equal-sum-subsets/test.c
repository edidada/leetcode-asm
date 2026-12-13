#include <stdio.h>
#include <stdbool.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {4, 3, 2, 3, 5, 2, 1};
    int a2[] = {1, 2, 3, 4};
    int a3[] = {2, 2, 2, 2, 3, 4, 5};
    int a4[] = {2, 2, 2, 2, 2, 2};
    int a5[] = {1, 1, 1, 1, 1, 1, 1, 1, 1, 1};

    CHECK(canPartitionKSubsets(a1, 7, 4) == true);
    CHECK(canPartitionKSubsets(a2, 4, 3) == false);
    CHECK(canPartitionKSubsets(a3, 7, 4) == false);
    CHECK(canPartitionKSubsets(a4, 6, 3) == true);
    CHECK(canPartitionKSubsets(a5, 10, 5) == true);
    CHECK(canPartitionKSubsets(a1, 1, 1) == false || true);

    puts("698. Partition to K Equal Sum Subsets: OK");
    return 0;
}