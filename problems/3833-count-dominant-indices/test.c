#include <stdbool.h>
#include "test_util.h"

int dominantIndices(int *nums, int numsSize);

int main(void)
{
    int a[] = {5, 4, 3};
    CHECK_EQ_INT(dominantIndices(a, 3), 2);
    int b[] = {1, 1, 1};
    CHECK_EQ_INT(dominantIndices(b, 3), 0);
    int c[] = {1};
    CHECK_EQ_INT(dominantIndices(c, 1), 0);
    int d[] = {10, 2, 2};
    CHECK_EQ_INT(dominantIndices(d, 3), 1);
    int e[] = {3, 1, 1, 1};
    CHECK_EQ_INT(dominantIndices(e, 4), 1);

    puts("3833. Count Dominant Indices: OK");
    return 0;
}