#include "test_util.h"

int partitionDisjoint(int *nums, int numsSize);

int main(void)
{
    int a[] = {5, 0, 3, 8, 6};
    CHECK_EQ_INT(partitionDisjoint(a, 5), 3);
    int b[] = {1, 1, 1, 0, 6, 12};
    CHECK_EQ_INT(partitionDisjoint(b, 6), 4);
    int c[] = {1, 1};
    CHECK_EQ_INT(partitionDisjoint(c, 2), 1);
    puts("915. Partition Array into Disjoint Intervals: OK");
    return 0;
}