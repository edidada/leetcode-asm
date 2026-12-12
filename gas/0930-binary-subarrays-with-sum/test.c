#include "test_util.h"

int numSubarraysWithSum(int *nums, int numsSize, int goal);

int main(void)
{
    int a[] = {1, 0, 1, 0, 1};
    CHECK_EQ_INT(numSubarraysWithSum(a, 5, 2), 4);
    int b[] = {0, 0, 0, 0, 0};
    CHECK_EQ_INT(numSubarraysWithSum(b, 5, 0), 15);
    int c[] = {1, 0, 0, 1, 0, 0};
    CHECK_EQ_INT(numSubarraysWithSum(c, 6, 1), 12);
    puts("930. Binary Subarrays With Sum: OK");
    return 0;
}