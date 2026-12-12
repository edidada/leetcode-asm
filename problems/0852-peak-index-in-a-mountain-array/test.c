#include <stdbool.h>
#include "test_util.h"

int peakIndexInMountainArray(int *arr, int arrSize);

int main(void)
{
    int a[] = {0, 1, 0};
    CHECK_EQ_INT(peakIndexInMountainArray(a, 3), 1);
    int b[] = {0, 2, 1, 0};
    CHECK_EQ_INT(peakIndexInMountainArray(b, 4), 1);
    int c[] = {0, 10, 5, 2};
    CHECK_EQ_INT(peakIndexInMountainArray(c, 4), 1);
    int d[] = {3, 4, 5, 1};
    CHECK_EQ_INT(peakIndexInMountainArray(d, 4), 2);

    puts("852. Peak Index in a Mountain Array: OK");
    return 0;
}