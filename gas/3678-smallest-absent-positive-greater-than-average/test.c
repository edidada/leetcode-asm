#include "test_util.h"

int smallestAbsentPositiveGreaterThanAverage(int *nums, int numsSize);

int main(void)
{
    int a[] = {3, 5};
    int b[] = {-1, 1, 2};
    int c[] = {4, -1};
    int d[] = {1, 2, 3};

    CHECK_EQ_INT(smallestAbsentPositiveGreaterThanAverage(a, 2), 6);
    CHECK_EQ_INT(smallestAbsentPositiveGreaterThanAverage(b, 3), 3);
    CHECK_EQ_INT(smallestAbsentPositiveGreaterThanAverage(c, 2), 2);
    CHECK_EQ_INT(smallestAbsentPositiveGreaterThanAverage(d, 3), 4);

    puts("3678. Smallest Absent Positive Greater Than Average: OK");
    return 0;
}
