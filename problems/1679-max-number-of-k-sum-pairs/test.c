#include "test_util.h"

int maxOperations(int *nums, int numsSize, int k);

int main(void)
{
    int a[] = {1, 2, 3, 4};
    CHECK_EQ_INT(maxOperations(a, 4, 5), 2);
    int b[] = {3, 1, 3, 4, 3};
    CHECK_EQ_INT(maxOperations(b, 5, 6), 1);
    int c[] = {1, 1, 2, 2, 3, 3};
    CHECK_EQ_INT(maxOperations(c, 6, 4), 3);
    int d[] = {2, 5, 4, 4, 1, 3, 4, 4, 1, 4, 4, 1, 2, 1, 2, 2, 3, 2, 4, 1};
    CHECK_EQ_INT(maxOperations(d, 20, 3), 5);
    puts("1679. Max Number of K-Sum Pairs: OK");
    return 0;
}
