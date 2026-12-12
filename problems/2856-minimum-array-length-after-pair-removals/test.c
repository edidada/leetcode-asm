#include "test_util.h"

int minLengthAfterRemovals(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3, 4};
    CHECK_EQ_INT(minLengthAfterRemovals(a1, 4), 0);

    int a2[] = {1, 1, 2, 2, 3, 3};
    CHECK_EQ_INT(minLengthAfterRemovals(a2, 6), 0);

    int a3[] = {1000000000, 1000000000};
    CHECK_EQ_INT(minLengthAfterRemovals(a3, 2), 2);

    int a4[] = {2, 3, 4, 4, 4};
    CHECK_EQ_INT(minLengthAfterRemovals(a4, 5), 1);

    puts("2856. Minimum Array Length After Pair Removals: OK");
    return 0;
}
