#include "test_util.h"

int maxSum(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {2, 6, 5, 8};
    CHECK_EQ_INT(maxSum(a1, 4, 2), 261);

    int a2[] = {4, 5, 4, 7};
    CHECK_EQ_INT(maxSum(a2, 4, 3), 90);

    int a3[] = {1, 2, 3};
    CHECK_EQ_INT(maxSum(a3, 3, 1), 9);

    int a4[] = {1000000000, 1000000000};
    CHECK_EQ_INT(maxSum(a4, 2, 2),
                 (int)(((long long)1000000000 * 1000000000 * 2) % 1000000007));

    puts("2897. Apply Operations on Array to Maximize Sum of Squares: OK");
    return 0;
}
