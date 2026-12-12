#include "test_util.h"

double minimumAverage(int *nums, int numsSize);

int main(void)
{
    int a1[] = {7, 8, 3, 4, 15, 13, 4, 1};
    CHECK(minimumAverage(a1, 8) > 5.49 && minimumAverage(a1, 8) < 5.51);

    int a2[] = {1, 9, 8, 3, 10, 5};
    CHECK(minimumAverage(a2, 6) > 5.49 && minimumAverage(a2, 6) < 5.51);

    int a3[] = {1, 2};
    CHECK(minimumAverage(a3, 2) > 1.49 && minimumAverage(a3, 2) < 1.51);

    puts("3194. Minimum Average of Smallest and Largest Elements: OK");
    return 0;
}
