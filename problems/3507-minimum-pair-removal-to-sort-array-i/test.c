#include "test_util.h"

int minimumPairRemoval(int *nums, int numsSize);

int main(void)
{
    int a[] = {5, 2, 3, 1};
    int b[] = {1, 2, 2};
    int c[] = {3, 1, 2};
    int d[] = {1};

    CHECK_EQ_INT(minimumPairRemoval(a, 4), 2);
    CHECK_EQ_INT(minimumPairRemoval(b, 3), 0);
    CHECK_EQ_INT(minimumPairRemoval(c, 3), 1);
    CHECK_EQ_INT(minimumPairRemoval(d, 1), 0);

    puts("3507. Minimum Pair Removal to Sort Array I: OK");
    return 0;
}
