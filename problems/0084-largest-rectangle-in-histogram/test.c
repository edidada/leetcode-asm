#include "test_util.h"

int largestRectangleArea(int *heights, int heightsSize);

int main(void)
{
    int a[] = {2, 1, 5, 6, 2, 3};
    CHECK_EQ_INT(largestRectangleArea(a, 6), 10);

    int b[] = {2, 4};
    CHECK_EQ_INT(largestRectangleArea(b, 2), 4);

    int c[] = {1};
    CHECK_EQ_INT(largestRectangleArea(c, 1), 1);

    int d[] = {5, 4, 3, 2, 1};
    CHECK_EQ_INT(largestRectangleArea(d, 5), 12);

    puts("84. Largest Rectangle in Histogram: OK");
    return 0;
}
