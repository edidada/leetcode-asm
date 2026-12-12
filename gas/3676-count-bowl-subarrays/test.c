#include "test_util.h"

int countBowlSubarrays(int *nums, int numsSize);

int main(void)
{
    int a[] = {2, 5, 3, 1, 4};
    int b[] = {5, 1, 2, 3, 4};
    int c[] = {1000000000, 999999999, 999999998};
    int d[] = {1, 2, 3};

    CHECK_EQ_INT(countBowlSubarrays(a, 5), 2);
    CHECK_EQ_INT(countBowlSubarrays(b, 5), 3);
    CHECK_EQ_INT(countBowlSubarrays(c, 3), 0);
    CHECK_EQ_INT(countBowlSubarrays(d, 3), 0);

    puts("3676. Count Bowl Subarrays: OK");
    return 0;
}
