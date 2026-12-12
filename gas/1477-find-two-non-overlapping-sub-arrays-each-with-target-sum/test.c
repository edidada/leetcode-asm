#include "test_util.h"

int minSumOfLengths(int *arr, int arrSize, int target);

int main(void)
{
    int a[] = {3, 2, 2, 4, 3};
    CHECK_EQ_INT(minSumOfLengths(a, 5, 3), 2);
    int b[] = {7, 3, 4, 7};
    CHECK_EQ_INT(minSumOfLengths(b, 4, 7), 2);
    int c[] = {4, 3, 2, 6, 2, 3, 4};
    CHECK_EQ_INT(minSumOfLengths(c, 7, 6), -1);
    int d[] = {5, 5, 4, 4, 5};
    CHECK_EQ_INT(minSumOfLengths(d, 5, 3), -1);
    int e[] = {3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3};
    CHECK_EQ_INT(minSumOfLengths(e, 14, 3), 2);
    puts("1477. Find Two Non-overlapping Sub-arrays Each With Target Sum: OK");
    return 0;
}
