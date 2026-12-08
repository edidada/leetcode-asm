#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool checkEqualPartitions(int *nums, int numsSize, int target);

int main(void)
{
    int a1[] = {3, 1, 6, 8, 4};
    CHECK(checkEqualPartitions(a1, 5, 24));

    int a2[] = {2, 5, 3, 7};
    CHECK(!checkEqualPartitions(a2, 4, 15));

    int a3[] = {2, 3, 6};
    CHECK(checkEqualPartitions(a3, 3, 6));

    int a4[] = {1, 2, 3};
    CHECK(!checkEqualPartitions(a4, 3, 6));

    int a5[] = {1, 2, 4};
    CHECK(!checkEqualPartitions(a5, 3, 2));

    int a6[] = {2, 4, 8};
    CHECK(checkEqualPartitions(a6, 3, 8));

    puts("3566. Partition Array into Two Equal Product Subsets: OK");
    return 0;
}
