#include <math.h>
#include "test_util.h"

double findMaxAverage(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {1, 12, -5, -6, 50, 3};
    double r1 = findMaxAverage(a1, 6, 4);
    CHECK(fabs(r1 - 12.75) < 1e-9);

    int a2[] = {5};
    double r2 = findMaxAverage(a2, 1, 1);
    CHECK(fabs(r2 - 5.0) < 1e-9);

    int a3[] = {-1, -2, -3, -4};
    double r3 = findMaxAverage(a3, 4, 2);
    CHECK(fabs(r3 - (-1.5)) < 1e-9);

    puts("643. Maximum Average Subarray I: OK");
    return 0;
}
