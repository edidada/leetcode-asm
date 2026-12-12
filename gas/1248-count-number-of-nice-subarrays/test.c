#include "test_util.h"

int numberOfSubarrays(int *nums, int numsSize, int k);

int main(void)
{
    int a[5] = {1, 1, 2, 1, 1};
    CHECK_EQ_INT(numberOfSubarrays(a, 5, 3), 2);

    int b[3] = {2, 4, 6};
    CHECK_EQ_INT(numberOfSubarrays(b, 3, 1), 0);

    int c[10] = {2, 2, 2, 1, 2, 2, 1, 2, 2, 2};
    CHECK_EQ_INT(numberOfSubarrays(c, 10, 2), 16);
    puts("1248. Count Number of Nice Subarrays: OK");
    return 0;
}