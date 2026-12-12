#include "test_util.h"

int numSubseq(int *nums, int numsSize, int target);

int main(void)
{
    int a[] = {3, 5, 6, 7};
    CHECK_EQ_INT(numSubseq(a, 4, 9), 4);
    int b[] = {3, 3, 6, 8};
    CHECK_EQ_INT(numSubseq(b, 4, 10), 6);
    int c[] = {2, 3, 3, 4, 6, 7};
    CHECK_EQ_INT(numSubseq(c, 6, 12), 61);
    int d[] = {1, 2, 3};
    CHECK_EQ_INT(numSubseq(d, 3, 3), 2);
    int e[] = {5, 2, 4, 1};
    CHECK_EQ_INT(numSubseq(e, 4, 5), 5);
    puts("1498. Number of Subsequences That Satisfy the Given Sum Condition: OK");
    return 0;
}
