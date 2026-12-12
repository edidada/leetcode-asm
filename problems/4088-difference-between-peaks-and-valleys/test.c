#include <stdbool.h>
#include "test_util.h"

int peakValleyDifference(int *nums, int numsSize);

int main(void)
{
    int a[] = {1, 4, 2, 3, 2};
    CHECK_EQ_INT(peakValleyDifference(a, 5), 5);
    int b[] = {1, 2};
    CHECK_EQ_INT(peakValleyDifference(b, 2), 0);
    int c[] = {5};
    CHECK_EQ_INT(peakValleyDifference(c, 1), 0);
    int d[] = {3, 1, 3};
    CHECK_EQ_INT(peakValleyDifference(d, 3), -1);
    int e[] = {2, 5, 1};
    CHECK_EQ_INT(peakValleyDifference(e, 3), 5);

    puts("4088. Difference Between Peaks and Valleys: OK");
    return 0;
}