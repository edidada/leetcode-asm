#include <math.h>
#include "test_util.h"

double trimMean(int *arr, int arrSize);

int main(void)
{
    int a[] = {1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3};
    CHECK(fabs(trimMean(a, 20) - 2.0) < 1e-5);

    int b[] = {6, 2, 7, 5, 1, 2, 0, 3, 10, 2, 5, 0, 5, 5, 0, 8, 7, 6, 8, 0};
    CHECK(fabs(trimMean(b, 20) - 4.0) < 1e-5);

    int c[] = {1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20};
    CHECK(fabs(trimMean(c, 20) - 10.5) < 1e-5);

    puts("1619. Mean of Array After Removing Some Elements: OK");
    return 0;
}

