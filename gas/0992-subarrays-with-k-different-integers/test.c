#include "test_util.h"

int subarraysWithKDistinct(int *nums, int numsSize, int k);

int main(void)
{
    int a[5] = {1, 2, 1, 2, 3};
    CHECK_EQ_INT(subarraysWithKDistinct(a, 5, 2), 7);
    int b[3] = {1, 2, 1, };
    CHECK_EQ_INT(subarraysWithKDistinct(b, 3, 2), 3);
    int c[4] = {1, 1, 1, 1};
    CHECK_EQ_INT(subarraysWithKDistinct(c, 4, 1), 10);
    int d[1] = {1};
    CHECK_EQ_INT(subarraysWithKDistinct(d, 1, 2), 0);
    puts("992. Subarrays with K Different Integers: OK");
    return 0;
}