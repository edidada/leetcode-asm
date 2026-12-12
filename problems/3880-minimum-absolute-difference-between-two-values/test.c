#include <stdbool.h>
#include "test_util.h"

int minAbsoluteDifference(int *nums, int numsSize);

int main(void)
{
    int a[] = {1, 0, 0, 2, 0, 1};
    CHECK_EQ_INT(minAbsoluteDifference(a, 6), 2);
    int b[] = {1, 0, 1, 0};
    CHECK_EQ_INT(minAbsoluteDifference(b, 4), -1);
    int c[] = {2, 0, 1};
    CHECK_EQ_INT(minAbsoluteDifference(c, 3), 2);
    int d[] = {1, 2};
    CHECK_EQ_INT(minAbsoluteDifference(d, 2), 1);
    int e[] = {0, 2, 0, 0, 1};
    CHECK_EQ_INT(minAbsoluteDifference(e, 5), 3);

    puts("3880. Minimum Absolute Difference Between Two Values: OK");
    return 0;
}