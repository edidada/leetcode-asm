#include "test_util.h"

int smallestRangeII(int *nums, int numsSize, int k);

int main(void)
{
    int a[] = {1};
    CHECK_EQ_INT(smallestRangeII(a, 1, 0), 0);
    int b[] = {0, 10};
    CHECK_EQ_INT(smallestRangeII(b, 2, 2), 6);
    int c[] = {1, 3, 6};
    CHECK_EQ_INT(smallestRangeII(c, 3, 3), 3);
    puts("910. Smallest Range II: OK");
    return 0;
}